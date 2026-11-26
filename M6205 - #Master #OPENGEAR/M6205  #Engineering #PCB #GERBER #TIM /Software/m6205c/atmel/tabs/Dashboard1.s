	.module Dashboard1.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e create_message _create_message c
	.area lit(rom, con, rel)
_Menu0OID_Message::
	.byte 0,0
	.byte 0,6
	.byte 1,5
	.byte 1,6
	.byte 1,2
	.byte 1,7
	.byte 1,11
	.byte 1,4
	.byte 3,2
	.dbsym e Menu0OID_Message _Menu0OID_Message A[18:18]kc
_Menu1OID_Message::
	.byte 0,0
	.byte 1,8
	.byte 2,4
	.byte 2,1
	.byte 2,15
	.byte 2,13
	.byte 2,14
	.byte 5,6
	.byte 2,2
	.byte 2,3
	.dbsym e Menu1OID_Message _Menu1OID_Message A[20:20]kc
_Menu2OID_Message::
	.byte 0,0
	.byte 2,'Q
	.byte 5,3
	.byte 2,16
	.byte 2,20
	.byte 2,21
	.byte 2,22
	.byte 5,4
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,18
	.byte 6,19
	.byte 6,4
	.byte 6,5
	.byte 6,17
	.byte 6,6
	.byte 6,7
	.byte 6,20
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 5,5
	.byte 7,1
	.byte 7,2
	.byte 7,3
	.byte 7,18
	.byte 7,19
	.byte 7,4
	.byte 7,5
	.byte 7,17
	.byte 7,6
	.byte 7,7
	.byte 7,20
	.byte 7,21
	.byte 7,22
	.byte 7,23
	.byte 7,24
	.byte 7,25
	.byte 7,26
	.byte 7,27
	.byte 5,8
	.byte 8,1
	.byte 8,2
	.byte 8,3
	.byte 8,18
	.byte 8,19
	.byte 8,4
	.byte 8,5
	.byte 8,17
	.byte 8,6
	.byte 8,7
	.byte 8,20
	.byte 8,21
	.byte 8,22
	.byte 8,23
	.byte 8,24
	.byte 8,25
	.byte 8,26
	.byte 8,27
	.byte 5,9
	.byte 9,1
	.byte 9,2
	.byte 9,3
	.byte 9,18
	.byte 9,19
	.byte 9,4
	.byte 9,5
	.byte 9,17
	.byte 9,6
	.byte 9,7
	.byte 9,20
	.byte 9,21
	.byte 9,22
	.byte 9,23
	.byte 9,24
	.byte 9,25
	.byte 9,26
	.byte 9,27
	.byte 5,1
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.dbsym e Menu2OID_Message _Menu2OID_Message A[182:182]kc
_ParamOIDS_Message::
	.byte 0,0
	.byte 0,34
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.byte 1,4
	.byte 5,2
	.byte 5,3
	.byte 5,6
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 2,13
	.byte 2,15
	.byte 2,22
	.byte 2,20
	.byte 2,14
	.byte 2,21
	.byte 2,16
	.byte 5,4
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,4
	.byte 6,5
	.byte 6,17
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,6
	.byte 6,7
	.byte 6,26
	.byte 6,27
	.byte 6,20
	.byte 6,18
	.byte 6,19
	.byte 5,5
	.byte 7,1
	.byte 7,2
	.byte 7,3
	.byte 7,4
	.byte 7,5
	.byte 7,17
	.byte 7,18
	.byte 7,19
	.byte 7,21
	.byte 7,22
	.byte 7,23
	.byte 7,24
	.byte 7,25
	.byte 7,6
	.byte 7,7
	.byte 7,26
	.byte 7,27
	.byte 7,20
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.byte 5,7
	.byte 5,1
	.byte 2,17
	.byte 2,18
	.byte 2,19
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[140:140]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e line_number_LSB _line_number_LSB c
_pline_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e pline_number_MSB _pline_number_MSB c
_pline_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e pline_number_LSB _pline_number_LSB c
	.area lit(rom, con, rel)
_Response615_Message::
	.byte 0,6
	.byte 21,5
	.byte 'L,'I
	.byte 'N,'E
	.byte 0
	.dbsym e Response615_Message _Response615_Message A[9:9]kc
_Response51_Message::
	.byte 0,5
	.byte 1,9
	.byte 'R,'a
	.byte 'w,32
	.byte 'D,'a
	.byte 't,'a
	.byte 0
	.dbsym e Response51_Message _Response51_Message A[13:13]kc
_Response52_Message::
	.byte 0,5
	.byte 2,6
	.byte 'P,'G
	.byte 'M,32
	.byte 51,0
	.dbsym e Response52_Message _Response52_Message A[10:10]kc
_Response53_Message::
	.byte 0,5
	.byte 3,8
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,0
	.dbsym e Response53_Message _Response53_Message A[12:12]kc
_Response54_Message::
	.byte 0,5
	.byte 4,6
	.byte 'P,'G
	.byte 'M,32
	.byte 49,0
	.dbsym e Response54_Message _Response54_Message A[10:10]kc
_Response55_Message::
	.byte 0,5
	.byte 5,6
	.byte 'P,'G
	.byte 'M,32
	.byte 50,0
	.dbsym e Response55_Message _Response55_Message A[10:10]kc
_Response56_Message::
	.byte 0,5
	.byte 6,6
	.byte 'P,'G
	.byte 'M,32
	.byte 51,0
	.dbsym e Response56_Message _Response56_Message A[10:10]kc
_Response57_Message::
	.byte 0,5
	.byte 7,6
	.byte 'P,'G
	.byte 'M,32
	.byte 52,0
	.dbsym e Response57_Message _Response57_Message A[10:10]kc
_Response58_Message::
	.byte 0,5
	.byte 8,6
	.byte 'P,'G
	.byte 'M,32
	.byte 51,0
	.dbsym e Response58_Message _Response58_Message A[10:10]kc
_Response59_Message::
	.byte 0,5
	.byte 9,6
	.byte 'P,'G
	.byte 'M,32
	.byte 52,0
	.dbsym e Response59_Message _Response59_Message A[10:10]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e aes_lock2 _aes_lock2 c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e psdi_format _psdi_format c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e audio2 _audio2 c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbsym e frame_tx _frame_tx c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 309
; // Dashboard.c
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard1.h"
; 
; unsigned char dashboard_enabled = YES;
; unsigned char create_message = YES;
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; void MESSAGE_CREATOR_WEBSITE(void);
; void MESSAGE_CREATOR_WEBSITE_RESPONSE(void);
; void MESSAGE_CREATOR_NAME(void);
; void MESSAGE_CREATOR_NAME_RESPONSE(void);
; void MESSAGE_CREATOR_PRODUCT(void);
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void);
; void MESSAGE_CREATOR_SUPPLIER(void);
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void);
; void MESSAGE_CREATOR_SOFTWARE_REVISION(void);
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void);
; 
; void MESSAGE_CREATOR_MENU_NAME1(void);
; void MESSAGE_CREATOR_MENU_NAME2(void);
; void MESSAGE_CREATOR_MENU_NAME3(void);
; 
; void MESSAGE_CREATOR_MENU_SET1(void);
; void MESSAGE_CREATOR_MENU_SET2(void);
; 
; void MESSAGE_CREATOR_PARAMETER_21(void);
; void MESSAGE_CREATOR_PARAMETER_22(void);
; void MESSAGE_CREATOR_PARAMETER_23(void);
; void MESSAGE_CREATOR_PARAMETER_2D(void);
; void MESSAGE_CREATOR_PARAMETER_2E(void);
; void MESSAGE_CREATOR_PARAMETER_2F(void);
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void);
; void MESSAGE_CREATOR_PARAMETER_210(void);
; void MESSAGE_CREATOR_PARAMETER_214(void);
; void MESSAGE_CREATOR_PARAMETER_215(void);
; void MESSAGE_CREATOR_PARAMETER_216(void);
; 
; void MESSAGE_CREATOR_PARAMETER_41(void);
; void MESSAGE_CREATOR_PARAMETER_42(void);
; void MESSAGE_CREATOR_PARAMETER_43(void);
; 
; void MESSAGE_CREATOR_PARAMETER_51(void);
; void MESSAGE_CREATOR_PARAMETER_52(void);
; void MESSAGE_CREATOR_PARAMETER_53(void);
; void MESSAGE_CREATOR_PARAMETER_54(void);
; void MESSAGE_CREATOR_PARAMETER_55(void);
; void MESSAGE_CREATOR_PARAMETER_56(void);
; void MESSAGE_CREATOR_PARAMETER_57(void);
; void MESSAGE_CREATOR_PARAMETER_58(void);
; void MESSAGE_CREATOR_PARAMETER_59(void);
; 
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_65_75(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_611_711(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_612_712(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_613_713(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_614_714(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_616_716(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2);
; 
; #define MAX_PROGRAMS  2
; 
; unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
; struct Dolby_AC3_Program AC3_program[MAX_PROGRAMS];
;  	
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x06, 0x02, 0x02, 0x02, 0x03};
; const char Menu2OID_Message[] = {0x00, 0x00, 0x02, 81, 0x05, 0x03, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
; 	  	   					  		   		 	       0x05, 0x04, 6,1, 6,2, 6,3, 6,0x12, 6,0x13, 6,4, 6,5, 6, 0x11, 6, 6, 6, 7, 6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	   5,    5,    7,1, 7,2, 7,3, 7,0x12, 7,0x13, 7,4, 7,5, 7, 0x11, 7, 6, 7, 7, 7, 0x14, 7, 0x15, 7, 0x16, 7, 0x17, 7, 0x18, 7, 0x19, 7, 0x1A, 7, 0x1B,
; 													   5,    8,    8,1, 8,2, 8,3, 8,0x12, 8,0x13, 8,4, 8,5, 8, 0x11, 8, 6, 8, 7, 8, 0x14, 8, 0x15, 8, 0x16, 8, 0x17, 8, 0x18, 8, 0x19, 8, 0x1A, 8, 0x1B,
; 													   5,	 9,	   9,1, 9,2, 9,3, 9,0x12, 9,0x13, 9,4, 9,5, 9, 0x11, 9, 6, 9, 7, 9, 0x14, 9, 0x15, 9, 0x16, 9, 0x17, 9, 0x18, 9, 0x19, 9, 0x1A, 9, 0x1B,
; 													   
; 													   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; 
; 
; #ifndef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 34, 
; 	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 	  	   	  //5
; 							
; 							5, 2, 5,3, 5,6,   					  //8
; 							
; 							0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 
; 							0x02, 0x0D,	0x02, 0x0F,	2, 0x16,	  //14
; 							
; 							0x02, 0x14, 0x02, 0x0E,
; 							2,    0x15, 2,    0x10,	   			  //18
; 							
; 							5, 4, 
; 							6, 1,    6, 2,    6, 3,    6, 4,    6, 5,  
; 							6, 0x11, 		  	 	   6, 0x15, 6, 0x16,  
; 							6, 0x17, 6, 0x18, 6, 0x19, 6, 6,    6, 7,
; 							6, 0x1A, 6, 0x1B, 6, 0x14, 	  		   //+19
; 							
; 							6, 0x12, 6, 0x13, 
; 							
; /*							5, 8, 
; 							8, 1,	 8, 2,	  8, 3,    8, 4,	8,5,	   	 		  	 				   
; 							8, 0x11, 8, 0x12, 8, 0x13, 8, 0x15, 8, 0x16,
; 							8, 0x17, 8, 0x18, 8, 0x19, 8, 6,    8,7,
; 							8, 0x1A, 8, 0x1B, 8, 0x14, 			   //+19
; /*							
; 							5, 9, 
; 							9, 1,	 9, 2,	  9, 3,    9, 4,	9,5,	   	 		  	 				   
; 							9, 0x11, 9, 0x12, 9, 0x13, 9, 0x15, 9, 0x16,
; 							9, 0x17, 9, 0x18, 9, 0x19, 9, 6,    9,7,
; 							9, 0x1A, 9, 0x1B, 9, 0x14, 			   //+19
; */													
; 							5, 5,
; 							7, 1,    7, 2,    7, 3,    7, 4,    7, 5,  
; 							7, 0x11, 7, 0x12, 7, 0x13, 7, 0x15, 7, 0x16,  
; 							7, 0x17, 7, 0x18, 7, 0x19, 7, 6,    7, 7,
; 							7, 0x1A, 7, 0x1B, 7, 0x14, 	  		   //+19
; 							
; 														
; 							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
; 							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
; 							
; 							5,7, 0x05, 0x01, 
; 							
; 							0x02, 0x11, 0x02, 0x12, 0x02, 0x13,
; 							
; 							};    
; /*							
; 							0x02, 0x05, 0x02, 0x06, 
; 							0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,	0x02, 0x0B, 
; 							0x02, 0x0C, }; */
; #endif
; 							
; 
; 						
; 
; // VANC LINE NUMBER
; unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB = 0, pline_number_LSB = 0;
; 							
; 
; const char Response615_Message[] = {0x00, 0x06, 0x15, 5, chL, chI, chN, chE, NULL};
; 
; #ifndef RAW_DATA
; 
; // Name Presets
; const char Parameter333_Message[] = {0x00, 0x03, 0x33, 29, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_NO_PROMPT, 13, chN, cha, chm, che, SPACE, chP, chr, che, chs, che, cht, chs, NULL, 
; 							CHOICE_CONSTRAINT, 7, 1, 
; 							0x00, 0x01, 3, chO, chK, NULL, 
; 							};
; 
; // Preset 1
; const char Parameter334_Message[] = {0x00, 0x03, 0x34, 48, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 16, chP, chr, che, chs, che, cht, SPACE, NO1, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL, 
; 							CHOICE_CONSTRAINT, 23, 2, 
; 							0x00, 0x00, 9, chI, chn, cha, chc, cht, chi, chv, che, NULL, 
; 							0x00, 0x01, 7, chA, chc, cht, chi, chv, che, NULL, 
; 							};
;  
;  // Preset 2
; const char Parameter335_Message[] = {0x00, 0x03, 0x35, 48, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 16, chP, chr, che, chs, che, cht, SPACE, NO2, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL, 
; 							CHOICE_CONSTRAINT, 23, 2, 
; 							0x00, 0x00, 9, chI, chn, cha, chc, cht, chi, chv, che, NULL, 
; 							0x00, 0x01, 7, chA, chc, cht, chi, chv, che, NULL, 
; 							};
; 
; // Website 
; const char Parameter336_Message[] = {0x00, 0x03, 0x36, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; 
; // EMBEDDED INPUT
; char Response336_Message[] = {0x00, 0x03, 0x36, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; 							
; // Product ID 
; const char Parameter337_Message[] = {0x00, 0x03, 0x37, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; 
; // EMBEDDED INPUT
; char Response337_Message[] = {0x00, 0x03, 0x37, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; #endif
; 
; /*const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; 
; /*const char Parameter42_Message[] = {0x00, 0x04, 0x02, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; 
; const char Parameter43_Message[] = {0x00, 0x04, 0x03, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
; 
; const char Parameter44_Message[] = {0x00, 0x04, 0x04, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; 
; const char Parameter45_Message[] = {0x00, 0x04, 0x05, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO5, NULL, NULL_CONSTRAINT, 0};
; 
; const char Parameter46_Message[] = {0x00, 0x04, 0x06, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO6, NULL, NULL_CONSTRAINT, 0};
; 
; const char Parameter47_Message[] = {0x00, 0x04, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO7, NULL, NULL_CONSTRAINT, 0};
; /*
; char Response41_Message[128];
; char Response42_Message[128];
; char Response43_Message[128];
; char Response44_Message[128];
; char Response45_Message[128];
; char Response46_Message[128];
; //char Response47_Message[128];
; */
; 
; const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};
; 
; 
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};
; 
; 
; const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};
; 
; const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};
; 
; 
; const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};
; 
; 
; const char Response56_Message[] = {0x00, 0x05, 0x06, 6, chP, chG, chM, SPACE, NO3, NULL};
; 
; 
; const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};
; 
; const char Response58_Message[] = {0x00, 0x05, 0x08, 6, chP, chG, chM, SPACE, NO3, NULL};
; 
; const char Response59_Message[] = {0x00, 0x05, 0x09, 6, chP, chG, chM, SPACE, NO4, NULL};
; 
; char Current_Message[260];
;   							
; #ifndef RAW_DATA
; MultiFrameMessage Parameter31, Parameter32;
; MultiFrameMessage Parameter3C, Parameter3D, Parameter3E;
; MultiFrameMessage Parameter31B, Parameter31C, Parameter31D, Parameter31E;
; MultiFrameMessage Parameter31F, Response336, Response337;
; MultiFrameMessage Parameter323, Parameter333, Parameter334, Parameter335;
; MultiFrameMessage Parameter2D, Parameter330, Parameter331, Parameter332, Parameter336, Parameter337, Parameter210;
; #endif
; 
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, Menu5OID, MenuSet, MenuSet1, MenuSet2;
; //MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;
; 
; MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
; MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
; #ifdef RAW_DATA
; MultiFrameMessage MenuName5, Menu6OID, Response41, Response42, Response43, Response44, Response56, Response57, Response58, Response59;
; MultiFrameMessage Response45, Response46, Response47, Response51, Response52, Response53, Response54, Response55;
; #endif
; 
; MultiFrameMessage Current_Message_Parameter;
; 
; unsigned char parameter_change = NO;
; unsigned char parameter_tx_complete = YES;
; unsigned char parameter_refresh = PARAMETER_MIN;
; unsigned char aes1_lock=DOLBY_E, aes2_lock=COMPRESSED, aes3_lock=0, aes4_lock=0;
; unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
; unsigned char aes_lock1=COMPRESSED, aes_lock2=DOLBY_AC3;
; 
; unsigned char paes1_lock = 0xFF;
; unsigned char paes2_lock = 0xFF;
; unsigned char paes3_lock = 0xFF;
; unsigned char paes4_lock = 0xFF;
; unsigned char paes5_lock = 0xFF;
; unsigned char paes6_lock = 0xFF;
; unsigned char paes7_lock = 0xFF;
; unsigned char paes8_lock = 0xFF;
; unsigned char paes_lock1 = 0xFF;
; unsigned char paes_lock2 = 0xFF;
; 
; unsigned char psdi_format = 0xFF;
; unsigned char audio1 = 0, audio2 = 0;
; 
; unsigned char OID_check1 = 0;
; unsigned char OID_check0 = 0;
; unsigned char frame_tx = NO;
; 
; unsigned char vanc_detected, pvanc_detected, metadata_removal;
; unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994;
; 
; 		
; 							
; /******************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 310
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X16
	xjmp L5
X16:
X0:
	.dbline 310
	.dbline 311
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L7
X1:
	.dbline 311
	.dbline 312
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 313
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 314
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 316
; 	   //signal_status_change = YES;
; 	   }
	xjmp L8
L7:
	.dbline 317
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L9
X2:
	.dbline 317
	.dbline 318
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 319
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 320
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 322
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 323
;     else if ((psd != sd) || (phd != hd) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)){
	lds R2,_sd
	lds R3,_psd
	cp R3,R2
	brne L18
X3:
	lds R2,_hd
	lds R3,_phd
	cp R3,R2
	brne L18
X4:
	lds R2,_frame_rate_50
	lds R3,_pframe_rate_50
	cp R3,R2
	brne L18
X5:
	lds R2,_frame_rate_60
	lds R3,_pframe_rate_60
	cp R3,R2
	brne L18
X6:
	lds R2,_lock1080
	lds R3,_plock1080
	cp R3,R2
	brne L18
X7:
	lds R2,_lock720
	lds R3,_plock720
	cp R3,R2
	brne L18
X8:
	lds R2,_lock60_5994
	lds R3,_plock60_5994
	cp R3,R2
	breq L11
X9:
L18:
	.dbline 323
	.dbline 324
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 325
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 326
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 327
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 328
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 329
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 330
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 331
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 332
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 333
; 	   } 
	xjmp L12
L11:
	.dbline 334
; 	else if ((pline_number_LSB != line_number_LSB) || (pline_number_MSB != line_number_MSB)){
	lds R2,_line_number_LSB
	lds R3,_pline_number_LSB
	cp R3,R2
	brne L21
X10:
	lds R2,_line_number_MSB
	lds R3,_pline_number_MSB
	cp R3,R2
	breq L19
X11:
L21:
	.dbline 334
	.dbline 335
; 	   parameter_refresh = LINE_NUMBER;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 336
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 337
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 338
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 339
; 	   } 
	xjmp L20
L19:
	.dbline 340
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L22
X12:
	.dbline 340
	.dbline 341
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 342
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 343
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 344
; 	   }
	xjmp L23
L22:
	.dbline 407
; /*	else if (paes1_alarm != aes1_alarm){
; 	   parameter_refresh = AES1_LOCK_PARAM;
; 	   parameter_change = YES;
; 	   paes1_alarm = aes1_alarm;
; 	   }
; 	else if (paes2_alarm != aes2_alarm){
; 	   parameter_refresh = AES2_LOCK_PARAM;
; 	   parameter_change = YES;
; 	   paes2_alarm = aes2_alarm;
; 	   }
; 	else if (aes_lock1 != paes_lock1){
;  	   parameter_refresh = AES_LOCK1;
; 	   parameter_change = YES;
; 	   paes_lock1 = aes_lock1;
; 	   }
;  	else if (aes_lock2 != paes_lock2){
;  	   parameter_refresh = AES_LOCK2;
; 	   parameter_change = YES;
; 	   paes_lock2 = aes_lock2;
; 	   }
;  	else if (aes3_lock != paes3_lock){
;  	   parameter_refresh = AES3_LOCK;
; 	   parameter_change = YES;
; 	   paes3_lock = aes3_lock;
; 	   signal_status_change = YES;
; 	   }
;  	else if (aes4_lock != paes4_lock){
;  	   parameter_refresh = AES4_LOCK;
; 	   parameter_change = YES;
; 	   paes4_lock = aes4_lock;
; 	   signal_status_change = YES;
; 	   }
;     else if (aes5_lock != paes5_lock){
;  	   parameter_refresh = AES5_LOCK;
; 	   parameter_change = YES;
; 	   paes5_lock = aes5_lock;
; 	   signal_status_change = YES;
; 	   }
;  	else if (aes6_lock != paes6_lock){
;  	   parameter_refresh = AES6_LOCK;
; 	   parameter_change = YES;
; 	   paes6_lock = aes6_lock;
; 	   signal_status_change = YES;
; 	   }
;     else if (aes7_lock != paes7_lock){
;  	   parameter_refresh = AES7_LOCK;
; 	   parameter_change = YES;
; 	   paes7_lock = aes7_lock;
; 	   signal_status_change = YES;
; 	   }
;  	else if (aes8_lock != paes8_lock){
;  	   parameter_refresh = AES8_LOCK;
; 	   parameter_change = YES;
; 	   paes8_lock = aes8_lock;
; 	   signal_status_change = YES;
; 	   }
;     else if (signal_status_change == YES){
; 	   parameter_refresh = SIGNAL_STATUS;
; 	   parameter_change = YES;
; 	   signal_status_change = NO;
; 	   }*/
; 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L24
X13:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L24
X14:
	.dbline 407
	.dbline 408
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brlo L26
X15:
	.dbline 409
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L27
L26:
	.dbline 411
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L27:
	.dbline 412
; 	   }
L24:
L23:
L20:
L12:
L10:
L8:
	.dbline 413
;  	}
L5:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DATA_SETUP _DATA_SETUP fV
;           temp -> R20
	.even
_DATA_SETUP::
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 420
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 462
;    unsigned char temp;
;    
;   /*    
;    
;    *(Response43_Message + 0) = 0x00;
;    *(Response43_Message + 1) = 0x04;
;    *(Response43_Message + 2) = 0x03;
;    *(Response43_Message + 3) = 124;
;    
;    *(Response44_Message + 0) = 0x00;
;    *(Response44_Message + 1) = 0x04;
;    *(Response44_Message + 2) = 0x04;
;    *(Response44_Message + 3) = 124;
;   
;    *(Response45_Message + 0) = 0x00;
;    *(Response45_Message + 1) = 0x04;
;    *(Response45_Message + 2) = 0x05;
;    *(Response45_Message + 3) = 124;
;    
;    *(Response46_Message + 0) = 0x00;
;    *(Response46_Message + 1) = 0x04;
;    *(Response46_Message + 2) = 0x06;
;    *(Response46_Message + 3) = 124;
;    
;    *(Response47_Message + 0) = 0x00;
;    *(Response47_Message + 1) = 0x04;
;    *(Response47_Message + 2) = 0x07;
;    *(Response47_Message + 3) = 124;
;   
;    //*(ParamBoardRev_Message+8) = board_revision;
;    
;    *(Response41_Message + 0) = 0x00;
;    *(Response41_Message + 1) = 0x04;
;    *(Response41_Message + 2) = 0x01;
;    *(Response41_Message + 3) = 124;
; 
;    *(Response42_Message + 0) = 0x00;
;    *(Response42_Message + 1) = 0x04;
;    *(Response42_Message + 2) = 0x02;
;    *(Response42_Message + 3) = 124;
; */   
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 463
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 464
;    Menu0OID.CRC = getMessageCrc(Menu0OID_Message, Menu0OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu0OID
	lds R19,_Menu0OID+1
	ldi R16,<_Menu0OID_Message
	ldi R17,>_Menu0OID_Message
	xcall _getMessageCrc
	sts _Menu0OID+2+1,R17
	sts _Menu0OID+2,R16
	.dbline 466
; 
;    WDR();
	wdr
	.dbline 468
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 469
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 470
;    Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu1OID
	lds R19,_Menu1OID+1
	ldi R16,<_Menu1OID_Message
	ldi R17,>_Menu1OID_Message
	xcall _getMessageCrc
	sts _Menu1OID+2+1,R17
	sts _Menu1OID+2,R16
	.dbline 472
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,182
	.dbline 473
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 474
;    Menu2OID.CRC = getMessageCrc(Menu2OID_Message, Menu2OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu2OID
	lds R19,_Menu2OID+1
	ldi R16,<_Menu2OID_Message
	ldi R17,>_Menu2OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu2OID+2+1,R11
	sts _Menu2OID+2,R10
	.dbline 496
; 
;    
; #ifndef RAW_DATA   
;    temp = sizeof(Menu3OID_Message);
;    Menu3OID.length = temp;
;    Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);
; 
;    temp = sizeof(Menu4OID_Message);
;    Menu4OID.length = temp;
;    Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
; 
;    temp = sizeof(Menu5OID_Message);
;    Menu5OID.length = temp;
;    Menu5OID.CRC = getMessageCrc(Menu5OID_Message, Menu5OID.length, 0);
; #endif
; /*#ifdef RAW_DATA
;    temp = sizeof(Menu6OID_Message);
;    Menu6OID.length = temp;
;    Menu6OID.CRC = getMessageCrc(Menu6OID_Message, Menu6OID.length, 0);
; #endif   
;    */
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,140
	.dbline 497
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 498
;    ParamOIDS.CRC = getMessageCrc(ParamOIDS_Message, ParamOIDS.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamOIDS
	lds R19,_ParamOIDS+1
	ldi R16,<_ParamOIDS_Message
	ldi R17,>_ParamOIDS_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamOIDS+2+1,R11
	sts _ParamOIDS+2,R10
	.dbline 500
;    
;    WDR();
	wdr
	.dbline 508
;    
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;    
;    WDR();
	wdr
	.dbline 514
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 631
; #ifdef SAVE_SETTINGS_ENABLED   
;    temp = sizeof(Parameter3C_Message);
;    Parameter3C.length = temp;
;    Parameter3C.CRC = getMessageCrc(Parameter3C_Message, Parameter3C.length, 0);
;   
;    temp = sizeof(Parameter3D_Message);
;    Parameter3D.length = temp;
;    Parameter3D.CRC = getMessageCrc(Parameter3D_Message, Parameter3D.length, 0);
;    
;    temp = sizeof(Parameter3E_Message);
;    Parameter3E.length = temp;
;    Parameter3E.CRC = getMessageCrc(Parameter3E_Message, Parameter3E.length, 0);
; 
; #endif
; #ifndef RAW_DATA  
;    temp = sizeof(Parameter330_Message);
;    Parameter330.length = temp;
;    Parameter330.CRC = getMessageCrc(Parameter330_Message, Parameter330.length, 0);
;    
;    temp = sizeof(Parameter331_Message);
;    Parameter331.length = temp;
;    Parameter331.CRC = getMessageCrc(Parameter331_Message, Parameter331.length, 0);
;   
;    temp = sizeof(Parameter332_Message);
;    Parameter332.length = temp;
;    Parameter332.CRC = getMessageCrc(Parameter332_Message, Parameter332.length, 0);
; 
;  #endif  
;  #ifndef RAW_DATA  
;    temp = sizeof(Parameter333_Message);
;    Parameter333.length = temp;
;    Parameter333.CRC = getMessageCrc(Parameter333_Message, Parameter333.length, 0);
;  
;    temp = sizeof(Parameter334_Message);
;    Parameter334.length = temp;
;    Parameter334.CRC = getMessageCrc(Parameter334_Message, Parameter334.length, 0);
; 
;    temp = sizeof(Parameter335_Message);
;    Parameter335.length = temp;
;    Parameter335.CRC = getMessageCrc(Parameter335_Message, Parameter335.length, 0);
; 
;    temp = sizeof(Parameter336_Message);
;    Parameter336.length = temp;
;    Parameter336.CRC = getMessageCrc(Parameter336_Message, Parameter336.length, 0);
; 
;    temp = sizeof(Parameter337_Message);
;    Parameter337.length = temp;
;    Parameter337.CRC = getMessageCrc(Parameter337_Message, Parameter337.length, 0);
; 
;    temp = sizeof(Response336_Message);
;    Response336.length = temp;
;    Response336.CRC = getMessageCrc1(Response336_Message, Response336.length, 0);
; 
;    temp = sizeof(Response337_Message);
;    Response337.length = temp;
;    Response337.CRC = getMessageCrc1(Response337_Message, Response337.length, 0);
; #endif
; #ifdef RAW_DATA
; /*   temp = sizeof(Parameter41_Message);
;    Parameter41.length = temp;
;    Parameter41.CRC = getMessageCrc(Parameter41_Message, Parameter41.length, 0);
; 
; /*   temp = sizeof(Parameter42_Message);
;    Parameter42.length = temp;
;    Parameter42.CRC = getMessageCrc(Parameter42_Message, Parameter42.length, 0);
; 
;    temp = sizeof(Parameter43_Message);
;    Parameter43.length = temp;
;    Parameter43.CRC = getMessageCrc(Parameter43_Message, Parameter43.length, 0);
; 
;    temp = sizeof(Parameter44_Message);
;    Parameter44.length = temp;
;    Parameter44.CRC = getMessageCrc(Parameter44_Message, Parameter44.length, 0);
; 
;    temp = sizeof(Parameter45_Message);
;    Parameter45.length = temp;
;    Parameter45.CRC = getMessageCrc(Parameter45_Message, Parameter45.length, 0);
; 
;    temp = sizeof(Parameter46_Message);
;    Parameter46.length = temp;
;    Parameter46.CRC = getMessageCrc(Parameter46_Message, Parameter46.length, 0);
; 
;    temp = sizeof(Parameter47_Message);
;    Parameter47.length = temp;
;    Parameter47.CRC = getMessageCrc(Parameter47_Message, Parameter47.length, 0);
; 
;    temp = sizeof(Response41_Message);
;    Response41.length = temp;
;    Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
; 
;    temp = sizeof(Response42_Message);
;    Response42.length = temp;
;    Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
; 
;    temp = sizeof(Response43_Message);
;    Response43.length = temp;
;    Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
; /*   
;    temp = sizeof(Response44_Message);
;    Response44.length = temp;
;    Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);
; 
;    temp = sizeof(Response45_Message);
;    Response45.length = temp;
;    Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);
; 
;    temp = sizeof(Response46_Message);
;    Response46.length = temp;
;    Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
;    
;    temp = sizeof(Response47_Message);
;    Response47.length = temp;
;    Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
;    */
; #endif
; 
;    temp = sizeof(Response51_Message);
	ldi R20,13
	.dbline 632
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 633
;    Response51.CRC = getMessageCrc(Response51_Message, Response51.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response51
	lds R19,_Response51+1
	ldi R16,<_Response51_Message
	ldi R17,>_Response51_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response51+2+1,R11
	sts _Response51+2,R10
	.dbline 635
; 
;    temp = sizeof(Response52_Message);
	ldi R20,10
	.dbline 636
;    Response52.length = temp;
	mov R2,R20
	clr R3
	sts _Response52+1,R3
	sts _Response52,R2
	.dbline 637
;    Response52.CRC = getMessageCrc(Response52_Message, Response52.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response52
	lds R19,_Response52+1
	ldi R16,<_Response52_Message
	ldi R17,>_Response52_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response52+2+1,R11
	sts _Response52+2,R10
	.dbline 639
; 
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 640
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 641
;    Response53.CRC = getMessageCrc(Response53_Message, Response53.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response53
	lds R19,_Response53+1
	ldi R16,<_Response53_Message
	ldi R17,>_Response53_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response53+2+1,R11
	sts _Response53+2,R10
	.dbline 643
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 644
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 645
;    Response54.CRC = getMessageCrc(Response54_Message, Response54.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response54
	lds R19,_Response54+1
	ldi R16,<_Response54_Message
	ldi R17,>_Response54_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response54+2+1,R11
	sts _Response54+2,R10
	.dbline 647
; 
;    temp = sizeof(Response55_Message);
	.dbline 648
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 649
;    Response55.CRC = getMessageCrc(Response55_Message, Response55.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response55
	lds R19,_Response55+1
	ldi R16,<_Response55_Message
	ldi R17,>_Response55_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response55+2+1,R11
	sts _Response55+2,R10
	.dbline 651
; 
;    temp = sizeof(Response56_Message);
	.dbline 652
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 653
;    Response56.CRC = getMessageCrc(Response56_Message, Response56.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response56
	lds R19,_Response56+1
	ldi R16,<_Response56_Message
	ldi R17,>_Response56_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response56+2+1,R11
	sts _Response56+2,R10
	.dbline 655
; 
;    temp = sizeof(Response57_Message);
	.dbline 656
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 657
;    Response57.CRC = getMessageCrc(Response57_Message, Response57.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response57
	lds R19,_Response57+1
	ldi R16,<_Response57_Message
	ldi R17,>_Response57_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response57+2+1,R11
	sts _Response57+2,R10
	.dbline 659
; 
;    temp = sizeof(Response58_Message);
	.dbline 660
;    Response58.length = temp;
	mov R2,R20
	clr R3
	sts _Response58+1,R3
	sts _Response58,R2
	.dbline 661
;    Response58.CRC = getMessageCrc(Response58_Message, Response58.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response58
	lds R19,_Response58+1
	ldi R16,<_Response58_Message
	ldi R17,>_Response58_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response58+2+1,R11
	sts _Response58+2,R10
	.dbline 663
; 
;    temp = sizeof(Response59_Message);
	.dbline 664
;    Response59.length = temp;
	mov R2,R20
	clr R3
	sts _Response59+1,R3
	sts _Response59,R2
	.dbline 665
;    Response59.CRC = getMessageCrc(Response59_Message, Response59.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response59
	lds R19,_Response59+1
	ldi R16,<_Response59_Message
	ldi R17,>_Response59_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response59+2+1,R11
	sts _Response59+2,R10
	.dbline -2
L28:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 670
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 671
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X51
	xjmp L43
X51:
X17:
	.dbline 671
	.dbline 672
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 673
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L45
X18:
	lds R2,_start_parameter_dump
	tst R2
	brne L45
X19:
	.dbline 673
	.dbline 675
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 676
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 678
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 679
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 680
; 		  MOb_buffer[MOB_buffer_free].buffer[0] = CANTRAP_RESTART; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 682
; 		  
; 		  timer_constant = TIMER_CONSTANT;
	ldi R24,208
	ldi R25,7
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 685
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 686
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 687
; 	   	  }
	xjmp L44
L45:
	.dbline 688
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X52
	xjmp L48
X52:
X20:
	.dbline 688
	.dbline 689
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 690
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 692
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 693
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X53
	xjmp L50
X53:
X21:
	.dbline 693
	.dbline 694
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 696
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 697
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 699
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 700
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 702
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 704
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L59
X22:
	.dbline 704
	.dbline 705
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 706
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 707
; 			   	  	 }
	xjmp L51
L59:
	.dbline 708
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L65
X23:
	.dbline 708
	.dbline 709
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 710
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 711
; 			   	  	   }
	xjmp L51
L65:
	.dbline 712
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L71
X24:
	.dbline 712
	.dbline 713
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 714
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 715
; 			   	  	   }
	xjmp L51
L71:
	.dbline 716
; 			   	  else{
	.dbline 717
; 			      	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 718
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 719
; 			   	  	   }
	.dbline 720
; 			   }
	xjmp L51
L50:
	.dbline 722
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X54
	xjmp L81
X54:
X25:
	.dbline 722
	.dbline 723
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 724
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 725
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 727
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 728
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 730
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 732
; 		 	   // value
; 		 	   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L90
X26:
	.dbline 732
	.dbline 733
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 734
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 735
; 			   	  	 }
	xjmp L82
L90:
	.dbline 736
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L96
X27:
	.dbline 736
	.dbline 737
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 738
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 739
; 			   	  	   }
	xjmp L82
L96:
	.dbline 740
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L102
X28:
	.dbline 740
	.dbline 741
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 742
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 743
; 			   	  	   }
	xjmp L82
L102:
	.dbline 744
; 			   	  else{
	.dbline 745
; 			      	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 746
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 747
; 			   	  	   }
	.dbline 748
; 			   }
	xjmp L82
L81:
	.dbline 938
; /*		   else if (parameter_refresh == AES1_LOCK_PARAM){ 
; 			   /*message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 4;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; 
; 		 	   //SAVE_INFORMATION_EEPROM();
; 			   reboot_device = YES;
; 			   }
; 		   
; /*		   else if (parameter_refresh == AES2_LOCK_PARAM){ 
; 			   /*message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 4;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; 
; 		 	   //SAVE_INFORMATION_EEPROM();
; 			   reboot_device = YES;
; 			   }
; 		   
; 		   else if (parameter_refresh == AES3_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes3_lock == DOLBY_E){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
; 			   	  }
; 			   else if (aes3_lock == DOLBY_AC3){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
; 			   	  }
; 			   else if (aes3_lock != NO_LOCK){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }
; 		   else if (parameter_refresh == AES4_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x06;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes4_lock == DOLBY_E){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
; 			   	  }
; 			   else if (aes4_lock == DOLBY_AC3){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
; 			   	  }
; 			   else if (aes4_lock != NO_LOCK){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }
; 		   else if (parameter_refresh == AES5_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes5_lock == DOLBY_E){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
; 			   	  }
; 			   else if (aes5_lock == DOLBY_AC3){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
; 			   	  }
; 			   else if (aes5_lock != NO_LOCK){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }
; 		   else if (parameter_refresh == AES6_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x08;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes6_lock == DOLBY_E){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
; 			   	  }
; 			   else if (aes6_lock == DOLBY_AC3){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
; 			   	  }
; 			   else if (aes6_lock != NO_LOCK){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }
; 		   else if (parameter_refresh == AES7_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x09;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes7_lock == DOLBY_E){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
; 			   	  }
; 			   else if (aes7_lock == DOLBY_AC3){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
; 			   	  }
; 			   else if (aes7_lock != NO_LOCK){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }
; 		   else if (parameter_refresh == AES8_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0A;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes8_lock == DOLBY_E){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
; 			   	  }
; 			   else if (aes8_lock == DOLBY_AC3){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
; 			   	  }
; 			   else if (aes8_lock != NO_LOCK){  // AES2
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }*/
; 		   
; 		   else if (parameter_refresh == LINE_NUMBER){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X55
	xjmp L112
X55:
X29:
	.dbline 938
	.dbline 939
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 940
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 941
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 943
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 944
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0E;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,14
	std z+0,R24
	.dbline 946
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 948
; 		 	   // value
; 		 	   MOb_buffer[MOB_buffer_free].buffer[4] = line_number_MSB;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_line_number_MSB
	std z+0,R2
	.dbline 949
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_line_number_LSB
	std z+0,R2
	.dbline 950
; 			   }
	xjmp L113
L112:
	.dbline 951
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X56
	xjmp L125
X56:
X30:
	.dbline 951
	.dbline 952
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 953
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 954
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 956
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 957
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0D;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,13
	std z+0,R24
	.dbline 959
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 961
; 		 	   // value
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L134
X31:
	.dbline 961
	.dbline 962
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 963
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 964
; 			   	  }
	xjmp L126
L134:
	.dbline 965
; 			   else{ 
	.dbline 966
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 967
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 968
; 			   	  }
	.dbline 969
; 			   }
	xjmp L126
L125:
	.dbline 971
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X57
	xjmp L144
X57:
X32:
	.dbline 971
	.dbline 972
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 973
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 974
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 976
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 977
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 979
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 981
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L153
X33:
	.dbline 981
	.dbline 983
; 			   	  //if (sdi_alarm == YES){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 984
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 990
; 				  	/* }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L145
L153:
	.dbline 991
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X58
	xjmp L159
X58:
X34:
	.dbline 991
	.dbline 997
; /*			   	  if (sdi_alarm == NO){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X59
	xjmp L161
X59:
X35:
	.dbline 997
	.dbline 998
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L163
X36:
	.dbline 998
	.dbline 999
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1000
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1001
; 				  	 	}
	xjmp L145
L163:
	.dbline 1002
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L169
X37:
	lds R2,_lock60_5994
	tst R2
	brne L169
X38:
	.dbline 1002
	.dbline 1003
; 					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1004
; 			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 1005
; 				  	 	  }
	xjmp L145
L169:
	.dbline 1006
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X60
	xjmp L145
X60:
X39:
	lds R24,_lock60_5994
	cpi R24,1
	breq X61
	xjmp L145
X61:
X40:
	.dbline 1006
	.dbline 1007
; 					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1008
; 			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,32
	std z+0,R24
	.dbline 1009
; 				  	 	  }
	.dbline 1010
; 			   	  	 }
	xjmp L145
L161:
	.dbline 1011
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X62
	xjmp L181
X62:
X41:
	.dbline 1011
	.dbline 1012
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L183
X42:
	lds R2,_lock60_5994
	tst R2
	brne L183
X43:
	.dbline 1012
	.dbline 1013
; 					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1014
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,64
	std z+0,R24
	.dbline 1015
; 				  	 	}
	xjmp L145
L183:
	.dbline 1016
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X63
	xjmp L145
X63:
X44:
	lds R24,_lock60_5994
	cpi R24,1
	breq X64
	xjmp L145
X64:
X45:
	.dbline 1016
	.dbline 1017
; 					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1018
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,128
	std z+0,R24
	.dbline 1019
; 				  	 	}
	.dbline 1020
; 			   	  	 }
	xjmp L145
L181:
	.dbline 1021
; 				  else{
	.dbline 1022
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1023
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,256
	ldi R25,1
	std z+0,R24
	.dbline 1024
; 				  	 }	
	.dbline 1026
; 				  //}
; 				  }
	xjmp L145
L159:
	.dbline 1027
; 			   else{
	.dbline 1029
; 			     // if (sdi_alarm == YES){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1030
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1036
; 				 /* 	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 1037
; 			   }
	xjmp L145
L144:
	.dbline 1038
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X65
	xjmp L203
X65:
X46:
	.dbline 1038
	.dbline 1039
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1040
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1041
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1042
; 		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1044
; 		 		 // OID for which the value will be provided
; 		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1045
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x04; //0x02
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1047
; 				 // data field length  = 2
; 		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1049
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L212
X47:
	.dbline 1049
	.dbline 1050
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1051
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1052
; 			   	 	}
	xjmp L213
L212:
	.dbline 1053
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L218
X48:
	.dbline 1053
	.dbline 1054
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1055
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1056
; 			   	 	}
	xjmp L219
L218:
	.dbline 1057
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L224
X49:
	.dbline 1057
	.dbline 1058
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1059
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1060
; 			   	 	}
	xjmp L225
L224:
	.dbline 1061
; 				 else{
	.dbline 1062
; 			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1063
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1064
; 			   	 	}
L225:
L219:
L213:
	.dbline 1065
; 			     }
L203:
L145:
L126:
L113:
L82:
L51:
	.dbline 1067
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1068
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1070
; 			
; 			timer_constant = TIMER_CONSTANT;
	ldi R24,208
	ldi R25,7
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1072
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1073
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1076
; 	   
; 	   		
; 			}
	xjmp L44
L48:
	.dbline 1077
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L44
X50:
	.dbline 1077
	.dbline 1078
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1080
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1081
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1083
; 	   
; 			}
	.dbline 1085
; 	   
; 	}
	xjmp L44
L43:
	.dbline 1086
;  else{
	.dbline 1087
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1088
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1089
; 	 }
L44:
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area func_lit(rom, con, rel)
L3862:
	.word `L3853
	.word `L237
	.word `L240
	.word `L247
	.word `L255
	.word `L237
	.word `L1217
	.word `L3630
	.word `L237
	.word `L237
	.word `L237
	.word `L237
	.word `L237
	.word `L3759
	.word `L3777
	.word `L3801
	.word `L3833
	.word `L237
	.word `L237
	.word `L3855
	.word `L3857
	.word `L3859
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> <dead>
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 1093
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1097
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1098
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X774
	xjmp L237
X774:
X66:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X775
	xjmp L237
X775:
X67:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L3862-134
	ldi R25,>L3862-134
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	ijmp
X68:
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
	.dbline 1098
L240:
	.dbline 1100
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1101
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1102
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1103
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1106
; 		 
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1108
; 		 // number of parameters = 10
; 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1109
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDS_Message+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R26,<_ParamOIDS_Message+3
	ldi R27,>_ParamOIDS_Message+3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1112
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L238
L247:
	.dbline 1114
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1116
; 		 
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R10
	movw R4,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L248
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L248
X70:
	.dbline 1116
	.dbline 1117
; 		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDS_Message
	ldi R19,>_ParamOIDS_Message
	ldi R24,<_ParamOIDS
	ldi R25,>_ParamOIDS
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	sts _frame_count,R16
	.dbline 1118
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1119
; 			}
	xjmp L238
L248:
	.dbline 1120
; 		 else{
	.dbline 1122
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1123
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1125
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 1126
; 		 	 }
	.dbline 1127
; 		 break;
	xjmp L238
L255:
	.dbline 1129
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1130
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X776
	xjmp L256
X776:
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L256
X72:
	.dbline 1130
	.dbline 1131
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L262
X73:
	.dbline 1131
	.dbline 1132
; 			   MESSAGE_CREATOR_PARAMETER_22();
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 1133
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1134
; 			   }
L262:
	.dbline 1136
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1137
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1138
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X777
	xjmp L238
X777:
X74:
	.dbline 1139
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1140
; 		 	}
	xjmp L238
L256:
	.dbline 1141
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X778
	xjmp L266
X778:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L266
X76:
	.dbline 1141
	.dbline 1142
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L272
X77:
	.dbline 1142
	.dbline 1143
; 			   MESSAGE_CREATOR_PARAMETER_23();
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 1144
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1145
; 			   }
L272:
	.dbline 1147
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1148
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1149
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X779
	xjmp L238
X779:
X78:
	.dbline 1150
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1151
; 		 	}
	xjmp L238
L266:
	.dbline 1152
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X780
	xjmp L276
X780:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L276
X80:
	.dbline 1152
	.dbline 1153
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L282
X81:
	.dbline 1153
	.dbline 1154
; 			   MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 1155
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1156
; 			   }
L282:
	.dbline 1158
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1159
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1160
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X781
	xjmp L238
X781:
X82:
	.dbline 1161
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1162
; 		 	}
	xjmp L238
L276:
	.dbline 1163
; 	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X782
	xjmp L286
X782:
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	brne L286
X84:
	.dbline 1163
	.dbline 1164
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L292
X85:
	.dbline 1164
	.dbline 1165
; 			   MESSAGE_CREATOR_PARAMETER_210();
	xcall _MESSAGE_CREATOR_PARAMETER_210
	.dbline 1166
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1167
; 			   }
L292:
	.dbline 1169
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1170
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1171
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X783
	xjmp L238
X783:
X86:
	.dbline 1172
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1173
; 		 	}
	xjmp L238
L286:
	.dbline 1174
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X784
	xjmp L296
X784:
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L296
X88:
	.dbline 1174
	.dbline 1175
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L302
X89:
	.dbline 1175
	.dbline 1176
; 			   MESSAGE_CREATOR_PARAMETER_214();
	xcall _MESSAGE_CREATOR_PARAMETER_214
	.dbline 1177
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1178
; 			   }
L302:
	.dbline 1180
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1181
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1182
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X785
	xjmp L238
X785:
X90:
	.dbline 1183
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1184
; 		 	}
	xjmp L238
L296:
	.dbline 1186
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X786
	xjmp L306
X786:
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L306
X92:
	.dbline 1186
	.dbline 1187
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L312
X93:
	.dbline 1187
	.dbline 1188
; 			   MESSAGE_CREATOR_PARAMETER_215();
	xcall _MESSAGE_CREATOR_PARAMETER_215
	.dbline 1189
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1190
; 			   }
L312:
	.dbline 1192
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1193
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1194
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X787
	xjmp L238
X787:
X94:
	.dbline 1195
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1196
; 		 	}
	xjmp L238
L306:
	.dbline 1197
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X788
	xjmp L316
X788:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L316
X96:
	.dbline 1197
	.dbline 1198
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L322
X97:
	.dbline 1198
	.dbline 1199
; 			  	 MESSAGE_CREATOR_PARAMETER_216();
	xcall _MESSAGE_CREATOR_PARAMETER_216
	.dbline 1200
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1201
; 				 }
L322:
	.dbline 1203
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1204
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1206
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X789
	xjmp L238
X789:
X98:
	.dbline 1207
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1208
; 		 	  }
	xjmp L238
L316:
	.dbline 1210
; ///6		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X790
	xjmp L326
X790:
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L326
X100:
	.dbline 1210
	.dbline 1211
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L332
X101:
	.dbline 1211
	.dbline 1212
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1213
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1214
; 				 }
L332:
	.dbline 1216
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1217
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1219
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X791
	xjmp L238
X791:
X102:
	.dbline 1220
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1221
; 		 	  }
	xjmp L238
L326:
	.dbline 1222
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X792
	xjmp L336
X792:
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L336
X104:
	.dbline 1222
	.dbline 1223
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L342
X105:
	.dbline 1223
	.dbline 1224
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(7,1);
	ldi R18,1
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1225
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1226
; 				 }
L342:
	.dbline 1228
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1229
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1231
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X793
	xjmp L238
X793:
X106:
	.dbline 1232
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1233
; 		 	  }
	xjmp L238
L336:
	.dbline 1234
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X794
	xjmp L346
X794:
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L346
X108:
	.dbline 1234
	.dbline 1235
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L352
X109:
	.dbline 1235
	.dbline 1236
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(8,1);
	ldi R18,1
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1237
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1238
; 				 }
L352:
	.dbline 1240
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1241
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1243
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X795
	xjmp L238
X795:
X110:
	.dbline 1244
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1245
; 		 	  }
	xjmp L238
L346:
	.dbline 1246
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X796
	xjmp L356
X796:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L356
X112:
	.dbline 1246
	.dbline 1247
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L362
X113:
	.dbline 1247
	.dbline 1248
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(9,1);
	ldi R18,1
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1249
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1250
; 				 }
L362:
	.dbline 1252
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1253
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1255
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X797
	xjmp L238
X797:
X114:
	.dbline 1256
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1257
; 		 	  }
	xjmp L238
L356:
	.dbline 1260
; //		 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X798
	xjmp L366
X798:
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L366
X116:
	.dbline 1260
	.dbline 1261
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L372
X117:
	.dbline 1261
	.dbline 1262
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1263
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1264
; 				 }
L372:
	.dbline 1266
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1267
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1269
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X799
	xjmp L238
X799:
X118:
	.dbline 1270
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1271
; 		 	}
	xjmp L238
L366:
	.dbline 1272
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X800
	xjmp L376
X800:
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L376
X120:
	.dbline 1272
	.dbline 1273
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L382
X121:
	.dbline 1273
	.dbline 1274
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(7,2);
	ldi R18,2
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1275
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1276
; 				 }
L382:
	.dbline 1278
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1279
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1281
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X801
	xjmp L238
X801:
X122:
	.dbline 1282
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1283
; 		 	}
	xjmp L238
L376:
	.dbline 1284
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X802
	xjmp L386
X802:
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L386
X124:
	.dbline 1284
	.dbline 1285
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L392
X125:
	.dbline 1285
	.dbline 1286
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(8,2);
	ldi R18,2
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1287
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1288
; 				 }
L392:
	.dbline 1290
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1291
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1293
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X803
	xjmp L238
X803:
X126:
	.dbline 1294
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1295
; 		 	}
	xjmp L238
L386:
	.dbline 1296
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X804
	xjmp L396
X804:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L396
X128:
	.dbline 1296
	.dbline 1297
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L402
X129:
	.dbline 1297
	.dbline 1298
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(9,2);
	ldi R18,2
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1299
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1300
; 				 }
L402:
	.dbline 1302
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1303
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1305
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X805
	xjmp L238
X805:
X130:
	.dbline 1306
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1307
; 		 	}
	xjmp L238
L396:
	.dbline 1309
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X806
	xjmp L406
X806:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L406
X132:
	.dbline 1309
	.dbline 1310
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L412
X133:
	.dbline 1310
	.dbline 1311
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1312
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1313
; 				 }
L412:
	.dbline 1315
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1316
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1318
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X807
	xjmp L238
X807:
X134:
	.dbline 1319
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1320
; 		 	}
	xjmp L238
L406:
	.dbline 1321
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X808
	xjmp L416
X808:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L416
X136:
	.dbline 1321
	.dbline 1322
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L422
X137:
	.dbline 1322
	.dbline 1323
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(7,3);
	ldi R18,3
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1324
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1325
; 				 }
L422:
	.dbline 1327
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1328
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1330
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X809
	xjmp L238
X809:
X138:
	.dbline 1331
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1332
; 		 	}
	xjmp L238
L416:
	.dbline 1333
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X810
	xjmp L426
X810:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L426
X140:
	.dbline 1333
	.dbline 1334
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L432
X141:
	.dbline 1334
	.dbline 1335
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(8,3);
	ldi R18,3
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1336
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1337
; 				 }
L432:
	.dbline 1339
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1340
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1342
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X811
	xjmp L238
X811:
X142:
	.dbline 1343
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1344
; 		 	}
	xjmp L238
L426:
	.dbline 1345
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 3)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X812
	xjmp L436
X812:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L436
X144:
	.dbline 1345
	.dbline 1346
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L442
X145:
	.dbline 1346
	.dbline 1347
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(9,3);
	ldi R18,3
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1348
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1349
; 				 }
L442:
	.dbline 1351
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1352
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1354
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X813
	xjmp L238
X813:
X146:
	.dbline 1355
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1356
; 		 	}
	xjmp L238
L436:
	.dbline 1359
; //		 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X814
	xjmp L446
X814:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L446
X148:
	.dbline 1359
	.dbline 1360
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L452
X149:
	.dbline 1360
	.dbline 1361
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_64_74
	.dbline 1362
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1363
; 				 }
L452:
	.dbline 1365
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1366
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1368
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X815
	xjmp L238
X815:
X150:
	.dbline 1369
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1370
; 		 	}
	xjmp L238
L446:
	.dbline 1371
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X816
	xjmp L456
X816:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L456
X152:
	.dbline 1371
	.dbline 1372
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L462
X153:
	.dbline 1372
	.dbline 1373
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(7,4);
	ldi R18,4
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_64_74
	.dbline 1374
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1375
; 				 }
L462:
	.dbline 1377
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1378
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1380
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X817
	xjmp L238
X817:
X154:
	.dbline 1381
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1382
; 		 	}
	xjmp L238
L456:
	.dbline 1384
; 
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X818
	xjmp L466
X818:
X155:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L466
X156:
	.dbline 1384
	.dbline 1385
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L472
X157:
	.dbline 1385
	.dbline 1386
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(8,4);
	ldi R18,4
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_64_74
	.dbline 1387
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1388
; 				 }
L472:
	.dbline 1390
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1391
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1393
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X819
	xjmp L238
X819:
X158:
	.dbline 1394
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1395
; 		 	}
	xjmp L238
L466:
	.dbline 1396
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X820
	xjmp L476
X820:
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L476
X160:
	.dbline 1396
	.dbline 1397
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L482
X161:
	.dbline 1397
	.dbline 1398
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(9,4);
	ldi R18,4
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_64_74
	.dbline 1399
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1400
; 				 }
L482:
	.dbline 1402
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1403
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1405
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X821
	xjmp L238
X821:
X162:
	.dbline 1406
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1407
; 		 	}
	xjmp L238
L476:
	.dbline 1409
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X822
	xjmp L486
X822:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L486
X164:
	.dbline 1409
	.dbline 1410
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L492
X165:
	.dbline 1410
	.dbline 1411
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1412
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1413
; 				 }
L492:
	.dbline 1415
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1416
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1418
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X823
	xjmp L238
X823:
X166:
	.dbline 1419
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1420
; 		 	}
	xjmp L238
L486:
	.dbline 1421
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X824
	xjmp L496
X824:
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L496
X168:
	.dbline 1421
	.dbline 1422
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L502
X169:
	.dbline 1422
	.dbline 1423
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(7,5);
	ldi R18,5
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1424
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1425
; 				 }
L502:
	.dbline 1427
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1428
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1430
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X825
	xjmp L238
X825:
X170:
	.dbline 1431
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1432
; 		 	}
	xjmp L238
L496:
	.dbline 1433
;          else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X826
	xjmp L506
X826:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L506
X172:
	.dbline 1433
	.dbline 1434
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L512
X173:
	.dbline 1434
	.dbline 1435
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(8,5);
	ldi R18,5
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1436
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1437
; 				 }
L512:
	.dbline 1439
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1440
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1442
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X827
	xjmp L238
X827:
X174:
	.dbline 1443
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1444
; 		 	}
	xjmp L238
L506:
	.dbline 1445
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X828
	xjmp L516
X828:
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L516
X176:
	.dbline 1445
	.dbline 1446
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L522
X177:
	.dbline 1446
	.dbline 1447
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(9,5);
	ldi R18,5
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1448
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1449
; 				 }
L522:
	.dbline 1451
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1452
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1454
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X829
	xjmp L238
X829:
X178:
	.dbline 1455
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1456
; 		 	}
	xjmp L238
L516:
	.dbline 1458
; 		 //			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X830
	xjmp L526
X830:
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L526
X180:
	.dbline 1458
	.dbline 1459
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L532
X181:
	.dbline 1459
	.dbline 1460
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1461
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1462
; 				 }
L532:
	.dbline 1464
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1465
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1467
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X831
	xjmp L238
X831:
X182:
	.dbline 1468
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1469
; 		 	}
	xjmp L238
L526:
	.dbline 1470
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X832
	xjmp L536
X832:
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L536
X184:
	.dbline 1470
	.dbline 1471
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L542
X185:
	.dbline 1471
	.dbline 1472
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(7,6);
	ldi R18,6
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1473
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1474
; 				 }
L542:
	.dbline 1476
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1477
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1479
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X833
	xjmp L238
X833:
X186:
	.dbline 1480
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1481
; 		 	}
	xjmp L238
L536:
	.dbline 1483
;          
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X834
	xjmp L546
X834:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L546
X188:
	.dbline 1483
	.dbline 1484
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L552
X189:
	.dbline 1484
	.dbline 1485
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(8,6);
	ldi R18,6
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1486
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1487
; 				 }
L552:
	.dbline 1489
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1490
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1492
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X835
	xjmp L238
X835:
X190:
	.dbline 1493
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1494
; 		 	}
	xjmp L238
L546:
	.dbline 1495
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X836
	xjmp L556
X836:
X191:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L556
X192:
	.dbline 1495
	.dbline 1496
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L562
X193:
	.dbline 1496
	.dbline 1497
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(9,6);
	ldi R18,6
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1498
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1499
; 				 }
L562:
	.dbline 1501
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1502
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1504
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X837
	xjmp L238
X837:
X194:
	.dbline 1505
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1506
; 		 	}
	xjmp L238
L556:
	.dbline 1509
;     			
;     //			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X838
	xjmp L566
X838:
X195:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L566
X196:
	.dbline 1509
	.dbline 1510
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L572
X197:
	.dbline 1510
	.dbline 1511
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1512
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1513
; 				 }
L572:
	.dbline 1515
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1516
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1518
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X839
	xjmp L238
X839:
X198:
	.dbline 1519
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1520
; 		 	}
	xjmp L238
L566:
	.dbline 1521
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X840
	xjmp L576
X840:
X199:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L576
X200:
	.dbline 1521
	.dbline 1522
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L582
X201:
	.dbline 1522
	.dbline 1523
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(7,7);
	ldi R18,7
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1524
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1525
; 				 }
L582:
	.dbline 1527
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1528
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1530
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X841
	xjmp L238
X841:
X202:
	.dbline 1531
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1532
; 		 	}
	xjmp L238
L576:
	.dbline 1533
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X842
	xjmp L586
X842:
X203:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L586
X204:
	.dbline 1533
	.dbline 1534
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L592
X205:
	.dbline 1534
	.dbline 1535
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(8,7);
	ldi R18,7
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1536
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1537
; 				 }
L592:
	.dbline 1539
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1540
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1542
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X843
	xjmp L238
X843:
X206:
	.dbline 1543
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1544
; 		 	}
	xjmp L238
L586:
	.dbline 1545
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X844
	xjmp L596
X844:
X207:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L596
X208:
	.dbline 1545
	.dbline 1546
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L602
X209:
	.dbline 1546
	.dbline 1547
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(9,7);
	ldi R18,7
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1548
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1549
; 				 }
L602:
	.dbline 1551
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1552
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1554
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X845
	xjmp L238
X845:
X210:
	.dbline 1555
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1556
; 		 	}
	xjmp L238
L596:
	.dbline 1558
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X846
	xjmp L606
X846:
X211:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L606
X212:
	.dbline 1558
	.dbline 1559
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L612
X213:
	.dbline 1559
	.dbline 1560
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(6,0x11);
	ldi R18,17
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1561
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1562
; 				 }
L612:
	.dbline 1564
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1565
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1567
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X847
	xjmp L238
X847:
X214:
	.dbline 1568
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1569
; 		 	}
	xjmp L238
L606:
	.dbline 1570
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X848
	xjmp L616
X848:
X215:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L616
X216:
	.dbline 1570
	.dbline 1571
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L622
X217:
	.dbline 1571
	.dbline 1572
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(7,0x11);
	ldi R18,17
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1573
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1574
; 				 }
L622:
	.dbline 1576
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1577
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1579
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X849
	xjmp L238
X849:
X218:
	.dbline 1580
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1581
; 		 	}
	xjmp L238
L616:
	.dbline 1582
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X850
	xjmp L626
X850:
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L626
X220:
	.dbline 1582
	.dbline 1583
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L632
X221:
	.dbline 1583
	.dbline 1584
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(8,0x11);
	ldi R18,17
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1585
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1586
; 				 }
L632:
	.dbline 1588
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1589
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1591
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X851
	xjmp L238
X851:
X222:
	.dbline 1592
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1593
; 		 	}
	xjmp L238
L626:
	.dbline 1594
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X852
	xjmp L636
X852:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L636
X224:
	.dbline 1594
	.dbline 1595
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L642
X225:
	.dbline 1595
	.dbline 1596
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(9,0x11);
	ldi R18,17
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1597
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1598
; 				 }
L642:
	.dbline 1600
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1601
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1603
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X853
	xjmp L238
X853:
X226:
	.dbline 1604
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1605
; 		 	}
	xjmp L238
L636:
	.dbline 1607
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X854
	xjmp L646
X854:
X227:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L646
X228:
	.dbline 1607
	.dbline 1608
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L652
X229:
	.dbline 1608
	.dbline 1609
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(6,0x12);
	ldi R18,18
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1610
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1611
; 				 }
L652:
	.dbline 1613
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1614
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1616
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X855
	xjmp L238
X855:
X230:
	.dbline 1617
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1618
; 		 	}
	xjmp L238
L646:
	.dbline 1619
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X856
	xjmp L656
X856:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L656
X232:
	.dbline 1619
	.dbline 1620
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L662
X233:
	.dbline 1620
	.dbline 1621
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(7,0x12);
	ldi R18,18
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1622
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1623
; 				 }
L662:
	.dbline 1625
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1626
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1628
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X857
	xjmp L238
X857:
X234:
	.dbline 1629
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1630
; 		 	}
	xjmp L238
L656:
	.dbline 1631
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X858
	xjmp L666
X858:
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L666
X236:
	.dbline 1631
	.dbline 1632
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L672
X237:
	.dbline 1632
	.dbline 1633
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(8,0x12);
	ldi R18,18
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1634
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1635
; 				 }
L672:
	.dbline 1637
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1638
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1640
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X859
	xjmp L238
X859:
X238:
	.dbline 1641
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1642
; 		 	}
	xjmp L238
L666:
	.dbline 1643
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X860
	xjmp L676
X860:
X239:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L676
X240:
	.dbline 1643
	.dbline 1644
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L682
X241:
	.dbline 1644
	.dbline 1645
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(9,0x12);
	ldi R18,18
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1646
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1647
; 				 }
L682:
	.dbline 1649
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1650
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1652
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X861
	xjmp L238
X861:
X242:
	.dbline 1653
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1654
; 		 	}
	xjmp L238
L676:
	.dbline 1656
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X862
	xjmp L686
X862:
X243:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L686
X244:
	.dbline 1656
	.dbline 1657
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L692
X245:
	.dbline 1657
	.dbline 1658
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(6,0x13);
	ldi R18,19
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1659
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1660
; 				 }
L692:
	.dbline 1662
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1663
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1665
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X863
	xjmp L238
X863:
X246:
	.dbline 1666
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1667
; 		 	}
	xjmp L238
L686:
	.dbline 1668
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X864
	xjmp L696
X864:
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L696
X248:
	.dbline 1668
	.dbline 1669
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L702
X249:
	.dbline 1669
	.dbline 1670
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(7,0x13);
	ldi R18,19
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1671
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1672
; 				 }
L702:
	.dbline 1674
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1675
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1677
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X865
	xjmp L238
X865:
X250:
	.dbline 1678
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1679
; 		 	}
	xjmp L238
L696:
	.dbline 1680
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X866
	xjmp L706
X866:
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L706
X252:
	.dbline 1680
	.dbline 1681
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L712
X253:
	.dbline 1681
	.dbline 1682
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(8,0x13);
	ldi R18,19
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1683
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1684
; 				 }
L712:
	.dbline 1686
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1687
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1689
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X867
	xjmp L238
X867:
X254:
	.dbline 1690
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1691
; 		 	}
	xjmp L238
L706:
	.dbline 1692
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X868
	xjmp L716
X868:
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L716
X256:
	.dbline 1692
	.dbline 1693
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L722
X257:
	.dbline 1693
	.dbline 1694
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(9,0x13);
	ldi R18,19
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1695
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1696
; 				 }
L722:
	.dbline 1698
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1699
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1701
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X869
	xjmp L238
X869:
X258:
	.dbline 1702
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1703
; 		 	}
	xjmp L238
L716:
	.dbline 1705
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X870
	xjmp L726
X870:
X259:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L726
X260:
	.dbline 1705
	.dbline 1706
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L732
X261:
	.dbline 1706
	.dbline 1707
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(6,0x14);
	ldi R18,20
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1708
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1709
; 				 }
L732:
	.dbline 1711
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1712
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1714
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X871
	xjmp L238
X871:
X262:
	.dbline 1715
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1716
; 		 	}
	xjmp L238
L726:
	.dbline 1717
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X872
	xjmp L736
X872:
X263:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L736
X264:
	.dbline 1717
	.dbline 1718
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L742
X265:
	.dbline 1718
	.dbline 1719
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(7,0x14);
	ldi R18,20
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1720
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1721
; 				 }
L742:
	.dbline 1723
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1724
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1726
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X873
	xjmp L238
X873:
X266:
	.dbline 1727
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1728
; 		 	}
	xjmp L238
L736:
	.dbline 1729
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X874
	xjmp L746
X874:
X267:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L746
X268:
	.dbline 1729
	.dbline 1730
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L752
X269:
	.dbline 1730
	.dbline 1731
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(8,0x14);
	ldi R18,20
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1732
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1733
; 				 }
L752:
	.dbline 1735
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1736
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1738
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X875
	xjmp L238
X875:
X270:
	.dbline 1739
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1740
; 		 	}
	xjmp L238
L746:
	.dbline 1741
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X876
	xjmp L756
X876:
X271:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L756
X272:
	.dbline 1741
	.dbline 1742
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L762
X273:
	.dbline 1742
	.dbline 1743
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(9,0x14);
	ldi R18,20
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1744
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1745
; 				 }
L762:
	.dbline 1747
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1748
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1750
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X877
	xjmp L238
X877:
X274:
	.dbline 1751
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1752
; 		 	}
	xjmp L238
L756:
	.dbline 1754
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X878
	xjmp L766
X878:
X275:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L766
X276:
	.dbline 1754
	.dbline 1755
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L772
X277:
	.dbline 1755
	.dbline 1756
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
	ldi R18,21
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1757
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1758
; 				 }
L772:
	.dbline 1760
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1761
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1763
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X879
	xjmp L238
X879:
X278:
	.dbline 1764
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1765
; 		 	}
	xjmp L238
L766:
	.dbline 1766
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X880
	xjmp L776
X880:
X279:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L776
X280:
	.dbline 1766
	.dbline 1767
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L782
X281:
	.dbline 1767
	.dbline 1768
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(7,0x15);
	ldi R18,21
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1769
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1770
; 				 }
L782:
	.dbline 1772
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1773
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1775
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X881
	xjmp L238
X881:
X282:
	.dbline 1776
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1777
; 		 	}
	xjmp L238
L776:
	.dbline 1778
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X882
	xjmp L786
X882:
X283:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L786
X284:
	.dbline 1778
	.dbline 1779
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L792
X285:
	.dbline 1779
	.dbline 1780
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(8,0x15);
	ldi R18,21
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1781
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1782
; 				 }
L792:
	.dbline 1784
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1785
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1787
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X883
	xjmp L238
X883:
X286:
	.dbline 1788
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1789
; 		 	}
	xjmp L238
L786:
	.dbline 1790
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X884
	xjmp L796
X884:
X287:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L796
X288:
	.dbline 1790
	.dbline 1791
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L802
X289:
	.dbline 1791
	.dbline 1792
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(9,0x15);
	ldi R18,21
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1793
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1794
; 				 }
L802:
	.dbline 1796
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1797
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1799
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X885
	xjmp L238
X885:
X290:
	.dbline 1800
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1801
; 		 	}
	xjmp L238
L796:
	.dbline 1804
; //		 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X886
	xjmp L806
X886:
X291:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L806
X292:
	.dbline 1804
	.dbline 1805
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L812
X293:
	.dbline 1805
	.dbline 1806
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(6,0x16);
	ldi R18,22
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1807
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1808
; 				 }
L812:
	.dbline 1810
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1811
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1813
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X887
	xjmp L238
X887:
X294:
	.dbline 1814
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1815
; 		 	}
	xjmp L238
L806:
	.dbline 1816
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X888
	xjmp L816
X888:
X295:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L816
X296:
	.dbline 1816
	.dbline 1817
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L822
X297:
	.dbline 1817
	.dbline 1818
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(7,0x16);
	ldi R18,22
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1819
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1820
; 				 }
L822:
	.dbline 1822
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1823
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1825
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X889
	xjmp L238
X889:
X298:
	.dbline 1826
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1827
; 		 	}
	xjmp L238
L816:
	.dbline 1828
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X890
	xjmp L826
X890:
X299:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L826
X300:
	.dbline 1828
	.dbline 1829
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L832
X301:
	.dbline 1829
	.dbline 1830
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(8,0x16);
	ldi R18,22
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1831
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1832
; 				 }
L832:
	.dbline 1834
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1835
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1837
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X891
	xjmp L238
X891:
X302:
	.dbline 1838
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1839
; 		 	}
	xjmp L238
L826:
	.dbline 1840
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X892
	xjmp L836
X892:
X303:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L836
X304:
	.dbline 1840
	.dbline 1841
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L842
X305:
	.dbline 1841
	.dbline 1842
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(9,0x16);
	ldi R18,22
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1843
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1844
; 				 }
L842:
	.dbline 1846
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1847
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1849
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X893
	xjmp L238
X893:
X306:
	.dbline 1850
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1851
; 		 	}
	xjmp L238
L836:
	.dbline 1854
; //		 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X894
	xjmp L846
X894:
X307:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L846
X308:
	.dbline 1854
	.dbline 1855
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L852
X309:
	.dbline 1855
	.dbline 1856
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(6,0x17);
	ldi R18,23
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1857
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1858
; 				 }
L852:
	.dbline 1860
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1861
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1863
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X895
	xjmp L238
X895:
X310:
	.dbline 1864
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1865
; 		 	}
	xjmp L238
L846:
	.dbline 1866
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X896
	xjmp L856
X896:
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L856
X312:
	.dbline 1866
	.dbline 1867
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L862
X313:
	.dbline 1867
	.dbline 1868
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(7,0x17);
	ldi R18,23
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1869
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1870
; 				 }
L862:
	.dbline 1872
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1873
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1875
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X897
	xjmp L238
X897:
X314:
	.dbline 1876
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1877
; 		 	}
	xjmp L238
L856:
	.dbline 1878
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X898
	xjmp L866
X898:
X315:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L866
X316:
	.dbline 1878
	.dbline 1879
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L872
X317:
	.dbline 1879
	.dbline 1880
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(8,0x17);
	ldi R18,23
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1881
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1882
; 				 }
L872:
	.dbline 1884
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1885
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1887
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X899
	xjmp L238
X899:
X318:
	.dbline 1888
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1889
; 		 	}
	xjmp L238
L866:
	.dbline 1890
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X900
	xjmp L876
X900:
X319:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L876
X320:
	.dbline 1890
	.dbline 1891
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L882
X321:
	.dbline 1891
	.dbline 1892
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(9,0x17);
	ldi R18,23
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1893
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1894
; 				 }
L882:
	.dbline 1896
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1897
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1899
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X901
	xjmp L238
X901:
X322:
	.dbline 1900
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1901
; 		 	}
	xjmp L238
L876:
	.dbline 1903
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X902
	xjmp L886
X902:
X323:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L886
X324:
	.dbline 1903
	.dbline 1904
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L892
X325:
	.dbline 1904
	.dbline 1905
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(6,0x18);
	ldi R18,24
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1906
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1907
; 				 }
L892:
	.dbline 1909
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1910
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1912
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X903
	xjmp L238
X903:
X326:
	.dbline 1913
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1914
; 		 	}
	xjmp L238
L886:
	.dbline 1915
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X904
	xjmp L896
X904:
X327:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L896
X328:
	.dbline 1915
	.dbline 1916
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L902
X329:
	.dbline 1916
	.dbline 1917
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(7,0x18);
	ldi R18,24
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1918
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1919
; 				 }
L902:
	.dbline 1921
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1922
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1924
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X905
	xjmp L238
X905:
X330:
	.dbline 1925
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1926
; 		 	}
	xjmp L238
L896:
	.dbline 1927
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X906
	xjmp L906
X906:
X331:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L906
X332:
	.dbline 1927
	.dbline 1928
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L912
X333:
	.dbline 1928
	.dbline 1929
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(8,0x18);
	ldi R18,24
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1930
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1931
; 				 }
L912:
	.dbline 1933
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1934
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1936
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X907
	xjmp L238
X907:
X334:
	.dbline 1937
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1938
; 		 	}
	xjmp L238
L906:
	.dbline 1939
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X908
	xjmp L916
X908:
X335:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L916
X336:
	.dbline 1939
	.dbline 1940
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L922
X337:
	.dbline 1940
	.dbline 1941
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(9,0x18);
	ldi R18,24
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1942
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1943
; 				 }
L922:
	.dbline 1945
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1946
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1948
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X909
	xjmp L238
X909:
X338:
	.dbline 1949
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1950
; 		 	}
	xjmp L238
L916:
	.dbline 1952
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X910
	xjmp L926
X910:
X339:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L926
X340:
	.dbline 1952
	.dbline 1953
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L932
X341:
	.dbline 1953
	.dbline 1954
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(6,0x19);
	ldi R18,25
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1955
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1956
; 				 }
L932:
	.dbline 1958
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1959
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1961
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X911
	xjmp L238
X911:
X342:
	.dbline 1962
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1963
; 		 	}
	xjmp L238
L926:
	.dbline 1964
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X912
	xjmp L936
X912:
X343:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L936
X344:
	.dbline 1964
	.dbline 1965
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L942
X345:
	.dbline 1965
	.dbline 1966
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(7,0x19);
	ldi R18,25
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1967
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1968
; 				 }
L942:
	.dbline 1970
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1971
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1973
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X913
	xjmp L238
X913:
X346:
	.dbline 1974
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1975
; 		 	}
	xjmp L238
L936:
	.dbline 1976
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X914
	xjmp L946
X914:
X347:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L946
X348:
	.dbline 1976
	.dbline 1977
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L952
X349:
	.dbline 1977
	.dbline 1978
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(8,0x19);
	ldi R18,25
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1979
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1980
; 				 }
L952:
	.dbline 1982
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1983
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1985
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X915
	xjmp L238
X915:
X350:
	.dbline 1986
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1987
; 		 	}
	xjmp L238
L946:
	.dbline 1988
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X916
	xjmp L956
X916:
X351:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L956
X352:
	.dbline 1988
	.dbline 1989
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L962
X353:
	.dbline 1989
	.dbline 1990
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(9,0x19);
	ldi R18,25
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1991
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1992
; 				 }
L962:
	.dbline 1994
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1995
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1997
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X917
	xjmp L238
X917:
X354:
	.dbline 1998
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1999
; 		 	}
	xjmp L238
L956:
	.dbline 2001
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X918
	xjmp L966
X918:
X355:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L966
X356:
	.dbline 2001
	.dbline 2002
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L972
X357:
	.dbline 2002
	.dbline 2003
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(6,0x1A);
	ldi R18,26
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2004
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2005
; 				 }
L972:
	.dbline 2007
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2008
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2010
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X919
	xjmp L238
X919:
X358:
	.dbline 2011
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2012
; 		 	}
	xjmp L238
L966:
	.dbline 2013
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X920
	xjmp L976
X920:
X359:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L976
X360:
	.dbline 2013
	.dbline 2014
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L982
X361:
	.dbline 2014
	.dbline 2015
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(7,0x1A);
	ldi R18,26
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2016
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2017
; 				 }
L982:
	.dbline 2019
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2020
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2022
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X921
	xjmp L238
X921:
X362:
	.dbline 2023
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2024
; 		 	}
	xjmp L238
L976:
	.dbline 2026
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X922
	xjmp L986
X922:
X363:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L986
X364:
	.dbline 2026
	.dbline 2027
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L992
X365:
	.dbline 2027
	.dbline 2028
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(8,0x1A);
	ldi R18,26
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2029
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2030
; 				 }
L992:
	.dbline 2032
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2033
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2035
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X923
	xjmp L238
X923:
X366:
	.dbline 2036
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2037
; 		 	}
	xjmp L238
L986:
	.dbline 2038
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X924
	xjmp L996
X924:
X367:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L996
X368:
	.dbline 2038
	.dbline 2039
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1002
X369:
	.dbline 2039
	.dbline 2040
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(9,0x1A);
	ldi R18,26
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2041
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2042
; 				 }
L1002:
	.dbline 2044
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2045
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2047
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X925
	xjmp L238
X925:
X370:
	.dbline 2048
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2049
; 		 	}
	xjmp L238
L996:
	.dbline 2051
; //		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X926
	xjmp L1006
X926:
X371:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L1006
X372:
	.dbline 2051
	.dbline 2052
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1012
X373:
	.dbline 2052
	.dbline 2053
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(6,0x1B);
	ldi R18,27
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2054
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2055
; 				 }
L1012:
	.dbline 2057
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2058
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2060
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X927
	xjmp L238
X927:
X374:
	.dbline 2061
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2062
; 		 	}
	xjmp L238
L1006:
	.dbline 2063
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X928
	xjmp L1016
X928:
X375:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L1016
X376:
	.dbline 2063
	.dbline 2064
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1022
X377:
	.dbline 2064
	.dbline 2065
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(7,0x1B);
	ldi R18,27
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2066
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2067
; 				 }
L1022:
	.dbline 2069
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2070
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2072
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X929
	xjmp L238
X929:
X378:
	.dbline 2073
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2074
; 		 	}
	xjmp L238
L1016:
	.dbline 2076
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 8) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X930
	xjmp L1026
X930:
X379:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L1026
X380:
	.dbline 2076
	.dbline 2077
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1032
X381:
	.dbline 2077
	.dbline 2078
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(8,0x1B);
	ldi R18,27
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2079
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2080
; 				 }
L1032:
	.dbline 2082
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2083
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2085
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X931
	xjmp L238
X931:
X382:
	.dbline 2086
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2087
; 		 	}
	xjmp L238
L1026:
	.dbline 2088
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 9) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X932
	xjmp L1036
X932:
X383:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L1036
X384:
	.dbline 2088
	.dbline 2089
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1042
X385:
	.dbline 2089
	.dbline 2090
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(9,0x1B);
	ldi R18,27
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2091
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2092
; 				 }
L1042:
	.dbline 2094
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2095
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2097
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X933
	xjmp L238
X933:
X386:
	.dbline 2098
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2099
; 		 	}
	xjmp L238
L1036:
	.dbline 2101
; //		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X934
	xjmp L1046
X934:
X387:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1046
X388:
	.dbline 2101
	.dbline 2102
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1052
X389:
	.dbline 2102
	.dbline 2103
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 2104
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2105
; 			   }
L1052:
	.dbline 2107
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2108
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2109
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X935
	xjmp L238
X935:
X390:
	.dbline 2110
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2111
; 		 	}
	xjmp L238
L1046:
	.dbline 2112
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X936
	xjmp L1056
X936:
X391:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1056
X392:
	.dbline 2112
	.dbline 2113
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1062
X393:
	.dbline 2113
	.dbline 2114
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 2115
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2116
; 			   }
L1062:
	.dbline 2118
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2119
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2120
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X937
	xjmp L238
X937:
X394:
	.dbline 2121
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2122
; 		 	}
	xjmp L238
L1056:
	.dbline 2123
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X938
	xjmp L1066
X938:
X395:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1066
X396:
	.dbline 2123
	.dbline 2124
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1072
X397:
	.dbline 2124
	.dbline 2125
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 2126
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2127
; 			   }
L1072:
	.dbline 2129
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2130
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2131
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X939
	xjmp L238
X939:
X398:
	.dbline 2132
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2133
; 		 	}
	xjmp L238
L1066:
	.dbline 2134
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X940
	xjmp L1076
X940:
X399:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1076
X400:
	.dbline 2134
	.dbline 2135
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1082
X401:
	.dbline 2135
	.dbline 2136
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 2137
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2138
; 			   }
L1082:
	.dbline 2140
; 			   
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2141
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2142
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X941
	xjmp L238
X941:
X402:
	.dbline 2143
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2144
; 		 	}
	xjmp L238
L1076:
	.dbline 2145
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X942
	xjmp L1086
X942:
X403:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1086
X404:
	.dbline 2145
	.dbline 2146
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1092
X405:
	.dbline 2146
	.dbline 2147
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 2148
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2149
; 			   }
L1092:
	.dbline 2151
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2152
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2153
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X943
	xjmp L238
X943:
X406:
	.dbline 2154
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2155
; 		 	}
	xjmp L238
L1086:
	.dbline 2156
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X944
	xjmp L1096
X944:
X407:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L1096
X408:
	.dbline 2156
	.dbline 2157
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1102
X409:
	.dbline 2157
	.dbline 2158
; 			   MESSAGE_CREATOR_PARAMETER_2D();
	xcall _MESSAGE_CREATOR_PARAMETER_2D
	.dbline 2159
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2160
; 			   }
L1102:
	.dbline 2162
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2163
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2164
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X945
	xjmp L238
X945:
X410:
	.dbline 2165
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2166
; 		 	}
	xjmp L238
L1096:
	.dbline 2167
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X946
	xjmp L1106
X946:
X411:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L1106
X412:
	.dbline 2167
	.dbline 2168
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1112
X413:
	.dbline 2168
	.dbline 2169
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 2170
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2171
; 			   }
L1112:
	.dbline 2173
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2174
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2175
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X947
	xjmp L238
X947:
X414:
	.dbline 2176
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2177
; 		 	}
	xjmp L238
L1106:
	.dbline 2276
; 		 
; #ifdef SHUFFLE
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif			
; #ifndef RAW_DATA
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter333, Parameter333_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter330, Parameter330_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter331, Parameter331_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter332, Parameter332_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter334, Parameter334_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter335, Parameter335_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter336, Parameter336_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter337, Parameter337_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif
; #ifdef RAW_DATA
; /*	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_41();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_42();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_43();
; 			   create_message = NO;
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   create_message = YES;
; 		 	}
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter44, Parameter44_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; /*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter45, Parameter45_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter46, Parameter46_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter47, Parameter47_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}*/
; 
; #endif		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X948
	xjmp L1116
X948:
X415:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1116
X416:
	.dbline 2276
	.dbline 2277
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1122
X417:
	.dbline 2277
	.dbline 2278
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 2279
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2280
; 			   }
L1122:
	.dbline 2282
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2283
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2284
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X949
	xjmp L238
X949:
X418:
	.dbline 2285
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2286
; 		 	}
	xjmp L238
L1116:
	.dbline 2287
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X950
	xjmp L1126
X950:
X419:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1126
X420:
	.dbline 2287
	.dbline 2288
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1132
X421:
	.dbline 2288
	.dbline 2289
; 			  	 MESSAGE_CREATOR_PARAMETER_51();
	xcall _MESSAGE_CREATOR_PARAMETER_51
	.dbline 2290
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2291
; 				 }
L1132:
	.dbline 2293
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2294
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2296
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X951
	xjmp L238
X951:
X422:
	.dbline 2297
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2298
; 		 	  }
	xjmp L238
L1126:
	.dbline 2299
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X952
	xjmp L1136
X952:
X423:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1136
X424:
	.dbline 2299
	.dbline 2300
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1142
X425:
	.dbline 2300
	.dbline 2301
; 			  	 MESSAGE_CREATOR_PARAMETER_52();
	xcall _MESSAGE_CREATOR_PARAMETER_52
	.dbline 2302
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2303
; 				 }
L1142:
	.dbline 2305
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2306
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2308
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X953
	xjmp L238
X953:
X426:
	.dbline 2309
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2310
; 		 	  }
	xjmp L238
L1136:
	.dbline 2311
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X954
	xjmp L1146
X954:
X427:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1146
X428:
	.dbline 2311
	.dbline 2312
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1152
X429:
	.dbline 2312
	.dbline 2313
; 			  	 MESSAGE_CREATOR_PARAMETER_53();
	xcall _MESSAGE_CREATOR_PARAMETER_53
	.dbline 2314
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2315
; 				 }
L1152:
	.dbline 2317
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2318
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2320
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X955
	xjmp L238
X955:
X430:
	.dbline 2321
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2322
; 		 	 }
	xjmp L238
L1146:
	.dbline 2323
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X956
	xjmp L1156
X956:
X431:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1156
X432:
	.dbline 2323
	.dbline 2324
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1162
X433:
	.dbline 2324
	.dbline 2325
; 			  	 MESSAGE_CREATOR_PARAMETER_54();
	xcall _MESSAGE_CREATOR_PARAMETER_54
	.dbline 2326
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2327
; 				 }
L1162:
	.dbline 2329
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2330
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2332
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X957
	xjmp L238
X957:
X434:
	.dbline 2333
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2334
; 		 	}
	xjmp L238
L1156:
	.dbline 2335
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X958
	xjmp L1166
X958:
X435:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1166
X436:
	.dbline 2335
	.dbline 2336
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1172
X437:
	.dbline 2336
	.dbline 2337
; 			  	 MESSAGE_CREATOR_PARAMETER_55();
	xcall _MESSAGE_CREATOR_PARAMETER_55
	.dbline 2338
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2339
; 				 }
L1172:
	.dbline 2341
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2342
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2344
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X959
	xjmp L238
X959:
X438:
	.dbline 2345
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2346
; 		 	}
	xjmp L238
L1166:
	.dbline 2347
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X960
	xjmp L1176
X960:
X439:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1176
X440:
	.dbline 2347
	.dbline 2348
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1182
X441:
	.dbline 2348
	.dbline 2349
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 2350
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2351
; 				 }
L1182:
	.dbline 2353
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2354
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2356
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X961
	xjmp L238
X961:
X442:
	.dbline 2357
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2358
; 		 	}
	xjmp L238
L1176:
	.dbline 2359
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X962
	xjmp L1186
X962:
X443:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1186
X444:
	.dbline 2359
	.dbline 2360
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1192
X445:
	.dbline 2360
	.dbline 2361
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 2362
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2363
; 				 }
L1192:
	.dbline 2365
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2366
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2368
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X963
	xjmp L238
X963:
X446:
	.dbline 2369
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2370
; 		 	}
	xjmp L238
L1186:
	.dbline 2371
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X964
	xjmp L1196
X964:
X447:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L1196
X448:
	.dbline 2371
	.dbline 2372
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1202
X449:
	.dbline 2372
	.dbline 2373
; 			  	 MESSAGE_CREATOR_PARAMETER_58();
	xcall _MESSAGE_CREATOR_PARAMETER_58
	.dbline 2374
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2375
; 				 }
L1202:
	.dbline 2377
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2378
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2380
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X965
	xjmp L238
X965:
X450:
	.dbline 2381
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2382
; 		 	}
	xjmp L238
L1196:
	.dbline 2383
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X966
	xjmp L1206
X966:
X451:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L1206
X452:
	.dbline 2383
	.dbline 2384
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1212
X453:
	.dbline 2384
	.dbline 2385
; 			  	 MESSAGE_CREATOR_PARAMETER_59();
	xcall _MESSAGE_CREATOR_PARAMETER_59
	.dbline 2386
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2387
; 				 }
L1212:
	.dbline 2389
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2390
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2392
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X967
	xjmp L238
X967:
X454:
	.dbline 2393
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2394
; 		 	}
	xjmp L238
L1206:
	.dbline 2396
;   
; 		 else{
	.dbline 2398
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2399
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2401
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2402
; 		 	 }
	.dbline 2403
; 		 break;
	xjmp L238
L1217:
	.dbline 2405
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2406
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X968
	xjmp L1218
X968:
X455:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X969
	xjmp L1218
X969:
X456:
	.dbline 2406
	.dbline 2407
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2408
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2409
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2411
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x011
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2412
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2414
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2416
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L1235
X457:
	.dbline 2416
	.dbline 2417
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2418
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2419
; 			   	  }
	xjmp L238
L1235:
	.dbline 2420
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L1241
X458:
	.dbline 2420
	.dbline 2421
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2422
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2423
; 			   		}
	xjmp L238
L1241:
	.dbline 2424
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L1247
X459:
	.dbline 2424
	.dbline 2425
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2426
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2427
; 			   		}
	xjmp L238
L1247:
	.dbline 2428
; 			   else{
	.dbline 2429
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2430
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2431
; 			   		}
	.dbline 2432
; 			}
	xjmp L238
L1218:
	.dbline 2433
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X970
	xjmp L1257
X970:
X460:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X971
	xjmp L1257
X971:
X461:
	.dbline 2433
	.dbline 2434
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2435
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2436
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2438
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2439
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2441
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2443
; 		 	// value
; 		 	if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L1274
X462:
	.dbline 2443
	.dbline 2444
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2445
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2446
; 			   	  }
	xjmp L238
L1274:
	.dbline 2447
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L1280
X463:
	.dbline 2447
	.dbline 2448
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2449
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2450
; 			   		}
	xjmp L238
L1280:
	.dbline 2451
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L1286
X464:
	.dbline 2451
	.dbline 2452
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2453
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2454
; 			   		}
	xjmp L238
L1286:
	.dbline 2455
; 			   else{
	.dbline 2456
; 			   		MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2457
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2458
; 			   		}
	.dbline 2459
; 			}
	xjmp L238
L1257:
	.dbline 2460
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X972
	xjmp L1296
X972:
X465:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X973
	xjmp L1296
X973:
X466:
	.dbline 2460
	.dbline 2461
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2462
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2463
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2465
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2466
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2468
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2470
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L1313
X467:
	.dbline 2470
	.dbline 2471
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2472
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2473
; 			   }
	xjmp L238
L1313:
	.dbline 2474
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L1319
X468:
	.dbline 2474
	.dbline 2475
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2476
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 2477
; 			   }
	xjmp L238
L1319:
	.dbline 2478
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L1325
X469:
	.dbline 2478
	.dbline 2479
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2480
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 2481
; 			   }
	xjmp L238
L1325:
	.dbline 2482
; 			else{
	.dbline 2483
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2484
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2485
; 			   }
	.dbline 2490
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L238
L1296:
	.dbline 2491
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X974
	xjmp L1335
X974:
X470:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X975
	xjmp L1335
X975:
X471:
	.dbline 2491
	.dbline 2492
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2493
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2494
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2496
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2497
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2499
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2501
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L1352
X472:
	.dbline 2501
	.dbline 2502
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2503
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2504
; 			   }
	xjmp L238
L1352:
	.dbline 2505
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L1358
X473:
	.dbline 2505
	.dbline 2506
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2507
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2508
; 			   }
	xjmp L238
L1358:
	.dbline 2509
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L1364
X474:
	.dbline 2509
	.dbline 2510
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2511
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2512
; 			   }
	xjmp L238
L1364:
	.dbline 2513
; 			else{
	.dbline 2514
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2515
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2516
; 			   }
	.dbline 2517
; 			}
	xjmp L238
L1335:
	.dbline 2519
; 			
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X976
	xjmp L1374
X976:
X475:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X977
	xjmp L1374
X977:
X476:
	.dbline 2519
	.dbline 2520
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2521
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2522
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2524
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2525
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2527
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2529
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L1391
X477:
	.dbline 2529
	.dbline 2531
; 			   	  //if (sdi_alarm == YES){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2532
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2538
; 				  /*	 }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L238
L1391:
	.dbline 2539
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X978
	xjmp L1397
X978:
X478:
	.dbline 2539
	.dbline 2541
; 			   	 // if (sdi_alarm == NO){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2542
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 2545
; 				 /* 	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X979
	xjmp L1403
X979:
X479:
	.dbline 2545
	.dbline 2546
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L1405
X480:
	.dbline 2546
	.dbline 2547
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2548
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 2549
; 				  	 	}
	xjmp L238
L1405:
	.dbline 2550
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L1411
X481:
	lds R2,_lock60_5994
	tst R2
	brne L1411
X482:
	.dbline 2550
	.dbline 2551
; 					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2552
; 			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 2553
; 				  	 	  }
	xjmp L238
L1411:
	.dbline 2554
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X980
	xjmp L238
X980:
X483:
	lds R24,_lock60_5994
	cpi R24,1
	breq X981
	xjmp L238
X981:
X484:
	.dbline 2554
	.dbline 2555
; 					 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2556
; 			   	  	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,32
	std z+0,R24
	.dbline 2557
; 				  	 	  }
	.dbline 2558
; 			   	  	 }
	xjmp L238
L1403:
	.dbline 2559
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X982
	xjmp L1423
X982:
X485:
	.dbline 2559
	.dbline 2560
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L1425
X486:
	lds R2,_lock60_5994
	tst R2
	brne L1425
X487:
	.dbline 2560
	.dbline 2561
; 					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2562
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,64
	std z+0,R24
	.dbline 2563
; 				  	 	}
	xjmp L238
L1425:
	.dbline 2564
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X983
	xjmp L238
X983:
X488:
	lds R24,_lock60_5994
	cpi R24,1
	breq X984
	xjmp L238
X984:
X489:
	.dbline 2564
	.dbline 2565
; 					 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2566
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,128
	std z+0,R24
	.dbline 2567
; 				  	 	}
	.dbline 2568
; 			   	  	 }
	xjmp L238
L1423:
	.dbline 2569
; 				  else{
	.dbline 2570
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2571
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT8;  // HD
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,256
	ldi R25,1
	std z+0,R24
	.dbline 2572
; 				  	 }	
	.dbline 2574
; 				  //}
; 				  }
	xjmp L238
L1397:
	.dbline 2575
; 			   else{
	.dbline 2577
; 			     // if (sdi_alarm == YES){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2578
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2584
; 				  /*	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 2585
; 			   }
	xjmp L238
L1374:
	.dbline 2587
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X985
	xjmp L1445
X985:
X490:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X986
	xjmp L1445
X986:
X491:
	.dbline 2587
	.dbline 2588
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2589
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2590
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2592
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2593
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2595
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2597
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L1462
X492:
	.dbline 2597
	.dbline 2598
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2599
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2600
; 			   }
	xjmp L238
L1462:
	.dbline 2601
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L1468
X493:
	.dbline 2601
	.dbline 2602
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2603
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2604
; 			   }
	xjmp L238
L1468:
	.dbline 2605
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L1474
X494:
	.dbline 2605
	.dbline 2606
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2607
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2608
; 			   }
	xjmp L238
L1474:
	.dbline 2609
; 			else{
	.dbline 2610
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2611
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2612
; 			   }
	.dbline 2613
; 			}
	xjmp L238
L1445:
	.dbline 2615
; 		
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X987
	xjmp L1484
X987:
X495:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X988
	xjmp L1484
X988:
X496:
	.dbline 2615
	.dbline 2616
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2617
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2618
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2620
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2621
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2623
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2625
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L1501
X497:
	.dbline 2625
	.dbline 2626
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2627
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2628
; 			   }
	xjmp L238
L1501:
	.dbline 2629
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L1507
X498:
	.dbline 2629
	.dbline 2630
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2631
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2632
; 			   }
	xjmp L238
L1507:
	.dbline 2633
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L1513
X499:
	.dbline 2633
	.dbline 2634
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2635
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2636
; 			   }
	xjmp L238
L1513:
	.dbline 2637
; 			else{
	.dbline 2638
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2639
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2640
; 			   }
	.dbline 2641
; 			}
	xjmp L238
L1484:
	.dbline 2642
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X989
	xjmp L1523
X989:
X500:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X990
	xjmp L1523
X990:
X501:
	.dbline 2642
	.dbline 2643
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2644
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2645
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2647
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2648
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2650
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2652
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L1540
X502:
	.dbline 2652
	.dbline 2653
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2654
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2655
; 			   }
	xjmp L238
L1540:
	.dbline 2656
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L1546
X503:
	.dbline 2656
	.dbline 2657
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2658
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2659
; 			   }
	xjmp L238
L1546:
	.dbline 2660
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L1552
X504:
	.dbline 2660
	.dbline 2661
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2662
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2663
; 			   }
	xjmp L238
L1552:
	.dbline 2664
; 			else{
	.dbline 2665
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2666
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2667
; 			   }
	.dbline 2668
; 			}
	xjmp L238
L1523:
	.dbline 2669
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X991
	xjmp L1562
X991:
X505:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X992
	xjmp L1562
X992:
X506:
	.dbline 2669
	.dbline 2670
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2671
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2672
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2674
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2675
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2677
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2679
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L1579
X507:
	.dbline 2679
	.dbline 2680
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2681
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2682
; 			   }
	xjmp L238
L1579:
	.dbline 2683
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L1585
X508:
	.dbline 2683
	.dbline 2684
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2685
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2686
; 			   }
	xjmp L238
L1585:
	.dbline 2687
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L1591
X509:
	.dbline 2687
	.dbline 2688
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2689
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2690
; 			   }
	xjmp L238
L1591:
	.dbline 2691
; 			else{
	.dbline 2692
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2693
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2694
; 			   }
	.dbline 2695
; 			}
	xjmp L238
L1562:
	.dbline 2697
; 		
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X993
	xjmp L1601
X993:
X510:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X994
	xjmp L1601
X994:
X511:
	.dbline 2697
	.dbline 2698
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2699
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2700
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2702
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2703
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2705
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2707
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L1618
X512:
	.dbline 2707
	.dbline 2708
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2709
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2710
; 			   }
	xjmp L238
L1618:
	.dbline 2711
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L1624
X513:
	.dbline 2711
	.dbline 2712
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2713
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2714
; 			   }
	xjmp L238
L1624:
	.dbline 2715
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L1630
X514:
	.dbline 2715
	.dbline 2716
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2717
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2718
; 			   }
	xjmp L238
L1630:
	.dbline 2719
; 			else{
	.dbline 2720
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2721
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2722
; 			   }
	.dbline 2723
; 			}
	xjmp L238
L1601:
	.dbline 2724
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X995
	xjmp L1640
X995:
X515:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X996
	xjmp L1640
X996:
X516:
	.dbline 2724
	.dbline 2725
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2726
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2727
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2729
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2730
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2732
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2734
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1657
X517:
	.dbline 2734
	.dbline 2735
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2736
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2737
; 			   }
	xjmp L238
L1657:
	.dbline 2738
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1663
X518:
	.dbline 2738
	.dbline 2739
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2740
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2741
; 			   }
	xjmp L238
L1663:
	.dbline 2742
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1669
X519:
	.dbline 2742
	.dbline 2743
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2744
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2745
; 			   }
	xjmp L238
L1669:
	.dbline 2746
; 			else{
	.dbline 2747
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2748
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2749
; 			   }
	.dbline 2750
; 			}
	xjmp L238
L1640:
	.dbline 2752
; 			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X997
	xjmp L1679
X997:
X520:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X998
	xjmp L1679
X998:
X521:
	.dbline 2752
	.dbline 2753
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2754
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2755
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2757
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2758
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2760
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2762
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1696
X522:
	.dbline 2762
	.dbline 2763
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2764
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 2765
; 			   }
	xjmp L238
L1696:
	.dbline 2766
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1702
X523:
	.dbline 2766
	.dbline 2767
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2768
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2769
; 			   }
	xjmp L238
L1702:
	.dbline 2770
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1708
X524:
	.dbline 2770
	.dbline 2771
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2772
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2773
; 			   }
	xjmp L238
L1708:
	.dbline 2774
; 			else{
	.dbline 2775
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2776
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2777
; 			   }
	.dbline 2778
; 			}
	xjmp L238
L1679:
	.dbline 2779
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X999
	xjmp L1718
X999:
X525:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X1000
	xjmp L1718
X1000:
X526:
	.dbline 2779
	.dbline 2780
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2781
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2782
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2784
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2785
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2787
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2789
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1735
X527:
	.dbline 2789
	.dbline 2790
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2791
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY E
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2792
; 			   }
	xjmp L238
L1735:
	.dbline 2793
; 			else{ 
	.dbline 2794
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2795
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2796
; 			   }
	.dbline 2797
; 			}
	xjmp L238
L1718:
	.dbline 2799
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1001
	xjmp L1745
X1001:
X528:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X1002
	xjmp L1745
X1002:
X529:
	.dbline 2799
	.dbline 2800
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2801
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2802
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2804
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2805
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2807
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2809
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = line_number_MSB;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_line_number_MSB
	std z+0,R2
	.dbline 2810
; 			MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_line_number_LSB
	std z+0,R2
	.dbline 2811
; 			}
	xjmp L238
L1745:
	.dbline 2812
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0F)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1003
	xjmp L1766
X1003:
X530:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1766
X531:
	.dbline 2812
	.dbline 2813
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1772
X532:
	.dbline 2813
	.dbline 2814
; 			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
	.dbline 2815
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2816
; 				 }
L1772:
	.dbline 2818
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2819
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2821
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1004
	xjmp L238
X1004:
X533:
	.dbline 2822
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2823
; 		 	  }
	xjmp L238
L1766:
	.dbline 2896
; #ifdef RAW_DATA	 
; /*    	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
; 		 	raw_data_tx = YES;
; 			if (frame_count == 0){
; 			   temp = sizeof(Response41_Message);
;    			   Response41.length = temp;
;    			   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response41, Response41_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	if (frame_count == 0){
; 			   temp = sizeof(Response42_Message);
;    			   Response42.length = temp;
;    			   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
; 			   }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response42, Response42_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
; 		 	if (frame_count == 0){
; 			   temp = sizeof(Response43_Message);
;    			   Response43.length = temp;
;    			   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
; 			   }
; 			frame_count = MultiFrameMessageTransmission1(Response43, Response43_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			if (flags == 1)
; 			   raw_data_tx = NO;
; 			}
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
; 		 	temp = sizeof(Response44_Message);
;    			Response44.length = temp;
;    			Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response44, Response44_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			}
; /*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
; 		 	temp = sizeof(Response45_Message);
;    			Response45.length = temp;
;    			Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response45, Response45_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
; 		 	temp = sizeof(Response46_Message);
;    			Response46.length = temp;
;    			Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response46, Response46_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
; 		 	temp = sizeof(Response47_Message);
;    			Response47.length = temp;
;    			Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response47, Response47_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			
; 			if (flags == 1)
; 			   raw_data_tx = NO;
; 			}
; */
; #endif		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1776
X534:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1776
X535:
	.dbline 2896
	.dbline 2897
; 			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response51_Message
	ldi R19,>_Response51_Message
	ldi R24,<_Response51
	ldi R25,>_Response51
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2898
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2899
; 			}
	xjmp L238
L1776:
	.dbline 2900
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1782
X536:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1782
X537:
	.dbline 2900
	.dbline 2901
; 			frame_count = MultiFrameMessageTransmission(Response52, Response52_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response52_Message
	ldi R19,>_Response52_Message
	ldi R24,<_Response52
	ldi R25,>_Response52
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2902
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2903
; 			}
	xjmp L238
L1782:
	.dbline 2904
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1788
X538:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1788
X539:
	.dbline 2904
	.dbline 2905
; 			frame_count = MultiFrameMessageTransmission(Response53, Response53_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response53_Message
	ldi R19,>_Response53_Message
	ldi R24,<_Response53
	ldi R25,>_Response53
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2906
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2907
; 			}
	xjmp L238
L1788:
	.dbline 2908
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1794
X540:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1794
X541:
	.dbline 2908
	.dbline 2909
; 			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response54_Message
	ldi R19,>_Response54_Message
	ldi R24,<_Response54
	ldi R25,>_Response54
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2910
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2911
; 			}
	xjmp L238
L1794:
	.dbline 2912
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1800
X542:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1800
X543:
	.dbline 2912
	.dbline 2913
; 			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response55_Message
	ldi R19,>_Response55_Message
	ldi R24,<_Response55
	ldi R25,>_Response55
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2914
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2915
; 			}
	xjmp L238
L1800:
	.dbline 2916
;          else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1806
X544:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1806
X545:
	.dbline 2916
	.dbline 2917
; 			frame_count = MultiFrameMessageTransmission(Response56, Response56_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response56_Message
	ldi R19,>_Response56_Message
	ldi R24,<_Response56
	ldi R25,>_Response56
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2918
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2919
; 			}
	xjmp L238
L1806:
	.dbline 2920
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1812
X546:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1812
X547:
	.dbline 2920
	.dbline 2921
; 			frame_count = MultiFrameMessageTransmission(Response57, Response57_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response57_Message
	ldi R19,>_Response57_Message
	ldi R24,<_Response57
	ldi R25,>_Response57
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2922
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2923
; 			}
	xjmp L238
L1812:
	.dbline 2924
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1818
X548:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L1818
X549:
	.dbline 2924
	.dbline 2925
; 			frame_count = MultiFrameMessageTransmission(Response58, Response58_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response58_Message
	ldi R19,>_Response58_Message
	ldi R24,<_Response58
	ldi R25,>_Response58
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2926
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2927
; 			}
	xjmp L238
L1818:
	.dbline 2928
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x05) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1824
X550:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L1824
X551:
	.dbline 2928
	.dbline 2929
; 			frame_count = MultiFrameMessageTransmission(Response59, Response59_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response59_Message
	ldi R19,>_Response59_Message
	ldi R24,<_Response59
	ldi R25,>_Response59
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2930
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2931
; 			}
	xjmp L238
L1824:
	.dbline 2933
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x10)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1005
	xjmp L1830
X1005:
X552:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X1006
	xjmp L1830
X1006:
X553:
	.dbline 2933
	.dbline 2934
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2935
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2936
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2938
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2939
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2941
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2943
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2944
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2945
; 			}
	xjmp L238
L1830:
	.dbline 2946
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1007
	xjmp L1851
X1007:
X554:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1008
	xjmp L1851
X1008:
X555:
	.dbline 2946
	.dbline 2947
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2948
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2949
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2951
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2952
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2954
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2956
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2957
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2958
; 			}
	xjmp L238
L1851:
	.dbline 2960
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1009
	xjmp L1872
X1009:
X556:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1010
	xjmp L1872
X1010:
X557:
	.dbline 2960
	.dbline 2961
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2962
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2963
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2965
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2966
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2968
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2970
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2971
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2972
; 			}
	xjmp L238
L1872:
	.dbline 2973
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1011
	xjmp L1893
X1011:
X558:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1012
	xjmp L1893
X1012:
X559:
	.dbline 2973
	.dbline 2974
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2975
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2976
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2978
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2979
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2981
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2983
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2984
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2985
; 			}
	xjmp L238
L1893:
	.dbline 2987
; ///6		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1013
	xjmp L1914
X1013:
X560:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1014
	xjmp L1914
X1014:
X561:
	.dbline 2987
	.dbline 2988
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2989
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2990
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2992
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2993
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2995
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2997
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2998
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 2999
; 			}
	xjmp L238
L1914:
	.dbline 3000
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1015
	xjmp L1935
X1015:
X562:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1016
	xjmp L1935
X1016:
X563:
	.dbline 3000
	.dbline 3001
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3002
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3003
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3005
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3006
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3008
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3010
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3011
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3012
; 			}
	xjmp L238
L1935:
	.dbline 3013
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1017
	xjmp L1956
X1017:
X564:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1018
	xjmp L1956
X1018:
X565:
	.dbline 3013
	.dbline 3014
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3015
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3016
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3018
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3019
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3021
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3023
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3024
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3025
; 			}
	xjmp L238
L1956:
	.dbline 3026
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1019
	xjmp L1977
X1019:
X566:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1020
	xjmp L1977
X1020:
X567:
	.dbline 3026
	.dbline 3027
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3028
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3029
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3031
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3032
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3034
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3036
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3037
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3038
; 			}
	xjmp L238
L1977:
	.dbline 3039
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1021
	xjmp L1998
X1021:
X568:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1022
	xjmp L1998
X1022:
X569:
	.dbline 3039
	.dbline 3040
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3041
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3042
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3044
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3045
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3047
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3049
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3050
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3051
; 			}
	xjmp L238
L1998:
	.dbline 3052
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1023
	xjmp L2019
X1023:
X570:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1024
	xjmp L2019
X1024:
X571:
	.dbline 3052
	.dbline 3053
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3054
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3055
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3057
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3058
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3060
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3062
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3063
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3064
; 			}
	xjmp L238
L2019:
	.dbline 3065
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1025
	xjmp L2040
X1025:
X572:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1026
	xjmp L2040
X1026:
X573:
	.dbline 3065
	.dbline 3066
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3067
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3068
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3070
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3071
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3073
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3075
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3076
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3077
; 			}
	xjmp L238
L2040:
	.dbline 3078
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1027
	xjmp L2061
X1027:
X574:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1028
	xjmp L2061
X1028:
X575:
	.dbline 3078
	.dbline 3079
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3080
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3081
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3083
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3084
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3086
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3088
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3089
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 3090
; 			}
	xjmp L238
L2061:
	.dbline 3091
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1029
	xjmp L2082
X1029:
X576:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1030
	xjmp L2082
X1030:
X577:
	.dbline 3091
	.dbline 3092
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3093
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3094
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3096
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3097
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3099
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3101
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3102
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3103
; 			}
	xjmp L238
L2082:
	.dbline 3104
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1031
	xjmp L2103
X1031:
X578:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1032
	xjmp L2103
X1032:
X579:
	.dbline 3104
	.dbline 3105
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3106
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3107
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3109
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3110
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3112
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3114
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3115
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3116
; 			}
	xjmp L238
L2103:
	.dbline 3117
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1033
	xjmp L2124
X1033:
X580:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1034
	xjmp L2124
X1034:
X581:
	.dbline 3117
	.dbline 3118
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3119
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3120
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3122
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3123
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3125
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3127
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3128
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3129
; 			}
	xjmp L238
L2124:
	.dbline 3130
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1035
	xjmp L2145
X1035:
X582:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1036
	xjmp L2145
X1036:
X583:
	.dbline 3130
	.dbline 3131
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3132
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3133
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3135
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3136
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3138
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3140
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3141
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3142
; 			}
	xjmp L238
L2145:
	.dbline 3143
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1037
	xjmp L2166
X1037:
X584:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1038
	xjmp L2166
X1038:
X585:
	.dbline 3143
	.dbline 3144
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3145
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3146
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3148
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3149
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3151
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3153
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3154
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3155
; 			}
	xjmp L238
L2166:
	.dbline 3156
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1039
	xjmp L2187
X1039:
X586:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1040
	xjmp L2187
X1040:
X587:
	.dbline 3156
	.dbline 3157
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3158
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3159
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3161
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3162
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3164
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3166
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3167
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3168
; 			}
	xjmp L238
L2187:
	.dbline 3169
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1041
	xjmp L2208
X1041:
X588:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1042
	xjmp L2208
X1042:
X589:
	.dbline 3169
	.dbline 3170
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3171
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3172
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3174
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3175
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3177
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3179
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3180
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3181
; 			}
	xjmp L238
L2208:
	.dbline 3182
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1043
	xjmp L2229
X1043:
X590:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1044
	xjmp L2229
X1044:
X591:
	.dbline 3182
	.dbline 3183
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3184
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3185
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3187
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3188
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3190
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3192
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3193
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3194
; 			}
	xjmp L238
L2229:
	.dbline 3195
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1045
	xjmp L2250
X1045:
X592:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1046
	xjmp L2250
X1046:
X593:
	.dbline 3195
	.dbline 3196
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3197
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3198
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3200
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3201
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3203
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3205
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3206
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3207
; 			}
	xjmp L238
L2250:
	.dbline 3208
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1047
	xjmp L2271
X1047:
X594:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1048
	xjmp L2271
X1048:
X595:
	.dbline 3208
	.dbline 3209
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3210
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3211
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3213
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3214
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3216
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3218
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3219
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3220
; 			}
	xjmp L238
L2271:
	.dbline 3223
; 		
; 		///6		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1049
	xjmp L2292
X1049:
X596:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1050
	xjmp L2292
X1050:
X597:
	.dbline 3223
	.dbline 3224
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3225
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3226
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3228
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3229
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3231
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3233
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3234
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3235
; 			}
	xjmp L238
L2292:
	.dbline 3236
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1051
	xjmp L2313
X1051:
X598:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1052
	xjmp L2313
X1052:
X599:
	.dbline 3236
	.dbline 3237
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3238
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3239
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3241
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3242
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3244
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3246
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3247
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3248
; 			}
	xjmp L238
L2313:
	.dbline 3249
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1053
	xjmp L2334
X1053:
X600:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1054
	xjmp L2334
X1054:
X601:
	.dbline 3249
	.dbline 3250
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3251
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3252
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3254
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3255
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3257
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3259
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3260
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3261
; 			}
	xjmp L238
L2334:
	.dbline 3262
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1055
	xjmp L2355
X1055:
X602:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1056
	xjmp L2355
X1056:
X603:
	.dbline 3262
	.dbline 3263
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3264
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3265
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3267
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3268
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3270
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3272
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3273
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3274
; 			}
	xjmp L238
L2355:
	.dbline 3275
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1057
	xjmp L2376
X1057:
X604:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1058
	xjmp L2376
X1058:
X605:
	.dbline 3275
	.dbline 3276
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3277
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3278
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3280
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3281
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3283
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3285
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3286
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3287
; 			}
	xjmp L238
L2376:
	.dbline 3288
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1059
	xjmp L2397
X1059:
X606:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1060
	xjmp L2397
X1060:
X607:
	.dbline 3288
	.dbline 3289
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3290
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3291
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3293
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3294
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3296
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3298
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3299
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3300
; 			}
	xjmp L238
L2397:
	.dbline 3301
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1061
	xjmp L2418
X1061:
X608:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1062
	xjmp L2418
X1062:
X609:
	.dbline 3301
	.dbline 3302
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3303
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3304
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3306
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3307
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3309
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3311
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3312
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3313
; 			}
	xjmp L238
L2418:
	.dbline 3314
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1063
	xjmp L2439
X1063:
X610:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1064
	xjmp L2439
X1064:
X611:
	.dbline 3314
	.dbline 3315
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3316
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3317
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3319
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3320
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3322
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3324
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3325
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 3326
; 			}
	xjmp L238
L2439:
	.dbline 3327
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1065
	xjmp L2460
X1065:
X612:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1066
	xjmp L2460
X1066:
X613:
	.dbline 3327
	.dbline 3328
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3329
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3330
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3332
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3333
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3335
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3337
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3338
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3339
; 			}
	xjmp L238
L2460:
	.dbline 3340
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1067
	xjmp L2481
X1067:
X614:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1068
	xjmp L2481
X1068:
X615:
	.dbline 3340
	.dbline 3341
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3342
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3343
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3345
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3346
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3348
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3350
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3351
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3352
; 			}
	xjmp L238
L2481:
	.dbline 3353
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1069
	xjmp L2502
X1069:
X616:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1070
	xjmp L2502
X1070:
X617:
	.dbline 3353
	.dbline 3354
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3355
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3356
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3358
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3359
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3361
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3363
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3364
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3365
; 			}
	xjmp L238
L2502:
	.dbline 3366
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1071
	xjmp L2523
X1071:
X618:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1072
	xjmp L2523
X1072:
X619:
	.dbline 3366
	.dbline 3367
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3368
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3369
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3371
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3372
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3374
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3376
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3377
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3378
; 			}
	xjmp L238
L2523:
	.dbline 3379
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1073
	xjmp L2544
X1073:
X620:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1074
	xjmp L2544
X1074:
X621:
	.dbline 3379
	.dbline 3380
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3381
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3382
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3384
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3385
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3387
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3389
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3390
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3391
; 			}
	xjmp L238
L2544:
	.dbline 3392
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1075
	xjmp L2565
X1075:
X622:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1076
	xjmp L2565
X1076:
X623:
	.dbline 3392
	.dbline 3393
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3394
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3395
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3397
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3398
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3400
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3402
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3403
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3404
; 			}
	xjmp L238
L2565:
	.dbline 3405
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1077
	xjmp L2586
X1077:
X624:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1078
	xjmp L2586
X1078:
X625:
	.dbline 3405
	.dbline 3406
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3407
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3408
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3410
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3411
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3413
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3415
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3416
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3417
; 			}
	xjmp L238
L2586:
	.dbline 3418
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1079
	xjmp L2607
X1079:
X626:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1080
	xjmp L2607
X1080:
X627:
	.dbline 3418
	.dbline 3419
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3420
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3421
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3423
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3424
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3426
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3428
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3429
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3430
; 			}
	xjmp L238
L2607:
	.dbline 3431
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1081
	xjmp L2628
X1081:
X628:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1082
	xjmp L2628
X1082:
X629:
	.dbline 3431
	.dbline 3432
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3433
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3434
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3436
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3437
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3439
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3441
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3442
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3443
; 			}
	xjmp L238
L2628:
	.dbline 3444
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1083
	xjmp L2649
X1083:
X630:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1084
	xjmp L2649
X1084:
X631:
	.dbline 3444
	.dbline 3445
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3446
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3447
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3449
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3450
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3452
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3454
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3455
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3456
; 			}
	xjmp L238
L2649:
	.dbline 3458
; 		///8		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1085
	xjmp L2670
X1085:
X632:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1086
	xjmp L2670
X1086:
X633:
	.dbline 3458
	.dbline 3459
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3460
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3461
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3463
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3464
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3466
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3468
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3469
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3470
; 			}
	xjmp L238
L2670:
	.dbline 3471
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1087
	xjmp L2691
X1087:
X634:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1088
	xjmp L2691
X1088:
X635:
	.dbline 3471
	.dbline 3472
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3473
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3474
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3476
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3477
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3479
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3481
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3482
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3483
; 			}
	xjmp L238
L2691:
	.dbline 3484
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1089
	xjmp L2712
X1089:
X636:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1090
	xjmp L2712
X1090:
X637:
	.dbline 3484
	.dbline 3485
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3486
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3487
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3489
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3490
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3492
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3494
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3495
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3496
; 			}
	xjmp L238
L2712:
	.dbline 3497
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1091
	xjmp L2733
X1091:
X638:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1092
	xjmp L2733
X1092:
X639:
	.dbline 3497
	.dbline 3498
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3499
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3500
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3502
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3503
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3505
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3507
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3508
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3509
; 			}
	xjmp L238
L2733:
	.dbline 3510
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1093
	xjmp L2754
X1093:
X640:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1094
	xjmp L2754
X1094:
X641:
	.dbline 3510
	.dbline 3511
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3512
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3513
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3515
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3516
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3518
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3520
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3521
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3522
; 			}
	xjmp L238
L2754:
	.dbline 3523
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1095
	xjmp L2775
X1095:
X642:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1096
	xjmp L2775
X1096:
X643:
	.dbline 3523
	.dbline 3524
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3525
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3526
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3528
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3529
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3531
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3533
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3534
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3535
; 			}
	xjmp L238
L2775:
	.dbline 3536
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1097
	xjmp L2796
X1097:
X644:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1098
	xjmp L2796
X1098:
X645:
	.dbline 3536
	.dbline 3537
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3538
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3539
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3541
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3542
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3544
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3546
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3547
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3548
; 			}
	xjmp L238
L2796:
	.dbline 3549
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1099
	xjmp L2817
X1099:
X646:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1100
	xjmp L2817
X1100:
X647:
	.dbline 3549
	.dbline 3550
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3551
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3552
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3554
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3555
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3557
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3559
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3560
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 3561
; 			}
	xjmp L238
L2817:
	.dbline 3562
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1101
	xjmp L2838
X1101:
X648:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1102
	xjmp L2838
X1102:
X649:
	.dbline 3562
	.dbline 3563
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3564
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3565
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3567
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3568
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3570
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3572
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3573
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3574
; 			}
	xjmp L238
L2838:
	.dbline 3575
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1103
	xjmp L2859
X1103:
X650:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1104
	xjmp L2859
X1104:
X651:
	.dbline 3575
	.dbline 3576
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3577
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3578
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3580
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3581
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3583
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3585
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3586
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3587
; 			}
	xjmp L238
L2859:
	.dbline 3588
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1105
	xjmp L2880
X1105:
X652:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1106
	xjmp L2880
X1106:
X653:
	.dbline 3588
	.dbline 3589
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3590
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3591
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3593
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3594
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3596
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3598
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3599
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3600
; 			}
	xjmp L238
L2880:
	.dbline 3601
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1107
	xjmp L2901
X1107:
X654:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1108
	xjmp L2901
X1108:
X655:
	.dbline 3601
	.dbline 3602
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3603
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3604
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3606
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3607
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3609
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3611
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3612
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3613
; 			}
	xjmp L238
L2901:
	.dbline 3614
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1109
	xjmp L2922
X1109:
X656:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1110
	xjmp L2922
X1110:
X657:
	.dbline 3614
	.dbline 3615
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3616
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3617
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3619
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3620
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3622
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3624
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3625
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3626
; 			}
	xjmp L238
L2922:
	.dbline 3627
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1111
	xjmp L2943
X1111:
X658:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1112
	xjmp L2943
X1112:
X659:
	.dbline 3627
	.dbline 3628
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3629
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3630
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3632
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3633
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3635
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3637
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3638
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3639
; 			}
	xjmp L238
L2943:
	.dbline 3640
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1113
	xjmp L2964
X1113:
X660:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1114
	xjmp L2964
X1114:
X661:
	.dbline 3640
	.dbline 3641
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3642
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3643
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3645
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3646
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3648
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3650
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3651
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3652
; 			}
	xjmp L238
L2964:
	.dbline 3653
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1115
	xjmp L2985
X1115:
X662:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1116
	xjmp L2985
X1116:
X663:
	.dbline 3653
	.dbline 3654
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3655
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3656
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3658
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3659
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3661
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3663
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3664
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3665
; 			}
	xjmp L238
L2985:
	.dbline 3666
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1117
	xjmp L3006
X1117:
X664:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1118
	xjmp L3006
X1118:
X665:
	.dbline 3666
	.dbline 3667
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3668
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3669
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3671
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3672
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3674
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3676
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3677
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3678
; 			}
	xjmp L238
L3006:
	.dbline 3679
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X1119
	xjmp L3027
X1119:
X666:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1120
	xjmp L3027
X1120:
X667:
	.dbline 3679
	.dbline 3680
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3681
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3682
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3684
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3685
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3687
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3689
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3690
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3691
; 			}
	xjmp L238
L3027:
	.dbline 3693
; 		///9		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1121
	xjmp L3048
X1121:
X668:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1122
	xjmp L3048
X1122:
X669:
	.dbline 3693
	.dbline 3694
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3695
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3696
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3698
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3699
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3701
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3703
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3704
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3705
; 			}
	xjmp L238
L3048:
	.dbline 3706
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1123
	xjmp L3069
X1123:
X670:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1124
	xjmp L3069
X1124:
X671:
	.dbline 3706
	.dbline 3707
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3708
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3709
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3711
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3712
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3714
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3716
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3717
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3718
; 			}
	xjmp L238
L3069:
	.dbline 3719
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1125
	xjmp L3090
X1125:
X672:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1126
	xjmp L3090
X1126:
X673:
	.dbline 3719
	.dbline 3720
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3721
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3722
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3724
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3725
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3727
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3729
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3730
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3731
; 			}
	xjmp L238
L3090:
	.dbline 3732
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1127
	xjmp L3111
X1127:
X674:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1128
	xjmp L3111
X1128:
X675:
	.dbline 3732
	.dbline 3733
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3734
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3735
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3737
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3738
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3740
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3742
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3743
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3744
; 			}
	xjmp L238
L3111:
	.dbline 3745
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1129
	xjmp L3132
X1129:
X676:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1130
	xjmp L3132
X1130:
X677:
	.dbline 3745
	.dbline 3746
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3747
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3748
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3750
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3751
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3753
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3755
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3756
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3757
; 			}
	xjmp L238
L3132:
	.dbline 3758
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1131
	xjmp L3153
X1131:
X678:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1132
	xjmp L3153
X1132:
X679:
	.dbline 3758
	.dbline 3759
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3760
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3761
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3763
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3764
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3766
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3768
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3769
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3770
; 			}
	xjmp L238
L3153:
	.dbline 3771
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1133
	xjmp L3174
X1133:
X680:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1134
	xjmp L3174
X1134:
X681:
	.dbline 3771
	.dbline 3772
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3773
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3774
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3776
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3777
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3779
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3781
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3782
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 3783
; 			}
	xjmp L238
L3174:
	.dbline 3784
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1135
	xjmp L3195
X1135:
X682:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1136
	xjmp L3195
X1136:
X683:
	.dbline 3784
	.dbline 3785
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3786
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3787
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3789
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3790
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3792
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3794
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3795
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 3796
; 			}
	xjmp L238
L3195:
	.dbline 3797
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1137
	xjmp L3216
X1137:
X684:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1138
	xjmp L3216
X1138:
X685:
	.dbline 3797
	.dbline 3798
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3799
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3800
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3802
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3803
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3805
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3807
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3808
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3809
; 			}
	xjmp L238
L3216:
	.dbline 3810
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1139
	xjmp L3237
X1139:
X686:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1140
	xjmp L3237
X1140:
X687:
	.dbline 3810
	.dbline 3811
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3812
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3813
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3815
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3816
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3818
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3820
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3821
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3822
; 			}
	xjmp L238
L3237:
	.dbline 3823
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1141
	xjmp L3258
X1141:
X688:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1142
	xjmp L3258
X1142:
X689:
	.dbline 3823
	.dbline 3824
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3825
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3826
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3828
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3829
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3831
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3833
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3834
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3835
; 			}
	xjmp L238
L3258:
	.dbline 3836
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1143
	xjmp L3279
X1143:
X690:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1144
	xjmp L3279
X1144:
X691:
	.dbline 3836
	.dbline 3837
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3838
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3839
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3841
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3842
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3844
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3846
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3847
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3848
; 			}
	xjmp L238
L3279:
	.dbline 3849
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1145
	xjmp L3300
X1145:
X692:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1146
	xjmp L3300
X1146:
X693:
	.dbline 3849
	.dbline 3850
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3851
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3852
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3854
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3855
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3857
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3859
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3860
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3861
; 			}
	xjmp L238
L3300:
	.dbline 3862
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1147
	xjmp L3321
X1147:
X694:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1148
	xjmp L3321
X1148:
X695:
	.dbline 3862
	.dbline 3863
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3864
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3865
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3867
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3868
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3870
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3872
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3873
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3874
; 			}
	xjmp L238
L3321:
	.dbline 3875
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1149
	xjmp L3342
X1149:
X696:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1150
	xjmp L3342
X1150:
X697:
	.dbline 3875
	.dbline 3876
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3877
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3878
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3880
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3881
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3883
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3885
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3886
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3887
; 			}
	xjmp L238
L3342:
	.dbline 3888
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1151
	xjmp L3363
X1151:
X698:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1152
	xjmp L3363
X1152:
X699:
	.dbline 3888
	.dbline 3889
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3890
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3891
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3893
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3894
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3896
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3898
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3899
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3900
; 			}
	xjmp L238
L3363:
	.dbline 3901
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1153
	xjmp L3384
X1153:
X700:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1154
	xjmp L3384
X1154:
X701:
	.dbline 3901
	.dbline 3902
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3903
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3904
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3906
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3907
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3909
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3911
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3912
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3913
; 			}
	xjmp L238
L3384:
	.dbline 3914
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X1155
	xjmp L3405
X1155:
X702:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1156
	xjmp L3405
X1156:
X703:
	.dbline 3914
	.dbline 3915
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3916
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3917
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3919
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3920
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3922
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3924
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3925
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3926
; 			}
	xjmp L238
L3405:
	.dbline 3935
; 		
; 
; #ifndef RAW_DATA		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			}
; #endif			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1157
	xjmp L3426
X1157:
X704:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X1158
	xjmp L3426
X1158:
X705:
	.dbline 3935
	.dbline 3936
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3937
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3938
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3940
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3941
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3943
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3945
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3946
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3947
; 			}
	xjmp L238
L3426:
	.dbline 3949
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1159
	xjmp L3447
X1159:
X706:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X1160
	xjmp L3447
X1160:
X707:
	.dbline 3949
	.dbline 3950
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3951
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3952
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3954
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3955
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3957
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3959
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3960
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3961
; 			}
	xjmp L238
L3447:
	.dbline 3963
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1161
	xjmp L3468
X1161:
X708:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X1162
	xjmp L3468
X1162:
X709:
	.dbline 3963
	.dbline 3964
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3965
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3966
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3968
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3969
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3971
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3973
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3974
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3975
; 			}
	xjmp L238
L3468:
	.dbline 3976
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1163
	xjmp L3489
X1163:
X710:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X1164
	xjmp L3489
X1164:
X711:
	.dbline 3976
	.dbline 3977
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3978
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3979
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3981
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3982
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3984
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3986
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3987
; 			MOb_buffer[MOB_buffer_free].buffer[5] = metadata_removal;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_metadata_removal
	std z+0,R2
	.dbline 3988
; 			}
	xjmp L238
L3489:
	.dbline 4017
; 		 
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes1_alarm;  
; 			}
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes2_alarm;  
; 			}*/
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1165
	xjmp L3510
X1165:
X712:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X1166
	xjmp L3510
X1166:
X713:
	.dbline 4017
	.dbline 4018
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4019
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4020
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4022
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4023
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4025
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4027
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4028
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4030
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3510:
	.dbline 4031
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1167
	xjmp L3533
X1167:
X714:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X1168
	xjmp L3533
X1168:
X715:
	.dbline 4031
	.dbline 4032
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4033
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4034
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4036
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4037
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4039
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4041
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4042
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4044
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3533:
	.dbline 4045
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1169
	xjmp L3556
X1169:
X716:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X1170
	xjmp L3556
X1170:
X717:
	.dbline 4045
	.dbline 4046
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4047
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4048
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4050
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4051
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4053
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4055
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4056
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4058
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3556:
	.dbline 4060
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1171
	xjmp L3579
X1171:
X718:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L3579
X719:
	.dbline 4060
	.dbline 4061
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3585
X720:
	.dbline 4061
	.dbline 4062
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 4063
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4064
; 				 }
L3585:
	.dbline 4066
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4067
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4069
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1172
	xjmp L238
X1172:
X721:
	.dbline 4070
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4071
; 		 	  }
	xjmp L238
L3579:
	.dbline 4073
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1173
	xjmp L3589
X1173:
X722:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L3589
X723:
	.dbline 4073
	.dbline 4074
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3595
X724:
	.dbline 4074
	.dbline 4075
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 4076
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4077
; 				 }
L3595:
	.dbline 4079
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4080
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4082
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1174
	xjmp L238
X1174:
X725:
	.dbline 4083
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4084
; 		 	  }
	xjmp L238
L3589:
	.dbline 4086
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1175
	xjmp L3599
X1175:
X726:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L3599
X727:
	.dbline 4086
	.dbline 4087
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3605
X728:
	.dbline 4087
	.dbline 4088
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 4089
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4090
; 				 }
L3605:
	.dbline 4092
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4093
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4095
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1176
	xjmp L238
X1176:
X729:
	.dbline 4096
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4097
; 		 	  }
	xjmp L238
L3599:
	.dbline 4099
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1177
	xjmp L3609
X1177:
X730:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L3609
X731:
	.dbline 4099
	.dbline 4100
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3615
X732:
	.dbline 4100
	.dbline 4101
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 4102
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4103
; 				 }
L3615:
	.dbline 4105
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4106
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4108
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1178
	xjmp L238
X1178:
X733:
	.dbline 4109
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4110
; 		 	  }
	xjmp L238
L3609:
	.dbline 4117
; 
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }*/
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1179
	xjmp L3619
X1179:
X734:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L3619
X735:
	.dbline 4117
	.dbline 4118
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3625
X736:
	.dbline 4118
	.dbline 4119
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 4120
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4121
; 				 }
L3625:
	.dbline 4123
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4124
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4126
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1180
	xjmp L238
X1180:
X737:
	.dbline 4127
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4128
; 		 	  }
	xjmp L238
L3619:
	.dbline 4139
; #ifndef RAW_DATA
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
; 		      frame_count = MultiFrameMessageTransmission1(Response336, Response336_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
; 		      frame_count = MultiFrameMessageTransmission1(Response337, Response337_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }
; #endif			  
; 		 else{
	.dbline 4141
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4142
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4144
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4145
; 		 	 }
	.dbline 4146
; 		 break;
	xjmp L238
L3630:
	.dbline 4148
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4149
; /*		 if (MOb_buffer[MOB_index].flags == 0x02){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1181
	xjmp L3631
X1181:
X738:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1182
	xjmp L3631
X1182:
X739:
	.dbline 4149
	.dbline 4350
; 		 	if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x03)){
; 		 	    Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
; 		 		OID_check1 = 0x03;
; 				OID_check0 = 0x03;
; 				if (frame_tx == YES){
; 				   frame_tx = NO;
; 				   //length = 1;
; 				   frame_count = 0;  // reset count
; 				   // return code
; 				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
; 				   }
; 				}
; 			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x04)){
; 		 	    Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
; 		 		OID_check1 = 0x03;
; 				OID_check0 = 0x04;
; 				if (frame_tx == YES){
; 				   frame_tx = NO;
; 				   //length = 1;
; 				   frame_count = 0;  // reset count
; 				   // return code
; 				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
; 				   }
; 				}
; 			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x05)){
; 		 	    Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
; 		 		OID_check1 = 0x03;
; 				OID_check0 = 0x05;
; 				if (frame_tx == YES){
; 				   frame_tx = NO;
; 				   //length = 1;
; 				   frame_count = 0;  // reset count
; 				   // return code
; 				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
; 				   }
; 				}
; 			 }
; 			
; 		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x03)){
; 		 	if (frame_tx == YES){
; 			   frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
; 		 	   mob_temp = MOB_index;
; 			   if (frame_count == 0){
; 			   	  OID_check1 = 0;
; 			   	  OID_check0 = 0;
; 				  frame_tx = NO;
; 				  }
; 			   }
; 			else{
; 			   Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
; 			      temp = getMessageCrc1(Receive33_Message, Receive33.length, 0);
;   			   	  if (temp == Receive33.CRC){
; 			   	  	 Response33.CRC = Receive33.CRC;
; 					 Response33.length = Receive33.length;
; 					 
; 					 i = 0;
; 					 while (i < sizeof(Receive33_Message)){
; 					 	*(Response33_Message+i) = *(Receive33_Message+i);
; 						i++;
; 						} 
; 					 
; 					 aes1_output = *(Receive33_Message+5);
; 				  	 aes2_output = *(Receive33_Message+7);
; 				  	 aes3_output = *(Receive33_Message+9);
; 				  	 aes4_output = *(Receive33_Message+11);
; 				  	 aes5_output = *(Receive33_Message+13);
; 				  	 aes6_output = *(Receive33_Message+15);
; 				  	 aes7_output = *(Receive33_Message+17);
; 				  	 aes8_output = *(Receive33_Message+19);
; 				  
; 			   	  	 frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
; 		 	   	  	 mob_temp = MOB_index;
; 			   	  	 frame_tx = YES;
; 					 }
; 				  else{
; 				  	 OID_check1 = 0;
; 			   	  	 OID_check0 = 0;
; 				  	 frame_tx = NO;
; 				  	 //ERROR_LED_ON;
; 					 length = 1;
; 					 frame_count = 0;  // reset count
; 					 // return code
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
; 					 }
; 				  }
; 			   }
; 			}
; 		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x04)){
; 		 	if (frame_tx == YES){
; 			   frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
; 		 	   mob_temp = MOB_index;
; 			   if (frame_count == 0){
; 			   	  OID_check1 = 0;
; 			   	  OID_check0 = 0;
; 				  frame_tx = NO;
; 				  }
; 			   }
; 			else{
; 			   Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
; 			      
; 				  temp = getMessageCrc1(Receive34_Message, Receive34.length, 0);
;   			   	  if (temp == Receive34.CRC){
; 			   	  	 Response34.CRC = Receive34.CRC;
; 					 Response34.length = Receive34.length;
; 					 
; 					 i = 0;
; 					 while (i < sizeof(Receive34_Message)){
; 					 	*(Response34_Message+i) = *(Receive34_Message+i);
; 						i++;
; 						} 
; 											 
; 					 aes1_output_trimH = *(Receive34_Message+4);
; 				  	 aes1_output_trimL = *(Receive34_Message+5);
; 				  	 aes2_output_trimH = *(Receive34_Message+6);
; 				  	 aes2_output_trimL = *(Receive34_Message+7);
; 				  	 aes3_output_trimH = *(Receive34_Message+8);
; 				  	 aes3_output_trimL = *(Receive34_Message+9);
; 				  	 aes4_output_trimH = *(Receive34_Message+10);
; 				  	 aes4_output_trimL = *(Receive34_Message+11);
; 				  	 aes5_output_trimH = *(Receive34_Message+12);
; 				  	 aes5_output_trimL = *(Receive34_Message+13);
; 				  	 aes6_output_trimH = *(Receive34_Message+14);
; 				  	 aes6_output_trimL = *(Receive34_Message+15);
; 				  	 aes7_output_trimH = *(Receive34_Message+16);
; 				  	 aes7_output_trimL = *(Receive34_Message+17);
; 				  	 aes8_output_trimH = *(Receive34_Message+18);
; 				     aes8_output_trimL = *(Receive34_Message+19);
; 				  
; 			   	  	 frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
; 		 	   	  	 mob_temp = MOB_index;
; 			   	  	 frame_tx = YES;
; 					 }
; 				  else{
; 				  	 OID_check1 = 0;
; 			   	  	 OID_check0 = 0;
; 				  	 frame_tx = NO;
; 				  	 //ERROR_LED_ON;
; 					 length = 1;
; 					 frame_count = 0;  // reset count
; 					 // return code
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
; 					 }
; 				  }
; 			   }
; 			}
; 		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x05)){
; 		 	if (frame_tx == YES){
; 			   frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
; 		 	   mob_temp = MOB_index;
; 			   if (frame_count == 0){
; 			   	  OID_check1 = 0;
; 			   	  OID_check0 = 0;
; 				  frame_tx = NO;
; 				  }
; 			   }
; 			else{
; 			   Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
; 			      
; 				  temp = getMessageCrc1(Receive35_Message, Receive35.length, 0);
;   			   	  if (temp == Receive35.CRC){
; 			   	  	 Response35.CRC = Receive35.CRC;
; 					 Response35.length = Receive35.length;
; 					 
; 					 i = 0;
; 					 while (i < sizeof(Receive35_Message)){
; 					 	*(Response35_Message+i) = *(Receive35_Message+i);
; 						i++;
; 						} 
; 						
; 					 aes1_output_agc_enabled = *(Receive35_Message+5);
; 				  	 aes2_output_agc_enabled = *(Receive35_Message+7);
; 				  	 aes3_output_agc_enabled = *(Receive35_Message+9);
; 				  	 aes4_output_agc_enabled = *(Receive35_Message+11);
; 				  	 aes5_output_agc_enabled = *(Receive35_Message+13);
; 				  	 aes6_output_agc_enabled = *(Receive35_Message+15);
; 				  	 aes7_output_agc_enabled = *(Receive35_Message+17);
; 				  	 aes8_output_agc_enabled = *(Receive35_Message+19);
; 				  
; 			   	  	 frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
; 		 	   	  	 mob_temp = MOB_index;
; 			   	  	 frame_tx = YES;
; 					 }
; 				  else{
; 				  	 OID_check1 = 0;
; 			   	  	 OID_check0 = 0;
; 				  	 frame_tx = NO;
; 				  	 //ERROR_LED_ON;
; 					 length = 1;
; 					 frame_count = 0;  // reset count
; 					 // return code
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
; 					 }
; 				  }
; 			   }
; 			}
; 		 
; 		 else*/ if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4351
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4352
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4354
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4355
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4357
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4359
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4360
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4361
; 			}
	xjmp L238
L3631:
	.dbline 4377
; #ifndef RAW_DATA	 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x36)){ 
; 		      frame_count = MultiFrameMessageTransmission1(Response336, Response336_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x37)){ 
; 		      frame_count = MultiFrameMessageTransmission1(Response337, Response337_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }
; #endif			  
; 	 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1183
	xjmp L3656
X1183:
X740:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X1184
	xjmp L3656
X1184:
X741:
	.dbline 4377
	.dbline 4378
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4379
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4380
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4382
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4383
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4385
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4387
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4388
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4389
; 			metadata_removal = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _metadata_removal,R2
	.dbline 4390
; 			}
	xjmp L238
L3656:
	.dbline 4420
; 	/*	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
; 			aes1_alarm = MOb_buffer[MOB_index].buffer[5];
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
; 			aes2_alarm = MOb_buffer[MOB_index].buffer[5];
; 			}
; 		*/
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x33)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1185
	xjmp L3683
X1185:
X742:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X1186
	xjmp L3683
X1186:
X743:
	.dbline 4420
	.dbline 4421
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4422
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4423
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4425
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4426
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4428
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4430
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4431
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4433
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3683:
	.dbline 4434
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x34)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1187
	xjmp L3708
X1187:
X744:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X1188
	xjmp L3708
X1188:
X745:
	.dbline 4434
	.dbline 4435
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4436
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4437
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4439
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4440
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4442
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4444
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4445
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4447
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3708:
	.dbline 4448
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x35)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1189
	xjmp L3733
X1189:
X746:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X1190
	xjmp L3733
X1190:
X747:
	.dbline 4448
	.dbline 4449
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4450
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4451
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4453
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4454
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4456
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4458
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4459
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4461
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3733:
	.dbline 4463
; 		
; 		 else{
	.dbline 4465
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4466
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4468
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4469
; 		 	 }
	.dbline 4470
; 		 break;
	xjmp L238
L3759:
	.dbline 4473
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4474
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3760
X748:
	.dbline 4474
	.dbline 4475
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3764
X749:
	.dbline 4475
	.dbline 4476
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 4477
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4478
; 				 }
L3764:
	.dbline 4480
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4481
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4483
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1191
	xjmp L238
X1191:
X750:
	.dbline 4484
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4485
; 		 	  }
	xjmp L238
L3760:
	.dbline 4486
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3768
X751:
	.dbline 4486
	.dbline 4487
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3772
X752:
	.dbline 4487
	.dbline 4488
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 4489
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4490
; 				 }
L3772:
	.dbline 4492
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4493
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4495
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1192
	xjmp L238
X1192:
X753:
	.dbline 4496
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4497
; 		 	  }
	xjmp L238
L3768:
	.dbline 4499
; 		 
; 		 else{
	.dbline 4501
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4502
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4504
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4505
; 			  }
	.dbline 4506
; 		 break;
	xjmp L238
L3777:
	.dbline 4508
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4509
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 4510
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4512
; 		 
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3778
X754:
	.dbline 4512
	.dbline 4514
; 		 	// return code
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4516
; 		 	// which group is being reported
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4522
; 			// submenu count
; #ifndef RAW_DATA
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
; #endif
; #ifdef RAW_DATA
; 	   		MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 4525
; #endif
; 
; 			}
	xjmp L238
L3778:
	.dbline 4526
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3789
X755:
	.dbline 4526
	.dbline 4528
; 		 	// return code
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4530
; 		 	// which group is being reported
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4536
; 			// submenu count
; #ifndef RAW_DATA
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
; #endif
; #ifdef RAW_DATA
; 	   		MOb_buffer[MOB_buffer_free].buffer[2] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4538
; #endif
; 	  		}
	xjmp L238
L3789:
	.dbline 4540
; 		 
; 		 else {
	.dbline 4542
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4543
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4545
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4547
; 		 	 
; 			  }
	.dbline 4548
; 		 break;
	xjmp L238
L3801:
	.dbline 4550
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4551
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X1193
	xjmp L3802
X1193:
X756:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3802
X757:
	.dbline 4551
	.dbline 4552
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3808
X758:
	.dbline 4552
	.dbline 4553
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 4554
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4555
; 				 }
L3808:
	.dbline 4557
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4558
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4560
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1194
	xjmp L238
X1194:
X759:
	.dbline 4561
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4562
; 		 	  }
	xjmp L238
L3802:
	.dbline 4563
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X1195
	xjmp L3812
X1195:
X760:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3812
X761:
	.dbline 4563
	.dbline 4564
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3818
X762:
	.dbline 4564
	.dbline 4565
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 4566
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4567
; 				 }
L3818:
	.dbline 4569
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4570
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4572
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1196
	xjmp L238
X1196:
X763:
	.dbline 4573
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4574
; 		 	  }
	xjmp L238
L3812:
	.dbline 4575
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X1197
	xjmp L3822
X1197:
X764:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L3822
X765:
	.dbline 4575
	.dbline 4576
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3828
X766:
	.dbline 4576
	.dbline 4577
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 4578
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4579
; 				 }
L3828:
	.dbline 4581
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 4582
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4584
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1198
	xjmp L238
X1198:
X767:
	.dbline 4585
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4586
; 		 	  }
	xjmp L238
L3822:
	.dbline 4608
; 		 
; #ifndef RAW_DATA
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName2, MenuName2_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName3, MenuName3_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName4, MenuName4_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif
; /*#ifdef RAW_DATA
; 	    else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName5, MenuName5_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif		*/	
; 		 else{
	.dbline 4610
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4611
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4613
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4615
; 		 	 
; 			  }
	.dbline 4616
; 		 break;
	xjmp L238
L3833:
	.dbline 4618
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4619
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3834
X768:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3834
X769:
	.dbline 4619
	.dbline 4620
; 		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu0OID_Message
	ldi R19,>_Menu0OID_Message
	ldi R24,<_Menu0OID
	ldi R25,>_Menu0OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 4621
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4622
; 		 	}
	xjmp L238
L3834:
	.dbline 4623
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3840
X770:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3840
X771:
	.dbline 4623
	.dbline 4624
; 		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu1OID_Message
	ldi R19,>_Menu1OID_Message
	ldi R24,<_Menu1OID
	ldi R25,>_Menu1OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 4625
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4626
; 		 	}
	xjmp L238
L3840:
	.dbline 4627
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3846
X772:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L3846
X773:
	.dbline 4627
	.dbline 4628
; 		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 4629
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4630
; 		 	}
	xjmp L238
L3846:
	.dbline 4651
; #ifndef RAW_DATA
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu5OID, Menu5OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif
; /*#ifdef RAW_DATA
; 	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu6OID, Menu6OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif			*/
; 		 else {
	.dbline 4653
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4654
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4656
; 		 	  // return code
; 		 	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4658
; 		 	 
; 			  } 
	.dbline 4659
; 		 break;
	xjmp L238
L3853:
	.dbline 4661
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4662
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4663
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4665
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4666
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 4667
; 		 break;
	xjmp L238
L3855:
	.dbline 4669
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4671
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4672
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4674
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4675
; 		 break;
	xjmp L238
L3857:
	.dbline 4677
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4679
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4680
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4682
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4683
; 		 break;
	xjmp L238
L3859:
	.dbline 4685
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4687
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4688
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4690
; 		 // return code
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4691
; 		 break;
	xjmp L238
L237:
	.dbline 4694
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4696
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4697
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4699
; 		// return code
; 		MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4700
; 		}
L238:
	.dbline -2
L236:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset303C
	.dbsym l i 2 i
	.dbsym l temp 2 i
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_WEBSITE_RESPONSE _MESSAGE_CREATOR_WEBSITE_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_WEBSITE_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4735
; }
; /****************************************************************************
; void SAVE_INFORMATION_EEPROM(void)
; {
; 	
;  SAVE_DATA(10, 0xAA);
;  
;  WDR();
;  
;  SAVE_DATA(13, calibration);      // how the voiceover is mixed
;  
;  WDR();
;  
;  SAVE_DATA(14, tone_generation);  // dim level1
;  
;  WDR();
;  }
; /*************************************************************************
; void RESTORE_INFORMATION_EEPROM(void)
; {
;  if (EEPROMread(10) == 0xAA){
;  	
; 	WDR();
; 	calibration  = 	EEPROMread(13);
;  	tone_generation = EEPROMread(14);
;     WDR();
; 	}
; 
; }
; **************************************************************************/		
; /*const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; */
; void MESSAGE_CREATOR_WEBSITE_RESPONSE(void)
; {
	.dbline 4736
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4737
;  char *p = "www.ward-beck.com";
	ldi R24,<L3865
	ldi R25,>L3865
	movw R10,R24
	.dbline 4739
;  
;  string_length = strlen("www.ward-beck.com");
	ldi R16,<L3865
	ldi R17,>L3865
	xcall _strlen
	movw R20,R16
	.dbline 4741
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4742
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4743
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4744
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3870
L3869:
	.dbline 4746
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4747
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4748
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4749
; 	   }
L3870:
	.dbline 4746
	cp R22,R20
	cpc R23,R21
	brlt L3869
X1199:
	.dbline 4750
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4752
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4753
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3864:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_WEBSITE _MESSAGE_CREATOR_WEBSITE fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_WEBSITE::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 4762
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 4763
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4764
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4765
;  char *p = "Website";
	ldi R24,<L3877
	ldi R25,>L3877
	movw R10,R24
	.dbline 4767
;  
;  string_length = strlen("Website");
	ldi R16,<L3877
	ldi R17,>L3877
	xcall _strlen
	movw R20,R16
	.dbline 4769
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4770
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4771
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4772
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4773
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4774
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4775
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4776
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4777
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4778
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3888
L3887:
	.dbline 4779
;  while (i < string_length){
	.dbline 4780
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4781
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4782
; 	   }
L3888:
	.dbline 4779
	cp R22,R20
	cpc R23,R21
	brlt L3887
X1200:
	.dbline 4783
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4784
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4785
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4786
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4788
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4789
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3876:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SUPPLIER_RESPONSE _MESSAGE_CREATOR_SUPPLIER_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SUPPLIER_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4796
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 4797
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4798
;  char *p = "Ward-Beck Systems";
	ldi R24,<L3900
	ldi R25,>L3900
	movw R10,R24
	.dbline 4800
;  
;  string_length = strlen("Ward-Beck Systems");
	ldi R16,<L3900
	ldi R17,>L3900
	xcall _strlen
	movw R20,R16
	.dbline 4802
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4803
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4804
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4805
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3905
L3904:
	.dbline 4807
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4808
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4809
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4810
; 	   }
L3905:
	.dbline 4807
	cp R22,R20
	cpc R23,R21
	brlt L3904
X1201:
	.dbline 4811
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4813
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4814
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3899:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SUPPLIER _MESSAGE_CREATOR_SUPPLIER fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SUPPLIER::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 4824
;  
; }
; /*********************************************************************
; // Manufacturer Name
; const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
; 							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};
; */ 
; void MESSAGE_CREATOR_SUPPLIER(void)
; {
	.dbline 4825
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4826
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4827
;  char *p = "Supplier";
	ldi R24,<L3912
	ldi R25,>L3912
	movw R10,R24
	.dbline 4829
;  
;  string_length = strlen("Supplier");
	ldi R16,<L3912
	ldi R17,>L3912
	xcall _strlen
	movw R20,R16
	.dbline 4831
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4832
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4833
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4834
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4835
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4836
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4837
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4838
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4839
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4840
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3923
L3922:
	.dbline 4841
;  while (i < string_length){
	.dbline 4842
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4843
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4844
; 	   }
L3923:
	.dbline 4841
	cp R22,R20
	cpc R23,R21
	brlt L3922
X1202:
	.dbline 4845
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4846
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4847
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4848
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4850
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4851
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3911:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PRODUCT_RESPONSE _MESSAGE_CREATOR_PRODUCT_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PRODUCT_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4857
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 4858
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4859
;  char *p = "M6205CR";
	ldi R24,<L3935
	ldi R25,>L3935
	movw R10,R24
	.dbline 4861
;  
;  string_length = strlen("M6205CR");
	ldi R16,<L3935
	ldi R17,>L3935
	xcall _strlen
	movw R20,R16
	.dbline 4863
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4864
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4865
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 4866
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3940
L3939:
	.dbline 4868
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4869
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4870
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4871
; 	   }
L3940:
	.dbline 4868
	cp R22,R20
	cpc R23,R21
	brlt L3939
X1203:
	.dbline 4872
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4874
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4875
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3934:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PRODUCT _MESSAGE_CREATOR_PRODUCT fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PRODUCT::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 4884
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 4885
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4886
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4887
;  char *p = "Product";
	ldi R24,<L3947
	ldi R25,>L3947
	movw R10,R24
	.dbline 4889
;  
;  string_length = strlen("Product");
	ldi R16,<L3947
	ldi R17,>L3947
	xcall _strlen
	movw R20,R16
	.dbline 4891
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4892
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4893
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 4894
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4895
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4896
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4897
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4898
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4899
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4900
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3958
L3957:
	.dbline 4901
;  while (i < string_length){
	.dbline 4902
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4903
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4904
; 	   }
L3958:
	.dbline 4901
	cp R22,R20
	cpc R23,R21
	brlt L3957
X1204:
	.dbline 4905
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4906
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4907
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4908
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4910
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4911
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3946:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4917
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 4918
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4919
;  char *p = "1.00";
	ldi R24,<L3970
	ldi R25,>L3970
	movw R10,R24
	.dbline 4921
;  
;  string_length = strlen("1.00");
	ldi R16,<L3970
	ldi R17,>L3970
	xcall _strlen
	movw R20,R16
	.dbline 4923
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4924
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4925
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 4926
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3975
L3974:
	.dbline 4928
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4929
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L3977
X1205:
	.dbline 4930
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L3978
L3977:
	.dbline 4932
; 	   else
; 	      *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
L3978:
	.dbline 4933
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4934
; 	   }
L3975:
	.dbline 4928
	cp R22,R20
	cpc R23,R21
	brlt L3974
X1206:
	.dbline 4935
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4937
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4938
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3969:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_SOFTWARE_REVISION _MESSAGE_CREATOR_SOFTWARE_REVISION fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SOFTWARE_REVISION::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 4948
;  
; }
; /***************************************************************
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION(void)
; {
	.dbline 4949
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4950
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4951
;  char *p = "Software Rev";
	ldi R24,<L3985
	ldi R25,>L3985
	movw R10,R24
	.dbline 4953
;  
;  string_length = strlen("Software Rev");
	ldi R16,<L3985
	ldi R17,>L3985
	xcall _strlen
	movw R20,R16
	.dbline 4955
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4956
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4957
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 4958
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4959
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4960
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4961
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4962
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4963
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4964
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3996
L3995:
	.dbline 4965
;  while (i < string_length){
	.dbline 4966
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4967
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4968
; 	   }
L3996:
	.dbline 4965
	cp R22,R20
	cpc R23,R21
	brlt L3995
X1207:
	.dbline 4969
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4970
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4971
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4972
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4974
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4975
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L3984:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_NAME_RESPONSE _MESSAGE_CREATOR_NAME_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_NAME_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4987
; }
; /***********************************************************************
; const char ParamName_Message[] = {0x00, 0x01, 0x06, 50, 
; 	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
; 						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
; 						 chA, chu, chd, chi, cho, SPACE,
; 						 chP, chr, cho, chc, che, chs, chs, cho, chr, SPACE, 
; 						 chw, F_SLASH, SPACE, chV, chA, chN, chC, 
; 						 SPACE, chD, che, cht, che, chc, cht, chi, cho, chn, NULL};
; */
; void MESSAGE_CREATOR_NAME_RESPONSE(void)
; {
	.dbline 4988
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4989
;  char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
	ldi R24,<L4008
	ldi R25,>L4008
	movw R10,R24
	.dbline 4991
;  
;  string_length = strlen("MD-SDI Embedded Audio Processor w/ VANC Detection");
	ldi R16,<L4008
	ldi R17,>L4008
	xcall _strlen
	movw R20,R16
	.dbline 4993
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4994
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4995
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4996
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4013
L4012:
	.dbline 4998
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4999
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5000
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5001
; 	   }
L4013:
	.dbline 4998
	cp R22,R20
	cpc R23,R21
	brlt L4012
X1208:
	.dbline 5002
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5004
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5005
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4007:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_NAME _MESSAGE_CREATOR_NAME fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_NAME::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 5014
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 5015
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5016
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5017
;  char *p = "Name";
	ldi R24,<L4020
	ldi R25,>L4020
	movw R10,R24
	.dbline 5019
;  
;  string_length = strlen("Name");
	ldi R16,<L4020
	ldi R17,>L4020
	xcall _strlen
	movw R20,R16
	.dbline 5021
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5022
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 5023
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 5024
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5025
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5026
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5027
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 5028
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5029
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5030
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4031
L4030:
	.dbline 5031
;  while (i < string_length){
	.dbline 5032
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5033
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5034
; 	   }
L4031:
	.dbline 5031
	cp R22,R20
	cpc R23,R21
	brlt L4030
X1209:
	.dbline 5035
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5036
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5037
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5038
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5040
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5041
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4019:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_21 _MESSAGE_CREATOR_PARAMETER_21 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+38
;      p_entries -> y+20
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+58
;              i -> y+56
	.even
_MESSAGE_CREATOR_PARAMETER_21::
	xcall push_xgsetF0FC
	sbiw R28,60
	.dbline -1
	.dbline 5061
; }
; /*******************************************************************************
; // SDI FORMAT
; const char Parameter21A_Message[] = {0x00, 0x02, 0x01, 135, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 4, chS, chD, chI, NULL,
; 							ALARM_TABLE, 122, 9, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 7, chS, chD, DASH, NO5, NO2, NO5, NULL, 
; 							0x02, 0x00, 7, chS, chD, DASH, NO6, NO2, NO5, NULL, 
; 							0x03, 0x00, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO0, NULL,
; 							0x04, 0x00, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO6, NO0, NULL,
; 							0x05, 0x00, 15, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
; 							0x06, 0x00, 14, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
; 							0x07, 0x00, 11, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO6, NO0, NULL,
; 							0x08, 0x00, 7, chL, cho, chc, chk, che, chd, NULL,
; 							};
; */
; #define P21_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_21(void)
; {
	.dbline 5063
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	.dbline 5063
	std y+59,R1
	std y+58,R0
	.dbline 5063
	clr R20
	clr R21
	.dbline 5064
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5065
;  char *p = "SDI";
	ldi R24,<L4043
	ldi R25,>L4043
	movw R12,R24
	.dbline 5071
;  
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = strlen("SDI");
	ldi R16,<L4043
	ldi R17,>L4043
	xcall _strlen
	movw R22,R16
	.dbline 5073
;  
;  p_entries[0] = "Unlocked";
	ldi R24,<L4044
	ldi R25,>L4044
	std y+21,R25
	std y+20,R24
	.dbline 5074
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+39,R25
	std y+38,R24
	.dbline 5075
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+20
	ldd R17,y+21
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5077
;  
;  p_entries[1] = "SD 525";
	ldi R24,<L4046
	ldi R25,>L4046
	std y+23,R25
	std y+22,R24
	.dbline 5078
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+41,R25
	std y+40,R24
	.dbline 5079
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+22
	ldd R17,y+23
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5081
;  
;  p_entries[2] = "SD 625";
	ldi R24,<L4051
	ldi R25,>L4051
	std y+25,R25
	std y+24,R24
	.dbline 5082
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+43,R25
	std y+42,R24
	.dbline 5083
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+24
	ldd R17,y+25
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 5085
;  
;  p_entries[3] = "HD 1080i/50";
	ldi R24,<L4056
	ldi R25,>L4056
	std y+27,R25
	std y+26,R24
	.dbline 5086
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+45,R25
	std y+44,R24
	.dbline 5087
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+26
	ldd R17,y+27
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 5089
;  
;  p_entries[4] = "HD 1080i/60";
	ldi R24,<L4061
	ldi R25,>L4061
	std y+29,R25
	std y+28,R24
	.dbline 5090
;  value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	std y+47,R25
	std y+46,R24
	.dbline 5091
;  string_length_entries[4] = strlen(p_entries[4]);
	ldd R16,y+28
	ldd R17,y+29
	xcall _strlen
	movw R10,R16
	std y+11,R11
	std y+10,R10
	.dbline 5093
;  
;  p_entries[5] = "HD 1080i/59.94";
	ldi R24,<L4066
	ldi R25,>L4066
	std y+31,R25
	std y+30,R24
	.dbline 5094
;  value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	std y+49,R25
	std y+48,R24
	.dbline 5095
;  string_length_entries[5] = strlen(p_entries[5]);
	ldd R16,y+30
	ldd R17,y+31
	xcall _strlen
	movw R10,R16
	std y+13,R11
	std y+12,R10
	.dbline 5097
;  
;  p_entries[6] = "HD 720p/59.94";
	ldi R24,<L4071
	ldi R25,>L4071
	std y+33,R25
	std y+32,R24
	.dbline 5098
;  value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	std y+51,R25
	std y+50,R24
	.dbline 5099
;  string_length_entries[6] = strlen(p_entries[6]);
	ldd R16,y+32
	ldd R17,y+33
	xcall _strlen
	movw R10,R16
	std y+15,R11
	std y+14,R10
	.dbline 5101
;  
;  p_entries[7] = "HD 720p/60";
	ldi R24,<L4076
	ldi R25,>L4076
	std y+35,R25
	std y+34,R24
	.dbline 5102
;  value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	std y+53,R25
	std y+52,R24
	.dbline 5103
;  string_length_entries[7] = strlen(p_entries[7]);
	ldd R16,y+34
	ldd R17,y+35
	xcall _strlen
	movw R10,R16
	std y+17,R11
	std y+16,R10
	.dbline 5105
;  
;  p_entries[8] = "Locked";
	ldi R24,<L4081
	ldi R25,>L4081
	std y+37,R25
	std y+36,R24
	.dbline 5106
;  value[8] = 0x0800;
	ldi R24,2048
	ldi R25,8
	std y+55,R25
	std y+54,R24
	.dbline 5107
;  string_length_entries[8] = strlen(p_entries[8]);
	ldd R16,y+36
	ldd R17,y+37
	xcall _strlen
	movw R10,R16
	std y+19,R11
	std y+18,R10
	.dbline 5109
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5110
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5111
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 5112
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5113
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5114
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5115
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5116
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5117
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5118
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5119
;  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L4095
L4094:
	.dbline 5120
;  while (i < string_length_parameter){
	.dbline 5121
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+56
	ldd R31,y+57
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+56
	ldd R31,y+57
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5122
; 	   i++;
	ldd R24,y+56
	ldd R25,y+57
	adiw R24,1
	std y+57,R25
	std y+56,R24
	.dbline 5123
; 	   }
L4095:
	.dbline 5120
	ldd R0,y+56
	ldd R1,y+57
	cp R0,R22
	cpc R1,R23
	brlt L4094
X1210:
	.dbline 5124
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5125
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 5126
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5127
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 5128
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5129
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5130
;  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L4106
L4105:
	.dbline 5131
;  while (j < P21_ENTRIES){
	.dbline 5133
;  	  
; 	  WDR();
	wdr
	.dbline 5134
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+58
	ldd R19,y+59
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,38
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+0,R2
	.dbline 5135
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R16,2
	ldi R17,0
	ldd R18,y+58
	ldd R19,y+59
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,38
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+1,R2
	.dbline 5136
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+58
	ldd R19,y+59
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+2,R2
	.dbline 5137
;  	  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L4109
L4108:
	.dbline 5138
; 	  while (i < string_length_entries[j]){
	.dbline 5139
;  	   		WDR();
	wdr
	.dbline 5140
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	ldd R18,y+58
	ldd R19,y+59
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+56
	ldd R31,y+57
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+56
	ldd R31,y+57
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5141
; 	   		i++;
	ldd R24,y+56
	ldd R25,y+57
	adiw R24,1
	std y+57,R25
	std y+56,R24
	.dbline 5142
; 	   		}
L4109:
	.dbline 5138
	ldi R16,2
	ldi R17,0
	ldd R18,y+58
	ldd R19,y+59
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+56
	ldd R1,y+57
	cp R0,R2
	cpc R1,R3
	brge X1213
	xjmp L4108
X1213:
X1211:
	.dbline 5143
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5144
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5145
; 	  j++;
	ldd R24,y+58
	ldd R25,y+59
	adiw R24,1
	std y+59,R25
	std y+58,R24
	.dbline 5146
;  	  }
L4106:
	.dbline 5131
	ldd R24,y+58
	ldd R25,y+59
	cpi R24,9
	ldi R30,0
	cpc R25,R30
	brge X1214
	xjmp L4105
X1214:
X1212:
	.dbline 5148
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5149
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5151
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5152
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L4042:
	.dbline 0 ; func end
	adiw R28,60
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 38 A[18:9]I
	.dbsym l p_entries 20 A[18:9]pc
	.dbsym l string_length_entries 2 A[18:9]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 58 I
	.dbsym l i 56 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22 _MESSAGE_CREATOR_PARAMETER_22 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+18
;      p_entries -> y+10
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+28
;              i -> y+26
	.even
_MESSAGE_CREATOR_PARAMETER_22::
	xcall push_xgsetF0FC
	sbiw R28,30
	.dbline -1
	.dbline 5166
; }
; /*************************************************************************************
; const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; */							
; #define P22_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_22(void)
; {
	.dbline 5168
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 5168
	std y+29,R1
	std y+28,R0
	.dbline 5168
	clr R20
	clr R21
	.dbline 5169
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5170
;  char *p = "External AES Input 1";
	ldi R24,<L4118
	ldi R25,>L4118
	movw R12,R24
	.dbline 5176
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5178
;  
;  p_entries[0] = "Locked";
	ldi R24,<L4081
	ldi R25,>L4081
	std y+11,R25
	std y+10,R24
	.dbline 5179
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 5180
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5182
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L4120
	ldi R25,>L4120
	std y+13,R25
	std y+12,R24
	.dbline 5183
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 5184
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5186
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L4125
	ldi R25,>L4125
	std y+15,R25
	std y+14,R24
	.dbline 5187
;  value[2] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 5188
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 5190
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L4130
	ldi R25,>L4130
	std y+17,R25
	std y+16,R24
	.dbline 5191
;  value[3] = 0x0003;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 5192
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 5195
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5196
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5197
;  *(Current_Message + 2) = 0x02;
	sts _Current_Message+2,R24
	.dbline 5198
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5199
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 5200
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5201
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5202
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5203
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5204
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5205
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4144
L4143:
	.dbline 5206
;  while (i < string_length_parameter){
	.dbline 5207
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+26
	ldd R31,y+27
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5208
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5209
; 	   }
L4144:
	.dbline 5206
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L4143
X1215:
	.dbline 5210
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5211
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5212
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5213
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5214
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5215
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5216
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4155
L4154:
	.dbline 5217
;  while (j < P22_ENTRIES){
	.dbline 5219
;  	  
; 	  WDR();
	wdr
	.dbline 5220
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,18
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+0,R2
	.dbline 5221
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,18
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+1,R2
	.dbline 5222
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+2,R2
	.dbline 5223
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4158
L4157:
	.dbline 5224
; 	  while (i < string_length_entries[j]){
	.dbline 5225
;  	   		WDR();
	wdr
	.dbline 5226
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+26
	ldd R31,y+27
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5227
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5228
; 	   		}
L4158:
	.dbline 5224
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R2
	cpc R1,R3
	brge X1218
	xjmp L4157
X1218:
X1216:
	.dbline 5229
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5230
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5231
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 5232
;  	  }
L4155:
	.dbline 5217
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1219
	xjmp L4154
X1219:
X1217:
	.dbline 5234
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5235
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5237
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5238
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L4117:
	.dbline 0 ; func end
	adiw R28,30
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 18 A[8:4]I
	.dbsym l p_entries 10 A[8:4]pc
	.dbsym l string_length_entries 2 A[8:4]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 28 I
	.dbsym l i 26 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_23 _MESSAGE_CREATOR_PARAMETER_23 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+18
;      p_entries -> y+10
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+28
;              i -> y+26
	.even
_MESSAGE_CREATOR_PARAMETER_23::
	xcall push_xgsetF0FC
	sbiw R28,30
	.dbline -1
	.dbline 5252
; }
; /*******************************************************************************
; const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; */
; #define P23_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_23(void)
; {
	.dbline 5254
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 5254
	std y+29,R1
	std y+28,R0
	.dbline 5254
	clr R20
	clr R21
	.dbline 5255
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5256
;  char *p = "External AES Input 2";
	ldi R24,<L4167
	ldi R25,>L4167
	movw R12,R24
	.dbline 5262
;  
;  int string_length_entries[P23_ENTRIES];
;  int value[P23_ENTRIES];
;  char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5264
;  
;  p_entries[0] = "Locked";
	ldi R24,<L4081
	ldi R25,>L4081
	std y+11,R25
	std y+10,R24
	.dbline 5265
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 5266
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5268
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L4120
	ldi R25,>L4120
	std y+13,R25
	std y+12,R24
	.dbline 5269
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 5270
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5272
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L4125
	ldi R25,>L4125
	std y+15,R25
	std y+14,R24
	.dbline 5273
;  value[2] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 5274
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 5276
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L4130
	ldi R25,>L4130
	std y+17,R25
	std y+16,R24
	.dbline 5277
;  value[3] = 0x0003;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 5278
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 5281
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5282
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5283
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 5284
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5285
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5286
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5287
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5288
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5289
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5290
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5291
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4190
L4189:
	.dbline 5292
;  while (i < string_length_parameter){
	.dbline 5293
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+26
	ldd R31,y+27
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5294
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5295
; 	   }
L4190:
	.dbline 5292
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L4189
X1220:
	.dbline 5296
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5297
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5298
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5299
;  *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5300
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5301
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5302
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4201
L4200:
	.dbline 5303
;  while (j < P23_ENTRIES){
	.dbline 5305
;  	  
; 	  WDR();
	wdr
	.dbline 5306
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,18
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+0,R2
	.dbline 5307
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,18
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+1,R2
	.dbline 5308
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+2,R2
	.dbline 5309
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4204
L4203:
	.dbline 5310
; 	  while (i < string_length_entries[j]){
	.dbline 5311
;  	   		WDR();
	wdr
	.dbline 5312
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+26
	ldd R31,y+27
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5313
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5314
; 	   		}
L4204:
	.dbline 5310
	ldi R16,2
	ldi R17,0
	ldd R18,y+28
	ldd R19,y+29
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R2
	cpc R1,R3
	brge X1223
	xjmp L4203
X1223:
X1221:
	.dbline 5315
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5316
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5317
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 5318
;  	  }
L4201:
	.dbline 5303
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1224
	xjmp L4200
X1224:
X1222:
	.dbline 5320
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5321
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5323
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5324
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L4166:
	.dbline 0 ; func end
	adiw R28,30
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 18 A[8:4]I
	.dbsym l p_entries 10 A[8:4]pc
	.dbsym l string_length_entries 2 A[8:4]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 28 I
	.dbsym l i 26 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2D _MESSAGE_CREATOR_PARAMETER_2D fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+10
;      p_entries -> y+6
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+16
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_2D::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 5337
; }
; /*****************************************************************************
; // VANC DETECTED
; char Parameter2D_Message[] = {0x00, 0x02, 0x0D, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chV, chA, chN, chC, NULL, 
; 							ALARM_TABLE, 29, 2, 
; 							0x00, 0x02, 13, chN, cho, cht, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							0x01, 0x00, 9, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							};
; */
; #define P2D_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2D(void)
; {
	.dbline 5339
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5339
	std y+17,R1
	std y+16,R0
	.dbline 5339
	clr R20
	clr R21
	.dbline 5340
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5341
;  char *p = "VANC";
	ldi R24,<L4213
	ldi R25,>L4213
	movw R12,R24
	.dbline 5347
;  
;  int string_length_entries[P2D_ENTRIES];
;  int value[P2D_ENTRIES];
;  char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5349
;  
;  p_entries[0] = "Not Detected";
	ldi R24,<L4214
	ldi R25,>L4214
	std y+7,R25
	std y+6,R24
	.dbline 5350
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 5351
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5353
;  
;  p_entries[1] = "Detected";
	ldi R24,<L4216
	ldi R25,>L4216
	std y+9,R25
	std y+8,R24
	.dbline 5354
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+13,R25
	std y+12,R24
	.dbline 5355
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5357
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5358
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5359
;  *(Current_Message + 2) = 0x0D;
	ldi R24,13
	sts _Current_Message+2,R24
	.dbline 5360
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5361
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5362
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5363
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5364
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5365
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5366
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5367
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4230
L4229:
	.dbline 5368
;  while (i < string_length_parameter){
	.dbline 5369
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5370
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5371
; 	   }
L4230:
	.dbline 5368
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L4229
X1225:
	.dbline 5372
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5373
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 5374
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5375
;  *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5376
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5377
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5378
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4241
L4240:
	.dbline 5379
;  while (j < P23_ENTRIES){
	.dbline 5381
;  	  
; 	  WDR();
	wdr
	.dbline 5382
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+0,R2
	.dbline 5383
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+1,R2
	.dbline 5384
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+2,R2
	.dbline 5385
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4244
L4243:
	.dbline 5386
; 	  while (i < string_length_entries[j]){
	.dbline 5387
;  	   		WDR();
	wdr
	.dbline 5388
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+14
	ldd R31,y+15
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5389
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5390
; 	   		}
L4244:
	.dbline 5386
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R2
	cpc R1,R3
	brge X1228
	xjmp L4243
X1228:
X1226:
	.dbline 5391
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5392
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5393
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 5394
;  	  }
L4241:
	.dbline 5379
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1229
	xjmp L4240
X1229:
X1227:
	.dbline 5396
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5397
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5399
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5400
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L4212:
	.dbline 0 ; func end
	adiw R28,18
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 10 A[4:2]I
	.dbsym l p_entries 6 A[4:2]pc
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 16 I
	.dbsym l i 14 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2E _MESSAGE_CREATOR_PARAMETER_2E fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_2E::
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 5409
; }
; /******************************************************************************
; const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x07, 0xff, 0,1};
; */
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
	.dbline 5411
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5411
	.dbline 5411
	.dbline 5412
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 5413
;  char *p = "VANC Line Number";
	ldi R24,<L4253
	ldi R25,>L4253
	movw R14,R24
	.dbline 5420
;  
;  int string_length_entries[P2E_ENTRIES];
;  int value[P2E_ENTRIES];
;  char *p_entries[P2E_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5422
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 5423
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 5424
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5426
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5427
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5428
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 5429
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 5430
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5431
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5432
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5433
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5434
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5435
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5436
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4264
L4263:
	.dbline 5437
;  while (i < string_length_parameter){
	.dbline 5438
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5439
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5440
; 	   }
L4264:
	.dbline 5437
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4263
X1230:
	.dbline 5441
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5442
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5443
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 5444
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5445
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 5446
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5447
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 5448
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5449
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 5451
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 5453
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5454
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4252:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2F _MESSAGE_CREATOR_PARAMETER_2F fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_2F::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 5465
; }
; /******************************************************************************
; // EMBEDDED INPUT
; const char Parameter2F_Message[] = {0x00, 0x02, 0x0F, 24, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 15, 
; 							chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL, NULL_CONSTRAINT, 0};
; 
; */
; #define P2F_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2F(void)
; {
	.dbline 5466
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5467
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5468
;  char *p = "Embedded Audio";
	ldi R24,<L4289
	ldi R25,>L4289
	movw R10,R24
	.dbline 5470
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5472
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5473
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5474
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 5475
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5476
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5477
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5478
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 5479
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5480
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5481
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4300
L4299:
	.dbline 5482
;  while (i < string_length){
	.dbline 5483
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5484
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5485
; 	   }
L4300:
	.dbline 5482
	cp R22,R20
	cpc R23,R21
	brlt L4299
X1231:
	.dbline 5486
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5487
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5488
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5489
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5491
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5492
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4288:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2F_RESPONSE _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_2F_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 5500
; }
; /*****************************************************************************
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; */
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
; {
	.dbline 5501
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5502
;  char *p = "EEPP  ----  ----  ----";
	ldi R24,<L4312
	ldi R25,>L4312
	movw R10,R24
	.dbline 5504
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5506
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5507
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5508
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 5509
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4317
L4316:
	.dbline 5511
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 5512
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5513
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5514
; 	   }
L4317:
	.dbline 5511
	cp R22,R20
	cpc R23,R21
	brlt L4316
X1232:
	.dbline 5515
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5517
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5518
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4311:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_210 _MESSAGE_CREATOR_PARAMETER_210 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+98
; string_length_entries -> y+50
;         offset -> R12,R13
;      p_entries -> y+2
;  running_total -> R20,R21
;              j -> y+148
;              i -> y+146
	.even
_MESSAGE_CREATOR_PARAMETER_210::
	xcall push_xgsetF0FC
	sbiw R28,63
	sbiw R28,63
	sbiw R28,24  ; offset = 150
	.dbline -1
	.dbline 5554
;  
; }
; /******************************************************************************
; // Dolby Configuration
; const char Parameter210_Message[] = {0x00, 0x02, 0x10, 234, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chC, cho, chn, chf, chi, chg, chu, chr, cha, cht, chi, cho, chn, NULL, 
; 							CHOICE_CONSTRAINT, 208, 24, 
; 							0x00, 0x00, 6, NO5, DOT, NO1, PLUS, NO2, NULL, 
; 							0x00, 0x01, 8, NO5, DOT, NO1, PLUS, NO1, PLUS, NO1, NULL,
; 							0x00, 0x02, 4, NO4, PLUS, NO4, NULL, 
; 							0x00, 0x03, 6, NO4, PLUS, NO2, PLUS, NO2, NULL,
; 							0x00, 0x04, 8, NO4, PLUS, NO2, PLUS, NO1, PLUS, NO1, NULL, 
; 							0x00, 0x05, 6, NO4, PLUS, NO4, chx, NO1, NULL,
; 							0x00, 0x06, 4, NO4, chx, NO2, NULL, 
; 							0x00, 0x07, 8, NO3, chx, NO2, PLUS, NO2, chx, NO1, NULL,
; 							0x00, 0x08, 8, NO2, chx, NO2, PLUS, NO4, chx, NO1, NULL, 
; 							0x00, 0x09, 6, NO2, PLUS, NO5, chx, NO1, NULL,
; 							0x00, 10, 4, NO8, chx, NO1, NULL, 
; 							0x00, 11, 4, NO5, DOT, NO1, NULL, 
; 							0x00, 12, 4, NO4, PLUS, NO2, NULL,
; 							0x00, 13, 6, NO4, PLUS, NO2, chx, NO1, NULL, 
; 							0x00, 14, 4, NO3, chx, NO2, NULL,
; 							0x00, 15, 8, NO2, chx, NO2, PLUS, NO2, chx, NO1, NULL, 
; 							0x00, 16, 6, NO2, PLUS, NO4, chx, NO1, NULL,
; 							0x00, 17, 4, NO5, chx, NO1, NULL, 
; 							0x00, 18, 2, NO4, NULL,
; 							0x00, 19, 4, NO2, PLUS, NO2, NULL, 
; 							0x00, 20, 6, NO2, PLUS, NO2, chx, NO1, NULL,
; 							0x00, 21, 4, NO4, chx, NO1, NULL, 
; 							0x00, 22, 4, NO7, DOT, NO1, NULL,
; 							0x00, 23, 11, NO7, DOT, NO1, SPACE, chS, chc, chr, che, che, chn, NULL, 
; 							};
; */
; #define P210_ENTRIES 24
; void MESSAGE_CREATOR_PARAMETER_210(void)
; {
	.dbline 5556
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	.dbline 5556
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	std z+1,R1
	std z+0,R0
	.dbline 5556
	clr R20
	clr R21
	.dbline 5557
;  char version_number = 0;
	clr R14
	.dbline 5558
;  char *p = "Configuration";
	ldi R24,<L4324
	ldi R25,>L4324
	movw R12,R24
	.dbline 5564
;  
;  int string_length_entries[P210_ENTRIES];
;  int value[P210_ENTRIES];
;  char *p_entries[P210_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5566
;  
;  p_entries[0] = "5.1+2";
	ldi R24,<L4325
	ldi R25,>L4325
	std y+3,R25
	std y+2,R24
	.dbline 5567
;  value[0] = 0;
	clr R2
	clr R3
	movw R30,R28
	subi R30,158  ; addi 98
	sbci R31,255
	std z+1,R3
	std z+0,R2
	.dbline 5568
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+2
	ldd R17,y+3
	xcall _strlen
	std y+51,R17
	std y+50,R16
	.dbline 5570
;  
;  p_entries[1] = "5.1+1+1";
	ldi R24,<L4327
	ldi R25,>L4327
	std y+5,R25
	std y+4,R24
	.dbline 5571
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5572
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+4
	ldd R17,y+5
	xcall _strlen
	movw R10,R16
	std y+53,R11
	std y+52,R10
	.dbline 5574
;  
;  p_entries[2] = "4+4";
	ldi R24,<L4332
	ldi R25,>L4332
	std y+7,R25
	std y+6,R24
	.dbline 5575
;  value[2] = 2;
	ldi R24,2
	ldi R25,0
	movw R30,R28
	subi R30,154  ; addi 102
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5576
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	movw R10,R16
	std y+55,R11
	std y+54,R10
	.dbline 5578
;  
;  p_entries[3] = "4+2+2";
	ldi R24,<L4337
	ldi R25,>L4337
	std y+9,R25
	std y+8,R24
	.dbline 5579
;  value[3] = 3;
	ldi R24,3
	ldi R25,0
	movw R30,R28
	subi R30,152  ; addi 104
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5580
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+57,R11
	std y+56,R10
	.dbline 5582
;  
;  p_entries[4] = "4+2+1+1";
	ldi R24,<L4342
	ldi R25,>L4342
	std y+11,R25
	std y+10,R24
	.dbline 5583
;  value[4] = 4;
	ldi R24,4
	ldi R25,0
	movw R30,R28
	subi R30,150  ; addi 106
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5584
;  string_length_entries[4] = strlen(p_entries[4]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	movw R10,R16
	std y+59,R11
	std y+58,R10
	.dbline 5586
;  
;  p_entries[5] = "4+4x1";
	ldi R24,<L4347
	ldi R25,>L4347
	std y+13,R25
	std y+12,R24
	.dbline 5587
;  value[5] = 5;
	ldi R24,5
	ldi R25,0
	movw R30,R28
	subi R30,148  ; addi 108
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5588
;  string_length_entries[5] = strlen(p_entries[5]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+61,R11
	std y+60,R10
	.dbline 5590
;  
;  p_entries[6] = "4x2";
	ldi R24,<L4352
	ldi R25,>L4352
	std y+15,R25
	std y+14,R24
	.dbline 5591
;  value[6] = 6;
	ldi R24,6
	ldi R25,0
	movw R30,R28
	subi R30,146  ; addi 110
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5592
;  string_length_entries[6] = strlen(p_entries[6]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+63,R11
	std y+62,R10
	.dbline 5594
;  
;  p_entries[7] = "3x2+2x1";
	ldi R24,<L4357
	ldi R25,>L4357
	std y+17,R25
	std y+16,R24
	.dbline 5595
;  value[7] = 7;
	ldi R24,7
	ldi R25,0
	movw R30,R28
	subi R30,144  ; addi 112
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5596
;  string_length_entries[7] = strlen(p_entries[7]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5598
;  
;  p_entries[8] = "2x2+4x2";
	ldi R24,<L4362
	ldi R25,>L4362
	std y+19,R25
	std y+18,R24
	.dbline 5599
;  value[8] = 8;
	ldi R24,8
	ldi R25,0
	movw R30,R28
	subi R30,142  ; addi 114
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5600
;  string_length_entries[8] = strlen(p_entries[8]);
	ldd R16,y+18
	ldd R17,y+19
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,190  ; addi 66
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5602
;  
;  p_entries[9] = "2+5x1";
	ldi R24,<L4367
	ldi R25,>L4367
	std y+21,R25
	std y+20,R24
	.dbline 5603
;  value[9] = 9;
	ldi R24,9
	ldi R25,0
	movw R30,R28
	subi R30,140  ; addi 116
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5604
;  string_length_entries[9] = strlen(p_entries[9]);
	ldd R16,y+20
	ldd R17,y+21
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,188  ; addi 68
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5606
;  
;  p_entries[10] = "8x1";
	ldi R24,<L4372
	ldi R25,>L4372
	std y+23,R25
	std y+22,R24
	.dbline 5607
;  value[10] = 2;
	ldi R24,2
	ldi R25,0
	movw R30,R28
	subi R30,138  ; addi 118
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5608
;  string_length_entries[10] = strlen(p_entries[10]);
	ldd R16,y+22
	ldd R17,y+23
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,186  ; addi 70
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5610
;  
;  p_entries[11] = "5.1";
	ldi R24,<L4377
	ldi R25,>L4377
	std y+25,R25
	std y+24,R24
	.dbline 5611
;  value[11] = 11;
	ldi R24,11
	ldi R25,0
	movw R30,R28
	subi R30,136  ; addi 120
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5612
;  string_length_entries[11] = strlen(p_entries[11]);
	ldd R16,y+24
	ldd R17,y+25
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,184  ; addi 72
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5614
;  
;  p_entries[12] = "4+2";
	ldi R24,<L4382
	ldi R25,>L4382
	std y+27,R25
	std y+26,R24
	.dbline 5615
;  value[12] = 12;
	ldi R24,12
	ldi R25,0
	movw R30,R28
	subi R30,134  ; addi 122
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5616
;  string_length_entries[12] = strlen(p_entries[12]);
	ldd R16,y+26
	ldd R17,y+27
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,182  ; addi 74
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5618
;  
;  p_entries[13] = "4+2x1";
	ldi R24,<L4387
	ldi R25,>L4387
	std y+29,R25
	std y+28,R24
	.dbline 5619
;  value[13] = 13;
	ldi R24,13
	ldi R25,0
	movw R30,R28
	subi R30,132  ; addi 124
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5620
;  string_length_entries[13] = strlen(p_entries[13]);
	ldd R16,y+28
	ldd R17,y+29
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5622
;  
;  p_entries[14] = "3x2";
	ldi R24,<L4392
	ldi R25,>L4392
	std y+31,R25
	std y+30,R24
	.dbline 5623
;  value[14] = 14;
	ldi R24,14
	ldi R25,0
	movw R30,R28
	subi R30,130  ; addi 126
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5624
;  string_length_entries[14] = strlen(p_entries[14]);
	ldd R16,y+30
	ldd R17,y+31
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,178  ; addi 78
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5626
;  
;  p_entries[15] = "2x2+2x1";
	ldi R24,<L4397
	ldi R25,>L4397
	std y+33,R25
	std y+32,R24
	.dbline 5627
;  value[15] = 15;
	ldi R24,15
	ldi R25,0
	movw R30,R28
	subi R30,128  ; addi 128
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5628
;  string_length_entries[15] = strlen(p_entries[15]);
	ldd R16,y+32
	ldd R17,y+33
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,176  ; addi 80
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5630
;  
;  p_entries[16] = "2+4x1";
	ldi R24,<L4402
	ldi R25,>L4402
	std y+35,R25
	std y+34,R24
	.dbline 5631
;  value[16] = 16;
	ldi R24,16
	ldi R25,0
	movw R30,R28
	subi R30,126  ; addi 130
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5632
;  string_length_entries[16] = strlen(p_entries[16]);
	ldd R16,y+34
	ldd R17,y+35
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5634
;  
;  p_entries[17] = "5x1";
	ldi R24,<L4407
	ldi R25,>L4407
	std y+37,R25
	std y+36,R24
	.dbline 5635
;  value[17] = 17;
	ldi R24,17
	ldi R25,0
	movw R30,R28
	subi R30,124  ; addi 132
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5636
;  string_length_entries[17] = strlen(p_entries[17]);
	ldd R16,y+36
	ldd R17,y+37
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,172  ; addi 84
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5638
;  
;  p_entries[18] = "4";
	ldi R24,<L4412
	ldi R25,>L4412
	std y+39,R25
	std y+38,R24
	.dbline 5639
;  value[18] = 18;
	ldi R24,18
	ldi R25,0
	movw R30,R28
	subi R30,122  ; addi 134
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5640
;  string_length_entries[18] = strlen(p_entries[18]);
	ldd R16,y+38
	ldd R17,y+39
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,170  ; addi 86
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5642
;  
;  p_entries[19] = "2+2";
	ldi R24,<L4417
	ldi R25,>L4417
	std y+41,R25
	std y+40,R24
	.dbline 5643
;  value[19] = 19;
	ldi R24,19
	ldi R25,0
	movw R30,R28
	subi R30,120  ; addi 136
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5644
;  string_length_entries[19] = strlen(p_entries[19]);
	ldd R16,y+40
	ldd R17,y+41
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,168  ; addi 88
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5646
;  
;  p_entries[20] = "2+2x1";
	ldi R24,<L4422
	ldi R25,>L4422
	std y+43,R25
	std y+42,R24
	.dbline 5647
;  value[20] = 20;
	ldi R24,20
	ldi R25,0
	movw R30,R28
	subi R30,118  ; addi 138
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5648
;  string_length_entries[20] = strlen(p_entries[20]);
	ldd R16,y+42
	ldd R17,y+43
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,166  ; addi 90
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5650
;  
;  p_entries[21] = "4x1";
	ldi R24,<L4427
	ldi R25,>L4427
	std y+45,R25
	std y+44,R24
	.dbline 5651
;  value[21] = 21;
	ldi R24,21
	ldi R25,0
	movw R30,R28
	subi R30,116  ; addi 140
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5652
;  string_length_entries[21] = strlen(p_entries[21]);
	ldd R16,y+44
	ldd R17,y+45
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,164  ; addi 92
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5654
;  
;  p_entries[22] = "7.1";
	ldi R24,<L4432
	ldi R25,>L4432
	std y+47,R25
	std y+46,R24
	.dbline 5655
;  value[22] = 22;
	ldi R24,22
	ldi R25,0
	movw R30,R28
	subi R30,114  ; addi 142
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5656
;  string_length_entries[22] = strlen(p_entries[22]);
	ldd R16,y+46
	ldd R17,y+47
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,162  ; addi 94
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5658
;  
;  p_entries[23] = "7.1 Screen";
	ldi R24,<L4437
	ldi R25,>L4437
	std y+49,R25
	std y+48,R24
	.dbline 5659
;  value[23] = 23;
	ldi R24,23
	ldi R25,0
	movw R30,R28
	subi R30,112  ; addi 144
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5660
;  string_length_entries[23] = strlen(p_entries[23]);
	ldd R16,y+48
	ldd R17,y+49
	xcall _strlen
	movw R10,R16
	movw R30,R28
	subi R30,160  ; addi 96
	sbci R31,255
	std z+1,R11
	std z+0,R10
	.dbline 5662
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5663
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5664
;  *(Current_Message + 2) = 0x10;
	ldi R24,16
	sts _Current_Message+2,R24
	.dbline 5665
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5666
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5667
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5668
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5669
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5670
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 5671
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5672
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L4451
L4450:
	.dbline 5673
;  while (i < string_length_parameter){
	.dbline 5674
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R26,R28
	subi R26,110  ; addi 146
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R26,R28
	subi R26,110  ; addi 146
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5675
; 	   i++;
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5676
; 	   }
L4451:
	.dbline 5673
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	cp R0,R22
	cpc R1,R23
	brlt L4450
X1233:
	.dbline 5677
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5678
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5679
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5680
;  *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,24
	std z+0,R24
	.dbline 5681
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5682
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5683
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L4462
L4461:
	.dbline 5684
;  while (j < P210_ENTRIES){
	.dbline 5686
;  	  
; 	  WDR();
	wdr
	.dbline 5687
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R16,2
	ldi R17,0
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R18,z+0
	ldd R19,z+1
	xcall empy16s
	movw R30,R16
	movw R24,R28
	subi R24,158  ; offset = 98
	sbci R25,255
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+0,R2
	.dbline 5688
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R16,2
	ldi R17,0
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R18,z+0
	ldd R19,z+1
	xcall empy16s
	movw R30,R16
	movw R24,R28
	subi R24,158  ; offset = 98
	sbci R25,255
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+1,R2
	.dbline 5689
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R16,2
	ldi R17,0
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R18,z+0
	ldd R19,z+1
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,50
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+2,R2
	.dbline 5690
;  	  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L4465
L4464:
	.dbline 5691
; 	  while (i < string_length_entries[j]){
	.dbline 5692
;  	   		WDR();
	wdr
	.dbline 5693
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R18,z+0
	ldd R19,z+1
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	movw R26,R28
	subi R26,110  ; addi 146
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	movw R26,R28
	subi R26,110  ; addi 146
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5694
; 	   		i++;
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5695
; 	   		}
L4465:
	.dbline 5691
	ldi R16,2
	ldi R17,0
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R18,z+0
	ldd R19,z+1
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,50
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	cp R0,R2
	cpc R1,R3
	brge X1236
	xjmp L4464
X1236:
X1234:
	.dbline 5696
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5697
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5698
; 	  j++;
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5699
;  	  }
L4462:
	.dbline 5684
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,24
	ldi R30,0
	cpc R25,R30
	brge X1237
	xjmp L4461
X1237:
X1235:
	.dbline 5701
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5702
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5704
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5705
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L4323:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,63
	adiw R28,24  ; offset = 150
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 98 A[48:24]I
	.dbsym l string_length_entries 50 A[48:24]I
	.dbsym r offset 12 I
	.dbsym l p_entries 2 A[48:24]pc
	.dbsym r running_total 20 I
	.dbsym l j 148 I
	.dbsym l i 146 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_214 _MESSAGE_CREATOR_PARAMETER_214 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+10
;      p_entries -> y+6
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+16
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_214::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 5718
; }
; /**********************************************************************************
; // Dolby Configuration
; const char Parameter214_Message[] = {0x00, 0x02, 0x14, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, chF, chr, cha, chm, che, SPACE, chR, cha, cht, che, NULL, 
; 							CHOICE_CONSTRAINT, 16, 2, 
; 							0x00, 0x00, 6, NO2, NO9, DOT, NO9, NO7, NULL, 
; 							0x00, 0x01, 3, NO3, NO0, NULL, 
; 							};
; */
; #define P214_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_214(void)
; {
	.dbline 5720
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5720
	std y+17,R1
	std y+16,R0
	.dbline 5720
	clr R20
	clr R21
	.dbline 5721
;  char version_number = 0;
	clr R14
	.dbline 5722
;  char *p = "Frame Rate";
	ldi R24,<L4474
	ldi R25,>L4474
	movw R12,R24
	.dbline 5728
;  
;  int string_length_entries[P214_ENTRIES];
;  int value[P214_ENTRIES];
;  char *p_entries[P214_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5730
;  
;  p_entries[0] = "29.97";
	ldi R24,<L4475
	ldi R25,>L4475
	std y+7,R25
	std y+6,R24
	.dbline 5731
;  value[0] = 0;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5732
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5734
;  
;  p_entries[1] = "30";
	ldi R24,<L4477
	ldi R25,>L4477
	std y+9,R25
	std y+8,R24
	.dbline 5735
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+13,R25
	std y+12,R24
	.dbline 5736
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5738
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5739
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5740
;  *(Current_Message + 2) = 0x14;
	ldi R24,20
	sts _Current_Message+2,R24
	.dbline 5741
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5742
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5743
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5744
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5745
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5746
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 5747
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5748
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4491
L4490:
	.dbline 5749
;  while (i < string_length_parameter){
	.dbline 5750
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5751
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5752
; 	   }
L4491:
	.dbline 5749
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L4490
X1238:
	.dbline 5753
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5754
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5755
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5756
;  *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5757
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5758
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5759
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4502
L4501:
	.dbline 5760
;  while (j < P214_ENTRIES){
	.dbline 5762
;  	  
; 	  WDR();
	wdr
	.dbline 5763
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+0,R2
	.dbline 5764
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	andi R25,0
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+1,R2
	.dbline 5765
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	mov R2,R24
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R30,R20
	add R30,R4
	adc R31,R5
	std z+2,R2
	.dbline 5766
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4505
L4504:
	.dbline 5767
; 	  while (i < string_length_entries[j]){
	.dbline 5768
;  	   		WDR();
	wdr
	.dbline 5769
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,6
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+14
	ldd R31,y+15
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5770
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5771
; 	   		}
L4505:
	.dbline 5767
	ldi R16,2
	ldi R17,0
	ldd R18,y+16
	ldd R19,y+17
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R2
	cpc R1,R3
	brge X1241
	xjmp L4504
X1241:
X1239:
	.dbline 5772
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5773
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5774
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 5775
;  	  }
L4502:
	.dbline 5760
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X1242
	xjmp L4501
X1242:
X1240:
	.dbline 5777
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5778
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5780
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5781
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L4473:
	.dbline 0 ; func end
	adiw R28,18
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 10 A[4:2]I
	.dbsym l p_entries 6 A[4:2]pc
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 16 I
	.dbsym l i 14 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_215 _MESSAGE_CREATOR_PARAMETER_215 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_215::
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 5793
; }
; /*******************************************************************************
; // Dolby Configuration
; const char Parameter215_Message[] = {0x00, 0x02, 0x15, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chR, che, chv, chi, chs, chi, cho, chn, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x00, 15, 0,1 
; 							};
; 
; */
; #define P215_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_215(void)
; {
	.dbline 5795
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5795
	.dbline 5795
	.dbline 5796
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 5797
;  char *p = "Revision id";
	ldi R24,<L4514
	ldi R25,>L4514
	movw R14,R24
	.dbline 5804
;  
;  int string_length_entries[P215_ENTRIES];
;  int value[P215_ENTRIES];
;  char *p_entries[P215_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5806
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 5807
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 5808
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5810
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5811
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5812
;  *(Current_Message + 2) = 0x15;
	ldi R24,21
	sts _Current_Message+2,R24
	.dbline 5813
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 5814
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5815
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5816
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5817
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5818
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5819
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5820
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4525
L4524:
	.dbline 5821
;  while (i < string_length_parameter){
	.dbline 5822
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5823
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5824
; 	   }
L4525:
	.dbline 5821
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4524
X1243:
	.dbline 5825
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5826
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5827
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 5828
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5829
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 5830
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5831
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 5832
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5833
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 5835
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 5837
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5838
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4513:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_216 _MESSAGE_CREATOR_PARAMETER_216 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
	.even
_MESSAGE_CREATOR_PARAMETER_216::
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 5850
; }
; /****************************************************************************
; // Dolby Configuration
; const char Parameter216_Message[] = {0x00, 0x02, 0x16, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chO, chr, chi, chg, chi, chn, cha, cht, cho, chr, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x00, 255, 0,1 
; 							};
; 							
; */
; #define P216_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_216(void)
; {
	.dbline 5852
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5852
	.dbline 5852
	.dbline 5853
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 5854
;  char *p = "Originator id";
	ldi R24,<L4550
	ldi R25,>L4550
	movw R14,R24
	.dbline 5861
;  
;  int string_length_entries[P216_ENTRIES];
;  int value[P216_ENTRIES];
;  char *p_entries[P216_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5863
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 5864
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 5865
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5867
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5868
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5869
;  *(Current_Message + 2) = 0x16;
	ldi R24,22
	sts _Current_Message+2,R24
	.dbline 5870
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 5871
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5872
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5873
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5874
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5875
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5876
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5877
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4561
L4560:
	.dbline 5878
;  while (i < string_length_parameter){
	.dbline 5879
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5880
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5881
; 	   }
L4561:
	.dbline 5878
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4560
X1244:
	.dbline 5882
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5883
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5884
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 5885
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5886
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 5887
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5888
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 5889
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5890
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 5892
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 5894
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5895
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4549:
	.dbline 0 ; func end
	adiw R28,17
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_51 _MESSAGE_CREATOR_PARAMETER_51 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_51::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 5904
; }
; /***********************************************************************************
; // Product ID 
; const char Parameter51_Message[] = {0x00, 0x05, 0x1, 18, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL, NULL_CONSTRAINT, 0};
; */
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_51(void)
; {
	.dbline 5905
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5906
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5907
;  char *p = "Raw Data";
	ldi R24,<L4586
	ldi R25,>L4586
	movw R10,R24
	.dbline 5909
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5911
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5912
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5913
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 5914
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5915
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5916
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5917
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5918
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5919
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5920
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4597
L4596:
	.dbline 5921
;  while (i < string_length){
	.dbline 5922
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5923
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5924
; 	   }
L4597:
	.dbline 5921
	cp R22,R20
	cpc R23,R21
	brlt L4596
X1245:
	.dbline 5925
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5926
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5927
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5928
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5930
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5931
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4585:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_52 _MESSAGE_CREATOR_PARAMETER_52 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_52::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 5940
; }
; /***************************************************************************************
; // Product ID 
; const char Parameter52_Message[] = {0x00, 0x05, 0x2, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
; */
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52(void)
; {
	.dbline 5941
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5942
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5943
;  char *p = "PGM 3";
	ldi R24,<L4609
	ldi R25,>L4609
	movw R10,R24
	.dbline 5945
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5947
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5948
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5949
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 5950
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5951
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5952
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5953
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5954
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5955
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5956
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4620
L4619:
	.dbline 5957
;  while (i < string_length){
	.dbline 5958
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5959
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5960
; 	   }
L4620:
	.dbline 5957
	cp R22,R20
	cpc R23,R21
	brlt L4619
X1246:
	.dbline 5961
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5962
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5963
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5964
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5966
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5967
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4608:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_53 _MESSAGE_CREATOR_PARAMETER_53 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_53::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 5976
; }
; /******************************************************************************
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
; */
; #define P53_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_53(void)
; {
	.dbline 5977
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5978
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5979
;  char *p = "Dolby E";
	ldi R24,<L4632
	ldi R25,>L4632
	movw R10,R24
	.dbline 5981
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5983
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5984
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5985
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 5986
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5987
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5988
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5989
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5990
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5991
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5992
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4643
L4642:
	.dbline 5993
;  while (i < string_length){
	.dbline 5994
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5995
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5996
; 	   }
L4643:
	.dbline 5993
	cp R22,R20
	cpc R23,R21
	brlt L4642
X1247:
	.dbline 5997
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5998
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5999
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6000
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6002
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6003
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4631:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_54 _MESSAGE_CREATOR_PARAMETER_54 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_54::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 6012
; }
; /**************************************************************************
; // Product ID 
; const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P54_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_54(void)
; {
	.dbline 6013
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6014
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6015
;  char *p = "PGM 1";
	ldi R24,<L4655
	ldi R25,>L4655
	movw R10,R24
	.dbline 6017
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6019
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6020
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6021
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 6022
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6023
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6024
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6025
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6026
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6027
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6028
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4666
L4665:
	.dbline 6029
;  while (i < string_length){
	.dbline 6030
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6031
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6032
; 	   }
L4666:
	.dbline 6029
	cp R22,R20
	cpc R23,R21
	brlt L4665
X1248:
	.dbline 6033
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6034
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6035
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6036
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6038
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6039
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4654:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_55 _MESSAGE_CREATOR_PARAMETER_55 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_55::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 6048
; }
; /******************************************************************************
; // Product ID 
; const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P55_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_55(void)
; {
	.dbline 6049
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6050
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6051
;  char *p = "PGM 2";
	ldi R24,<L4678
	ldi R25,>L4678
	movw R10,R24
	.dbline 6053
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6055
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6056
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6057
;  *(Current_Message + 2) = 0x05;
	sts _Current_Message+2,R24
	.dbline 6058
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6059
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6060
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6061
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6062
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6063
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6064
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4689
L4688:
	.dbline 6065
;  while (i < string_length){
	.dbline 6066
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6067
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6068
; 	   }
L4689:
	.dbline 6065
	cp R22,R20
	cpc R23,R21
	brlt L4688
X1249:
	.dbline 6069
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6070
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6071
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6072
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6074
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6075
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4677:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_56 _MESSAGE_CREATOR_PARAMETER_56 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_56::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 6084
; }
; /*****************************************************************************
; // Product ID 
; const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P56_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_56(void)
; {
	.dbline 6085
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6086
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6087
;  char *p = "PGM 3";
	ldi R24,<L4609
	ldi R25,>L4609
	movw R10,R24
	.dbline 6089
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6091
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6092
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6093
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 6094
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6095
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6096
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6097
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6098
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6099
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 6100
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4711
L4710:
	.dbline 6101
;  while (i < string_length){
	.dbline 6102
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6103
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6104
; 	   }
L4711:
	.dbline 6101
	cp R22,R20
	cpc R23,R21
	brlt L4710
X1250:
	.dbline 6105
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6106
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6107
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6108
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6110
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6111
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4700:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_57 _MESSAGE_CREATOR_PARAMETER_57 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_57::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 6120
; }
; /******************************************************************************
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; */
; #define P57_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_57(void)
; {
	.dbline 6121
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6122
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6123
;  char *p = "PGM 4";
	ldi R24,<L4723
	ldi R25,>L4723
	movw R10,R24
	.dbline 6125
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6127
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6128
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6129
;  *(Current_Message + 2) = 0x07;
	ldi R24,7
	sts _Current_Message+2,R24
	.dbline 6130
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6131
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 6132
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6133
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6134
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6135
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6136
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4734
L4733:
	.dbline 6137
;  while (i < string_length){
	.dbline 6138
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6139
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6140
; 	   }
L4734:
	.dbline 6137
	cp R22,R20
	cpc R23,R21
	brlt L4733
X1251:
	.dbline 6141
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6142
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6143
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6144
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6146
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6147
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4722:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_58 _MESSAGE_CREATOR_PARAMETER_58 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_58::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 6152
; }
; /*******************************************************************************/
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_58(void)
; {
	.dbline 6153
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6154
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6155
;  char *p = "PGM 3";
	ldi R24,<L4609
	ldi R25,>L4609
	movw R10,R24
	.dbline 6157
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6159
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6160
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6161
;  *(Current_Message + 2) = 0x08;
	ldi R24,8
	sts _Current_Message+2,R24
	.dbline 6162
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6163
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6164
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6165
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6166
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6167
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6168
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4756
L4755:
	.dbline 6169
;  while (i < string_length){
	.dbline 6170
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6171
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6172
; 	   }
L4756:
	.dbline 6169
	cp R22,R20
	cpc R23,R21
	brlt L4755
X1252:
	.dbline 6173
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6174
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6175
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6176
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6178
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6179
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4745:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_59 _MESSAGE_CREATOR_PARAMETER_59 fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_59::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 6184
; }
; /*******************************************************************************/
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_59(void)
; {
	.dbline 6185
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6186
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6187
;  char *p = "PGM 4";
	ldi R24,<L4723
	ldi R25,>L4723
	movw R10,R24
	.dbline 6189
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6191
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6192
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6193
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 6194
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6195
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6196
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6197
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6198
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6199
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6200
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4778
L4777:
	.dbline 6201
;  while (i < string_length){
	.dbline 6202
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6203
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6204
; 	   }
L4778:
	.dbline 6201
	cp R22,R20
	cpc R23,R21
	brlt L4777
X1253:
	.dbline 6205
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6206
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6207
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6208
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6210
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6211
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4767:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61_71 _MESSAGE_CREATOR_PARAMETER_61_71 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_61_71::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6222
; }
; 
; /*********************************************************************************
; // DIALNORM
; const char Parameter61_Message[] = {0x00, 0x06, 0x01, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXTBOX, 11, chP, chr, cho, chg, chr, cha, chm, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; */
; #define P61_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6224
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6224
	.dbline 6224
	.dbline 6225
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6226
;  char *p = "Program id";
	ldi R24,<L4790
	ldi R25,>L4790
	movw R14,R24
	.dbline 6233
;  
;  int string_length_entries[P61_ENTRIES];
;  int value[P61_ENTRIES];
;  char *p_entries[P61_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6235
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6236
;  upper = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 6237
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6239
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6240
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6241
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6242
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6243
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6244
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6245
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6246
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6247
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6248
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6249
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4801
L4800:
	.dbline 6250
;  while (i < string_length_parameter){
	.dbline 6251
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6252
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6253
; 	   }
L4801:
	.dbline 6250
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4800
X1254:
	.dbline 6254
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6255
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6256
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6257
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6258
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6259
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6260
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6261
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6262
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6264
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6266
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6267
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4789:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_62_72 _MESSAGE_CREATOR_PARAMETER_62_72 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_62_72::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6277
; }
; /*******************************************************************************
; // DIALNORM
; const char Parameter62_Message[] = {0x00, 0x06, 0x02, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, cha, cht, cha, chr, cha, cht, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; */
; #define P62_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6279
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6279
	.dbline 6279
	.dbline 6280
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6281
;  char *p = "ac3_datarate";
	ldi R24,<L4826
	ldi R25,>L4826
	movw R14,R24
	.dbline 6288
;  
;  int string_length_entries[P62_ENTRIES];
;  int value[P62_ENTRIES];
;  char *p_entries[P62_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6290
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6291
;  upper = 31;
	ldi R24,31
	ldi R25,0
	movw R10,R24
	.dbline 6292
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6294
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6295
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6296
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6297
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6298
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6299
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6300
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6301
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6302
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6303
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6304
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4837
L4836:
	.dbline 6305
;  while (i < string_length_parameter){
	.dbline 6306
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6307
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6308
; 	   }
L4837:
	.dbline 6305
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4836
X1255:
	.dbline 6309
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6310
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6311
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6312
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6313
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6314
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6315
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6316
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6317
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6319
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6321
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6322
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4825:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_63_73 _MESSAGE_CREATOR_PARAMETER_63_73 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_63_73::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6332
; }
; /*******************************************************************************
; // DIALNORM
; const char Parameter63_Message[] = {0x00, 0x06, 0x03, 26, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, cha, chc, NO3, UNDERSCORE, cha, chc, chm, cho, chd, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; */
; #define P63_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6334
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6334
	.dbline 6334
	.dbline 6335
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6336
;  char *p = "ac3_acmode";
	ldi R24,<L4862
	ldi R25,>L4862
	movw R14,R24
	.dbline 6343
;  
;  int string_length_entries[P63_ENTRIES];
;  int value[P63_ENTRIES];
;  char *p_entries[P63_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6345
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6346
;  upper = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 6347
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6349
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6350
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6351
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6352
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6353
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6354
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6355
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6356
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6357
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6358
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6359
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4873
L4872:
	.dbline 6360
;  while (i < string_length_parameter){
	.dbline 6361
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6362
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6363
; 	   }
L4873:
	.dbline 6360
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4872
X1256:
	.dbline 6364
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6365
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6366
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6367
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6368
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6369
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6370
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6371
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6372
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6374
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6376
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6377
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4861:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_64_74 _MESSAGE_CREATOR_PARAMETER_64_74 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_64_74::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6387
; }
; /*******************************************************************************
; // DIALNORM
; const char Parameter64_Message[] = {0x00, 0x06, 0x04, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, cha, chc, NO3, UNDERSCORE, chd, chs, chu, chr, chm, cho, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 							*/
; #define P64_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6389
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6389
	.dbline 6389
	.dbline 6390
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6391
;  char *p = "ac3_dsurmod";
	ldi R24,<L4898
	ldi R25,>L4898
	movw R14,R24
	.dbline 6398
;  
;  int string_length_entries[P64_ENTRIES];
;  int value[P64_ENTRIES];
;  char *p_entries[P64_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6400
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6401
;  upper = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 6402
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6404
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6405
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6406
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6407
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6408
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6409
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6410
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6411
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6412
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6413
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6414
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4909
L4908:
	.dbline 6415
;  while (i < string_length_parameter){
	.dbline 6416
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6417
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6418
; 	   }
L4909:
	.dbline 6415
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4908
X1257:
	.dbline 6419
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6420
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6421
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6422
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6423
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6424
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6425
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6426
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6427
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6429
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6431
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6432
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4897:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_65_75 _MESSAGE_CREATOR_PARAMETER_65_75 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_65_75::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6442
; }
; /******************************************************************************							
; // DIALNORM
; const char Parameter65_Message[] = {0x00, 0x06, 0x05, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, cha, chc, NO3, UNDERSCORE, chl, chf, che, cho, chn, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 							*/
; #define P65_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_65_75(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6444
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6444
	.dbline 6444
	.dbline 6445
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6446
;  char *p = "ac3_lfeon";
	ldi R24,<L4934
	ldi R25,>L4934
	movw R14,R24
	.dbline 6453
;  
;  int string_length_entries[P65_ENTRIES];
;  int value[P65_ENTRIES];
;  char *p_entries[P65_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6455
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6456
;  upper = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6457
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6459
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6460
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6461
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6462
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6463
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6464
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6465
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6466
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6467
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6468
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6469
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4945
L4944:
	.dbline 6470
;  while (i < string_length_parameter){
	.dbline 6471
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6472
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6473
; 	   }
L4945:
	.dbline 6470
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4944
X1258:
	.dbline 6474
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6475
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6476
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6477
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6478
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6479
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6480
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6481
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6482
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6484
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6486
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6487
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4933:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_66_76 _MESSAGE_CREATOR_PARAMETER_66_76 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_66_76::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6496
; }
; /********************************************************************************							
; // DIALNORM
; const char Parameter66_Message[] = {0x00, 0x06, 0x06, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chm, chi, chx, chl, che, chv, che, chl, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; #define P66_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6498
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6498
	.dbline 6498
	.dbline 6499
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6500
;  char *p = "ac3_mixlevel";
	ldi R24,<L4970
	ldi R25,>L4970
	movw R14,R24
	.dbline 6507
;  
;  int string_length_entries[P66_ENTRIES];
;  int value[P66_ENTRIES];
;  char *p_entries[P66_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6509
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6510
;  upper = 31;
	ldi R24,31
	ldi R25,0
	movw R10,R24
	.dbline 6511
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6513
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6514
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6515
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6516
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6517
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6518
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6519
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6520
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6521
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6522
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6523
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4981
L4980:
	.dbline 6524
;  while (i < string_length_parameter){
	.dbline 6525
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6526
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6527
; 	   }
L4981:
	.dbline 6524
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4980
X1259:
	.dbline 6528
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6529
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6530
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6531
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6532
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6533
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6534
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6535
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6536
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6538
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6540
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6541
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L4969:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_67_77 _MESSAGE_CREATOR_PARAMETER_67_77 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_67_77::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6550
; }
; /*******************************************************************************						
; // DIALNORM
; const char Parameter67_Message[] = {0x00, 0x06, 0x07, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chr, cho, cho, chm, cht, chy, chp, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; #define P67_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6552
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6552
	.dbline 6552
	.dbline 6553
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6554
;  char *p = "ac3_roomtype";
	ldi R24,<L5006
	ldi R25,>L5006
	movw R14,R24
	.dbline 6561
;  
;  int string_length_entries[P67_ENTRIES];
;  int value[P67_ENTRIES];
;  char *p_entries[P67_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6563
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6564
;  upper = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6565
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6567
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6568
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6569
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6570
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6571
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6572
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6573
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6574
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6575
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6576
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6577
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5017
L5016:
	.dbline 6578
;  while (i < string_length_parameter){
	.dbline 6579
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6580
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6581
; 	   }
L5017:
	.dbline 6578
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5016
X1260:
	.dbline 6582
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6583
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6584
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6585
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6586
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6587
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6588
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6589
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6590
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6592
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6594
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6595
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5005:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_611_711 _MESSAGE_CREATOR_PARAMETER_611_711 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_611_711::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6604
; }
; /*********************************************************************************							
; // DIALNORM
; const char Parameter611_Message[] = {0x00, 0x06, 0x11, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
; #define P611_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_611_711(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6606
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6606
	.dbline 6606
	.dbline 6607
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6608
;  char *p = "ac3_dialnorm";
	ldi R24,<L5042
	ldi R25,>L5042
	movw R14,R24
	.dbline 6615
;  
;  int string_length_entries[P611_ENTRIES];
;  int value[P611_ENTRIES];
;  char *p_entries[P611_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6617
;  
;  lower = 1;
	ldi R24,1
	ldi R25,0
	movw R12,R24
	.dbline 6618
;  upper = 31;
	ldi R24,31
	movw R10,R24
	.dbline 6619
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6621
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6622
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6623
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6624
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6625
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6626
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6627
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6628
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6629
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6630
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6631
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5053
L5052:
	.dbline 6632
;  while (i < string_length_parameter){
	.dbline 6633
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6634
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6635
; 	   }
L5053:
	.dbline 6632
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5052
X1261:
	.dbline 6636
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6637
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6638
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6639
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6640
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6641
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6642
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6643
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6644
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6646
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6648
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6649
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5041:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_612_712 _MESSAGE_CREATOR_PARAMETER_612_712 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+10
;           OID2 -> y+24
;           OID1 -> y+22
	.even
_MESSAGE_CREATOR_PARAMETER_612_712::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 6662
; }
; 							
; /******************************************************************************
; // Center Downmix
; const char Parameter612_Message[] = {0x00, 0x06, 0x12, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chc, chl, che, chv, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};*/
; #define P612_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_612_712(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6664
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 6664
	clr R10
	clr R11
	.dbline 6664
	clr R20
	clr R21
	.dbline 6665
;  char version_number = 0;
	clr R14
	.dbline 6666
;  char *p = "ac3_clev";
	ldi R24,<L5078
	ldi R25,>L5078
	movw R12,R24
	.dbline 6671
;  
;  char *p_entries[P612_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6673
;  
;  p_entries[0] = "-3.0 dB";
	ldi R24,<L5079
	ldi R25,>L5079
	std y+3,R25
	std y+2,R24
	.dbline 6674
;  p_entries[1] = "-4.5 dB";
	ldi R24,<L5081
	ldi R25,>L5081
	std y+5,R25
	std y+4,R24
	.dbline 6675
;  p_entries[2] = "-6.0 dB";
	ldi R24,<L5083
	ldi R25,>L5083
	std y+7,R25
	std y+6,R24
	.dbline 6676
;  p_entries[3] = "Reserved";
	ldi R24,<L5085
	ldi R25,>L5085
	std y+9,R25
	std y+8,R24
	.dbline 6678
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6679
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 6680
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 6681
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6682
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6683
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6684
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6685
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6686
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6687
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6688
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5096
L5095:
	.dbline 6689
;  while (i < string_length_parameter){
	.dbline 6690
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+10
	ldd R31,y+11
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6691
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6692
; 	   }
L5096:
	.dbline 6689
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L5095
X1262:
	.dbline 6693
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6694
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6695
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6696
;  *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 6697
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6698
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6699
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5107
L5106:
	.dbline 6700
;  while (j < P214_ENTRIES){
	.dbline 6701
;  	  string_length_entries = strlen(p_entries[j]);
	ldi R16,2
	ldi R17,0
	movw R18,R10
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6702
;    	  WDR();
	wdr
	.dbline 6703
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6704
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R10
	andi R25,0
	std z+1,R24
	.dbline 6705
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R14
	adiw R24,1
	std z+2,R24
	.dbline 6706
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5110
L5109:
	.dbline 6707
; 	  while (i < string_length_entries){
	.dbline 6708
;  	   		WDR();
	wdr
	.dbline 6709
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	movw R18,R10
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+10
	ldd R31,y+11
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6710
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6711
; 	   		}
L5110:
	.dbline 6707
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L5109
X1263:
	.dbline 6712
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6713
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6714
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6715
;  	  }
L5107:
	.dbline 6700
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X1265
	xjmp L5106
X1265:
X1264:
	.dbline 6717
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6718
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6720
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6721
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L5077:
	.dbline 0 ; func end
	adiw R28,12
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[8:4]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 10 I
	.dbsym l OID2 24 c
	.dbsym l OID1 22 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_613_713 _MESSAGE_CREATOR_PARAMETER_613_713 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+10
;           OID2 -> y+24
;           OID1 -> y+22
	.even
_MESSAGE_CREATOR_PARAMETER_613_713::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 6734
; }
; /******************************************************************************
; 							
; // Surround Downmix
; const char Parameter613_Message[] = {0x00, 0x06, 0x13, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chs, chl, che, chv, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};*/
; #define P613_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_613_713(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6736
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 6736
	clr R10
	clr R11
	.dbline 6736
	clr R20
	clr R21
	.dbline 6737
;  char version_number = 0;
	clr R14
	.dbline 6738
;  char *p = "ac3_slev";
	ldi R24,<L5119
	ldi R25,>L5119
	movw R12,R24
	.dbline 6743
;  
;  char *p_entries[P613_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6745
;  
;  p_entries[0] = "-3.0 dB";
	ldi R24,<L5079
	ldi R25,>L5079
	std y+3,R25
	std y+2,R24
	.dbline 6746
;  p_entries[1] = "-6.0 dB";
	ldi R24,<L5083
	ldi R25,>L5083
	std y+5,R25
	std y+4,R24
	.dbline 6747
;  p_entries[2] = "0 dB";
	ldi R24,<L5122
	ldi R25,>L5122
	std y+7,R25
	std y+6,R24
	.dbline 6748
;  p_entries[3] = "Reserved";
	ldi R24,<L5085
	ldi R25,>L5085
	std y+9,R25
	std y+8,R24
	.dbline 6750
; 
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6751
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 6752
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 6753
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6754
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6755
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6756
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6757
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6758
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6759
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6760
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5134
L5133:
	.dbline 6761
;  while (i < string_length_parameter){
	.dbline 6762
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+10
	ldd R31,y+11
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6763
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6764
; 	   }
L5134:
	.dbline 6761
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L5133
X1266:
	.dbline 6765
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6766
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6767
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6768
;  *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 6769
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6770
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6771
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5145
L5144:
	.dbline 6772
;  while (j < P214_ENTRIES){
	.dbline 6773
;  	  string_length_entries = strlen(p_entries[j]);
	ldi R16,2
	ldi R17,0
	movw R18,R10
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6774
;    	  WDR();
	wdr
	.dbline 6775
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6776
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R10
	andi R25,0
	std z+1,R24
	.dbline 6777
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R14
	adiw R24,1
	std z+2,R24
	.dbline 6778
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5148
L5147:
	.dbline 6779
; 	  while (i < string_length_entries){
	.dbline 6780
;  	   		WDR();
	wdr
	.dbline 6781
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R16,2
	ldi R17,0
	movw R18,R10
	xcall empy16s
	movw R30,R16
	movw R24,R28
	adiw R24,2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R30,y+10
	ldd R31,y+11
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R4,R12
	add R4,R24
	adc R5,R25
	movw R24,R20
	add R24,R4
	adc R25,R5
	adiw R24,3
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6782
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6783
; 	   		}
L5148:
	.dbline 6779
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L5147
X1267:
	.dbline 6784
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6785
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6786
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6787
;  	  }
L5145:
	.dbline 6772
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X1269
	xjmp L5144
X1269:
X1268:
	.dbline 6789
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6790
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6792
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6793
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L5118:
	.dbline 0 ; func end
	adiw R28,12
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[8:4]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 10 I
	.dbsym l OID2 24 c
	.dbsym l OID1 22 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_614_714 _MESSAGE_CREATOR_PARAMETER_614_714 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_614_714::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6804
; }
; 							
; /******************************************************************************
; // Surround Downmix
; const char Parameter614_Message[] = {0x00, 0x06, 0x14, 29, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, cha, chc, NO3, UNDERSCORE, chc, cho, chp, chy, chr, chi, chg, chh, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; 							
; #define P614_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_614_714(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6806
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6806
	.dbline 6806
	.dbline 6807
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6808
;  char *p = "ac3_copyrightb";
	ldi R24,<L5157
	ldi R25,>L5157
	movw R14,R24
	.dbline 6815
;  
;  int string_length_entries[P614_ENTRIES];
;  int value[P614_ENTRIES];
;  char *p_entries[P614_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6817
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6818
;  upper = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6819
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6821
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6822
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6823
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6824
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6825
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6826
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6827
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6828
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6829
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6830
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6831
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5168
L5167:
	.dbline 6832
;  while (i < string_length_parameter){
	.dbline 6833
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6834
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6835
; 	   }
L5168:
	.dbline 6832
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5167
X1270:
	.dbline 6836
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6837
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6838
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6839
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6840
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6841
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6842
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6843
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6844
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6846
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6848
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6849
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5156:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_615_715 _MESSAGE_CREATOR_PARAMETER_615_715 fV
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> R12
;              p -> R10,R11
; string_length_parameter -> R20,R21
;              i -> R22,R23
;           OID2 -> y+12
;           OID1 -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_615_715::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 6859
; }
; 								
; /******************************************************************************
; // Product ID 
; const char Parameter615_Message[] = {0x00, 0x06, 0x15, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 5, chL, chI, chN, chE, NULL, NULL_CONSTRAINT, 0};
; 							*/
; #define P615_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6861
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R22
	clr R23
	.dbline 6861
	.dbline 6861
	.dbline 6862
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6863
;  char *p = "Line";
	ldi R24,<L5193
	ldi R25,>L5193
	movw R10,R24
	.dbline 6870
;  
; // int string_length_entries[P615_ENTRIES];
; // int value[P615_ENTRIES];
; // char *p_entries[P615_ENTRIES];
; // int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6876
;  
; // lower = 0;
; // upper = 15;
; // step = 1;
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6877
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 6878
;  *(Current_Message + 2) = OID2;
	ldd R0,y+12
	sts _Current_Message+2,R0
	.dbline 6879
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6880
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6881
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6882
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6883
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6884
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 6885
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6886
;  i = 0;
	xjmp L5204
L5203:
	.dbline 6887
;  while (i < string_length_parameter){
	.dbline 6888
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6889
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6890
; 	   }
L5204:
	.dbline 6887
	cp R22,R20
	cpc R23,R21
	brlt L5203
X1271:
	.dbline 6891
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6892
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6893
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6895
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6897
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6898
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5192:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length_parameter 20 I
	.dbsym r i 22 I
	.dbsym l OID2 12 c
	.dbsym r OID1 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_616_716 _MESSAGE_CREATOR_PARAMETER_616_716 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_616_716::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6909
; }
; /******************************************************************************
; // Surround Downmix
; const char Parameter616_Message[] = {0x00, 0x06, 0x16, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 19, chE, chx, cht, che, chn, chd, che, chd, SPACE, chb, chi, cht, chs, cht, chr, che, cha, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 
; 							*/
; #define P616_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_616_716(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6911
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6911
	.dbline 6911
	.dbline 6912
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6913
;  char *p = "Extended Bitstream";
	ldi R24,<L5217
	ldi R25,>L5217
	movw R14,R24
	.dbline 6920
;  
;  int string_length_entries[P616_ENTRIES];
;  int value[P616_ENTRIES];
;  char *p_entries[P616_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6922
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6923
;  upper = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6924
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6926
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6927
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6928
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6929
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6930
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6931
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6932
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6933
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6934
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6935
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6936
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5228
L5227:
	.dbline 6937
;  while (i < string_length_parameter){
	.dbline 6938
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6939
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6940
; 	   }
L5228:
	.dbline 6937
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5227
X1272:
	.dbline 6941
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6942
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6943
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6944
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6945
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6946
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6947
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6948
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6949
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6951
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6953
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6954
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5216:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_617_717 _MESSAGE_CREATOR_PARAMETER_617_717 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_617_717::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 6963
; }
; /******************************************************************************
; // Surround Downmix
; const char Parameter617_Message[] = {0x00, 0x06, 0x17, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chP, chr, che, chf, che, chr, chr, che, chd, SPACE, chd, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; #define P617_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6965
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6965
	.dbline 6965
	.dbline 6966
;  char version_number = 0;
	std y+16,R0
	.dbline 6967
;  char *p = "Preferred Downmix";
	ldi R24,<L5253
	ldi R25,>L5253
	movw R14,R24
	.dbline 6974
;  
;  int string_length_entries[P617_ENTRIES];
;  int value[P617_ENTRIES];
;  char *p_entries[P617_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6976
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6977
;  upper = 4;
	ldi R24,4
	ldi R25,0
	movw R10,R24
	.dbline 6978
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6980
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6981
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6982
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6983
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6984
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6985
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6986
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6987
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6988
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6989
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6990
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5264
L5263:
	.dbline 6991
;  while (i < string_length_parameter){
	.dbline 6992
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6993
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6994
; 	   }
L5264:
	.dbline 6991
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5263
X1273:
	.dbline 6995
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6996
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6997
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6998
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 6999
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 7000
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7001
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 7002
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7003
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 7005
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 7007
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7008
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5252:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_618_718 _MESSAGE_CREATOR_PARAMETER_618_718 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_618_718::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 7019
; }
; /******************************************************************************						
; 							
; 							
; // DIALNORM
; const char Parameter618_Message[] = {0x00, 0x06, 0x18, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cht, F_SLASH, chR, cht, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
; #define P618_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7021
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 7021
	.dbline 7021
	.dbline 7022
;  char version_number = 0;
	std y+16,R0
	.dbline 7023
;  char *p = "Lt/Rt Center Downmix Level";
	ldi R24,<L5289
	ldi R25,>L5289
	movw R14,R24
	.dbline 7030
;  
;  int string_length_entries[P618_ENTRIES];
;  int value[P618_ENTRIES];
;  char *p_entries[P618_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7032
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 7033
;  upper = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 7034
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 7036
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7037
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 7038
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 7039
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 7040
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7041
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7042
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7043
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7044
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 7045
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7046
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5300
L5299:
	.dbline 7047
;  while (i < string_length_parameter){
	.dbline 7048
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7049
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 7050
; 	   }
L5300:
	.dbline 7047
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5299
X1274:
	.dbline 7051
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7052
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 7053
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 7054
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7055
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 7056
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7057
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 7058
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7059
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 7061
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 7063
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7064
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5288:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_619_719 _MESSAGE_CREATOR_PARAMETER_619_719 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_619_719::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 7078
; }
; 
; /******************************************************************************					
; 
; // Center Downmix
; const char Parameter619_Message[] = {0x00, 0x06, 0x19, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cht, F_SLASH, chR, cht, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};*/
; #define P619_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7080
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 7080
	.dbline 7080
	.dbline 7081
;  char version_number = 0;
	std y+16,R0
	.dbline 7082
;  char *p = "Lt/Rt Surround Downmix Level";
	ldi R24,<L5325
	ldi R25,>L5325
	movw R14,R24
	.dbline 7089
;  
;  int string_length_entries[P619_ENTRIES];
;  int value[P619_ENTRIES];
;  char *p_entries[P619_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7091
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 7092
;  upper = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 7093
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 7095
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7096
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 7097
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 7098
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 7099
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7100
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7101
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7102
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7103
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 7104
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7105
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5336
L5335:
	.dbline 7106
;  while (i < string_length_parameter){
	.dbline 7107
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7108
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 7109
; 	   }
L5336:
	.dbline 7106
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5335
X1275:
	.dbline 7110
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7111
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 7112
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 7113
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7114
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 7115
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7116
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 7117
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7118
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 7120
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 7122
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7123
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5324:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61A_71A _MESSAGE_CREATOR_PARAMETER_61A_71A fV
;      p_entries -> y+6
;          value -> y+4
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+10
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+8
;           OID2 -> y+23
;           OID1 -> y+21
	.even
_MESSAGE_CREATOR_PARAMETER_61A_71A::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,11
	.dbline -1
	.dbline 7134
; }
; 							
; /******************************************************************************						
; 							
; // DIALNORM
; const char Parameter61A_Message[] = {0x00, 0x06, 0x1A, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cho, F_SLASH, chR, cho, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
; #define P61A_ENTRIES 1
; void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7136
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+9,R1
	std y+8,R0
	.dbline 7136
	.dbline 7136
	.dbline 7137
;  char version_number = 0;
	std y+10,R0
	.dbline 7138
;  char *p = "Lo/Ro Center Downmix Level";
	ldi R24,<L5361
	ldi R25,>L5361
	movw R14,R24
	.dbline 7145
;  
;  int string_length_entries[P61A_ENTRIES];
;  int value[P61A_ENTRIES];
;  char *p_entries[P61A_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7147
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 7148
;  upper = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 7149
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 7151
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7152
;  *(Current_Message + 1) = OID1;
	ldd R0,y+21
	sts _Current_Message+1,R0
	.dbline 7153
;  *(Current_Message + 2) = OID2;
	ldd R0,y+23
	sts _Current_Message+2,R0
	.dbline 7154
;  *(Current_Message + 4) = version_number;
	ldd R0,y+10
	sts _Current_Message+4,R0
	.dbline 7155
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7156
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7157
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7158
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7159
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 7160
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7161
;  i = 0;
	clr R0
	clr R1
	std y+9,R1
	std y+8,R0
	xjmp L5372
L5371:
	.dbline 7162
;  while (i < string_length_parameter){
	.dbline 7163
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+8
	ldd R31,y+9
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+8
	ldd R31,y+9
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7164
; 	   i++;
	ldd R24,y+8
	ldd R25,y+9
	adiw R24,1
	std y+9,R25
	std y+8,R24
	.dbline 7165
; 	   }
L5372:
	.dbline 7162
	ldd R0,y+8
	ldd R1,y+9
	cp R0,R20
	cpc R1,R21
	brlt L5371
X1276:
	.dbline 7166
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7167
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 7168
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 7169
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7170
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 7171
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7172
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 7173
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7174
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 7176
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 7178
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7179
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5360:
	.dbline 0 ; func end
	adiw R28,11
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 6 A[2:1]pc
	.dbsym l value 4 A[2:1]I
	.dbsym l string_length_entries 2 A[2:1]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 10 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 8 I
	.dbsym l OID2 23 c
	.dbsym l OID1 21 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61B_71B _MESSAGE_CREATOR_PARAMETER_61B_71B fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+16
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+14
;           OID2 -> y+29
;           OID1 -> y+27
	.even
_MESSAGE_CREATOR_PARAMETER_61B_71B::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,17
	.dbline -1
	.dbline 7193
; }
; 							
; /******************************************************************************						
; 
; // Center Downmix
; const char Parameter61B_Message[] = {0x00, 0x06, 0x1B, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cho, F_SLASH, chR, cho, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};*/
; #define P61B_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7195
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 7195
	.dbline 7195
	.dbline 7196
;  char version_number = 0;
	std y+16,R0
	.dbline 7197
;  char *p = "Lo/Ro Surround Downmix Level";
	ldi R24,<L5397
	ldi R25,>L5397
	movw R14,R24
	.dbline 7204
;  
;  int string_length_entries[P61B_ENTRIES];
;  int value[P61B_ENTRIES];
;  char *p_entries[P61B_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7206
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 7207
;  upper = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 7208
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 7210
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7211
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 7212
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 7213
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 7214
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7215
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7216
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7217
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7218
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 7219
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7220
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5408
L5407:
	.dbline 7221
;  while (i < string_length_parameter){
	.dbline 7222
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7223
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 7224
; 	   }
L5408:
	.dbline 7221
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5407
X1277:
	.dbline 7225
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7226
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 7227
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 7228
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7229
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 7230
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+5
	ldi R25,>_Current_Message+11+5
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7231
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 7232
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
	ldi R24,<_Current_Message+11+7
	ldi R25,>_Current_Message+11+7
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 7233
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 7235
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 7237
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7238
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5396:
	.dbline 0 ; func end
	adiw R28,17
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 16 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 14 I
	.dbsym l OID2 29 c
	.dbsym l OID1 27 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME1 _MESSAGE_CREATOR_MENU_NAME1 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME1::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 7244
; }
; 							
; /******************************************************************************					
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME1(void)
; {
	.dbline 7245
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7246
;  char *p = "Card Info";
	ldi R24,<L5433
	ldi R25,>L5433
	movw R10,R24
	.dbline 7248
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7250
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7251
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7252
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 7253
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5438
L5437:
	.dbline 7255
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7256
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7257
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7258
; 	   }
L5438:
	.dbline 7255
	cp R22,R20
	cpc R23,R21
	brlt L5437
X1278:
	.dbline 7259
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7261
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7262
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5432:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME2 _MESSAGE_CREATOR_MENU_NAME2 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME2::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 7268
;  
; }
; /******************************************************************************						
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 7269
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7270
;  char *p = "Input Signal";
	ldi R24,<L5445
	ldi R25,>L5445
	movw R10,R24
	.dbline 7272
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7274
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7275
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7276
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 7277
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5450
L5449:
	.dbline 7279
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7280
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7281
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7282
; 	   }
L5450:
	.dbline 7279
	cp R22,R20
	cpc R23,R21
	brlt L5449
X1279:
	.dbline 7283
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7285
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7286
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5444:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME3 _MESSAGE_CREATOR_MENU_NAME3 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME3::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 7292
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 7293
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7294
;  char *p = "Metadata";
	ldi R24,<L5457
	ldi R25,>L5457
	movw R10,R24
	.dbline 7296
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7298
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7299
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7300
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 7301
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5462
L5461:
	.dbline 7303
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7304
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7305
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7306
; 	   }
L5462:
	.dbline 7303
	cp R22,R20
	cpc R23,R21
	brlt L5461
X1280:
	.dbline 7307
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7309
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7310
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5456:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_SET1 _MESSAGE_CREATOR_MENU_SET1 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_SET1::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 7315
; }
; /******************************************************************************
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 7316
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7317
;  char *p = "Status";
	ldi R24,<L5469
	ldi R25,>L5469
	movw R10,R24
	.dbline 7319
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7321
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7322
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7323
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 7324
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5474
L5473:
	.dbline 7326
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7327
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7328
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7329
; 	   }
L5474:
	.dbline 7326
	cp R22,R20
	cpc R23,R21
	brlt L5473
X1281:
	.dbline 7330
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7332
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7333
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5468:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_SET2 _MESSAGE_CREATOR_MENU_SET2 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_SET2::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 7338
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 7339
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7340
;  char *p = "Control";
	ldi R24,<L5481
	ldi R25,>L5481
	movw R10,R24
	.dbline 7342
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7344
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7345
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 7346
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 7347
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5486
L5485:
	.dbline 7349
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7350
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7351
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7352
; 	   }
L5486:
	.dbline 7349
	cp R22,R20
	cpc R23,R21
	brlt L5485
X1282:
	.dbline 7353
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7355
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7356
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5480:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_41 _MESSAGE_CREATOR_PARAMETER_41 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;           step -> R14,R15
;          upper -> R14,R15
;          lower -> R14,R15
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> R12
;              p -> R10,R11
; string_length_parameter -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_41::
	xcall push_xgsetF0FC
	sbiw R28,14
	.dbline -1
	.dbline 7364
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P41_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_41(void)
; {
	.dbline 7366
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R22
	clr R23
	.dbline 7366
	.dbline 7366
	.dbline 7367
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 7368
;  char *p = "Raw Data 1";
	ldi R24,<L5493
	ldi R25,>L5493
	movw R10,R24
	.dbline 7375
;  
;  int string_length_entries[P41_ENTRIES];
;  int value[P41_ENTRIES];
;  char *p_entries[P41_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7377
;  
;  lower = 0;
	.dbline 7378
;  upper = 15;
	.dbline 7379
;  step = 1;
	ldi R24,1
	movw R14,R24
	.dbline 7381
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7382
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 7383
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 7384
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 7385
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 7386
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 7387
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7388
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7389
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 7390
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7391
;  i = 0;
	xjmp L5504
L5503:
	.dbline 7392
;  while (i < string_length_parameter){
	.dbline 7393
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7394
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7395
; 	   }
L5504:
	.dbline 7392
	cp R22,R20
	cpc R23,R21
	brlt L5503
X1283:
	.dbline 7396
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7397
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7398
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7400
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 7402
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7403
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5492:
	.dbline 0 ; func end
	adiw R28,14
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r step 14 I
	.dbsym r upper 14 I
	.dbsym r lower 14 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length_parameter 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_42 _MESSAGE_CREATOR_PARAMETER_42 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;           step -> R14,R15
;          upper -> R14,R15
;          lower -> R14,R15
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> R12
;              p -> R10,R11
; string_length_parameter -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_42::
	xcall push_xgsetF0FC
	sbiw R28,14
	.dbline -1
	.dbline 7411
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P42_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_42(void)
; {
	.dbline 7413
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R22
	clr R23
	.dbline 7413
	.dbline 7413
	.dbline 7414
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 7415
;  char *p = "Raw Data 2";
	ldi R24,<L5517
	ldi R25,>L5517
	movw R10,R24
	.dbline 7422
;  
;  int string_length_entries[P42_ENTRIES];
;  int value[P42_ENTRIES];
;  char *p_entries[P42_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7424
;  
;  lower = 0;
	.dbline 7425
;  upper = 15;
	.dbline 7426
;  step = 1;
	ldi R24,1
	movw R14,R24
	.dbline 7428
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7429
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 7430
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 7431
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 7432
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 7433
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 7434
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7435
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7436
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 7437
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7438
;  i = 0;
	xjmp L5528
L5527:
	.dbline 7439
;  while (i < string_length_parameter){
	.dbline 7440
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7441
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7442
; 	   }
L5528:
	.dbline 7439
	cp R22,R20
	cpc R23,R21
	brlt L5527
X1284:
	.dbline 7443
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7444
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7445
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7447
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 7449
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7450
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5516:
	.dbline 0 ; func end
	adiw R28,14
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r step 14 I
	.dbsym r upper 14 I
	.dbsym r lower 14 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length_parameter 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_43 _MESSAGE_CREATOR_PARAMETER_43 fV
;      p_entries -> y+10
;          value -> y+6
; string_length_entries -> y+2
;         offset -> <dead>
;           step -> R14,R15
;          upper -> R14,R15
;          lower -> R14,R15
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> R12
;              p -> R10,R11
; string_length_parameter -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_43::
	xcall push_xgsetF0FC
	sbiw R28,14
	.dbline -1
	.dbline 7455
; }
; /******************************************************************************/
; #define P43_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_43(void)
; {
	.dbline 7457
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R22
	clr R23
	.dbline 7457
	.dbline 7457
	.dbline 7458
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 7459
;  char *p = "Raw Data 3";
	ldi R24,<L5541
	ldi R25,>L5541
	movw R10,R24
	.dbline 7466
;  
;  int string_length_entries[P43_ENTRIES];
;  int value[P43_ENTRIES];
;  char *p_entries[P43_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7468
;  
;  lower = 0;
	.dbline 7469
;  upper = 15;
	.dbline 7470
;  step = 1;
	ldi R24,1
	movw R14,R24
	.dbline 7472
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7473
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 7474
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 7475
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 7476
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 7477
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 7478
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7479
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7480
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 7481
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7482
;  i = 0;
	xjmp L5552
L5551:
	.dbline 7483
;  while (i < string_length_parameter){
	.dbline 7484
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7485
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7486
; 	   }
L5552:
	.dbline 7483
	cp R22,R20
	cpc R23,R21
	brlt L5551
X1285:
	.dbline 7487
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7488
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7489
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7491
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 7493
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7494
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R24
	ldi R16,<_Current_Message
	ldi R17,>_Current_Message
	xcall _getMessageCrc1
	sts _Current_Message_Parameter+2+1,R17
	sts _Current_Message_Parameter+2,R16
	.dbline -2
L5540:
	.dbline 0 ; func end
	adiw R28,14
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 10 A[4:2]pc
	.dbsym l value 6 A[4:2]I
	.dbsym l string_length_entries 2 A[4:2]I
	.dbsym l offset 3 I
	.dbsym r step 14 I
	.dbsym r upper 14 I
	.dbsym r lower 14 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length_parameter 20 I
	.dbsym r i 22 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
_plock60_5994::
	.blkb 1
	.dbsym e plock60_5994 _plock60_5994 c
_plock720::
	.blkb 1
	.dbsym e plock720 _plock720 c
_plock1080::
	.blkb 1
	.dbsym e plock1080 _plock1080 c
_pframe_rate_60::
	.blkb 1
	.dbsym e pframe_rate_60 _pframe_rate_60 c
_pframe_rate_50::
	.blkb 1
	.dbsym e pframe_rate_50 _pframe_rate_50 c
_phd::
	.blkb 1
	.dbsym e phd _phd c
_psd::
	.blkb 1
	.dbsym e psd _psd c
_metadata_removal::
	.blkb 1
	.dbsym e metadata_removal _metadata_removal c
_pvanc_detected::
	.blkb 1
	.dbsym e pvanc_detected _pvanc_detected c
_Current_Message_Parameter::
	.blkb 4
	.dbstruct 0 4 .2
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
	.dbsym e Current_Message_Parameter _Current_Message_Parameter S[.2]
_Response55::
	.blkb 4
	.dbsym e Response55 _Response55 S[.2]
_Response54::
	.blkb 4
	.dbsym e Response54 _Response54 S[.2]
_Response53::
	.blkb 4
	.dbsym e Response53 _Response53 S[.2]
_Response52::
	.blkb 4
	.dbsym e Response52 _Response52 S[.2]
_Response51::
	.blkb 4
	.dbsym e Response51 _Response51 S[.2]
_Response47::
	.blkb 4
	.dbsym e Response47 _Response47 S[.2]
_Response46::
	.blkb 4
	.dbsym e Response46 _Response46 S[.2]
_Response45::
	.blkb 4
	.dbsym e Response45 _Response45 S[.2]
_Response59::
	.blkb 4
	.dbsym e Response59 _Response59 S[.2]
_Response58::
	.blkb 4
	.dbsym e Response58 _Response58 S[.2]
_Response57::
	.blkb 4
	.dbsym e Response57 _Response57 S[.2]
_Response56::
	.blkb 4
	.dbsym e Response56 _Response56 S[.2]
_Response44::
	.blkb 4
	.dbsym e Response44 _Response44 S[.2]
_Response43::
	.blkb 4
	.dbsym e Response43 _Response43 S[.2]
_Response42::
	.blkb 4
	.dbsym e Response42 _Response42 S[.2]
_Response41::
	.blkb 4
	.dbsym e Response41 _Response41 S[.2]
_Menu6OID::
	.blkb 4
	.dbsym e Menu6OID _Menu6OID S[.2]
_MenuName5::
	.blkb 4
	.dbsym e MenuName5 _MenuName5 S[.2]
_Receive35::
	.blkb 4
	.dbsym e Receive35 _Receive35 S[.2]
_Receive34::
	.blkb 4
	.dbsym e Receive34 _Receive34 S[.2]
_Receive33::
	.blkb 4
	.dbsym e Receive33 _Receive33 S[.2]
_Receive32::
	.blkb 4
	.dbsym e Receive32 _Receive32 S[.2]
_Receive31::
	.blkb 4
	.dbsym e Receive31 _Receive31 S[.2]
_Response35::
	.blkb 4
	.dbsym e Response35 _Response35 S[.2]
_Response34::
	.blkb 4
	.dbsym e Response34 _Response34 S[.2]
_Response33::
	.blkb 4
	.dbsym e Response33 _Response33 S[.2]
_Response32::
	.blkb 4
	.dbsym e Response32 _Response32 S[.2]
_Response31::
	.blkb 4
	.dbsym e Response31 _Response31 S[.2]
_MenuSet2::
	.blkb 4
	.dbsym e MenuSet2 _MenuSet2 S[.2]
_MenuSet1::
	.blkb 4
	.dbsym e MenuSet1 _MenuSet1 S[.2]
_MenuSet::
	.blkb 4
	.dbsym e MenuSet _MenuSet S[.2]
_Menu5OID::
	.blkb 4
	.dbsym e Menu5OID _Menu5OID S[.2]
_Menu4OID::
	.blkb 4
	.dbsym e Menu4OID _Menu4OID S[.2]
_Menu3OID::
	.blkb 4
	.dbsym e Menu3OID _Menu3OID S[.2]
_Menu2OID::
	.blkb 4
	.dbsym e Menu2OID _Menu2OID S[.2]
_Menu1OID::
	.blkb 4
	.dbsym e Menu1OID _Menu1OID S[.2]
_Menu0OID::
	.blkb 4
	.dbsym e Menu0OID _Menu0OID S[.2]
_ParamOIDS::
	.blkb 4
	.dbsym e ParamOIDS _ParamOIDS S[.2]
_Current_Message::
	.blkb 260
	.dbsym e Current_Message _Current_Message A[260:260]c
_AC3_program::
	.blkb 34
	.dbstruct 0 17 Dolby_AC3_Program
	.dbfield 0 program_id c
	.dbfield 1 datarate c
	.dbfield 2 acmod c
	.dbfield 3 clev c
	.dbfield 4 slev c
	.dbfield 5 dsurmod c
	.dbfield 6 lfeon c
	.dbfield 7 dialnorm c
	.dbfield 8 mixlevel c
	.dbfield 9 roomtype c
	.dbfield 10 copyrightb c
	.dbfield 11 xbsi1e c
	.dbfield 12 dmixmod c
	.dbfield 13 ltrt_clev c
	.dbfield 14 ltrt_slev c
	.dbfield 15 loro_clev c
	.dbfield 16 loro_slev c
	.dbend
	.dbsym e AC3_program _AC3_program A[34:2]S[Dolby_AC3_Program]
_vanc_detected::
	.blkb 1
	.dbsym e vanc_detected _vanc_detected c
_lock60_5994::
	.blkb 1
	.dbsym e lock60_5994 _lock60_5994 c
_lock625::
	.blkb 1
	.dbsym e lock625 _lock625 c
_lock525::
	.blkb 1
	.dbsym e lock525 _lock525 c
_lock720::
	.blkb 1
	.dbsym e lock720 _lock720 c
_lock1080::
	.blkb 1
	.dbsym e lock1080 _lock1080 c
_frame_rate_60::
	.blkb 1
	.dbsym e frame_rate_60 _frame_rate_60 c
_frame_rate_50::
	.blkb 1
	.dbsym e frame_rate_50 _frame_rate_50 c
_hd::
	.blkb 1
	.dbsym e hd _hd c
_sd::
	.blkb 1
	.dbsym e sd _sd c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5541:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5517:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5493:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5481:
	.blkb 8
	.area idata
	.byte 'C,'o,'n,'t,'r,'o,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5469:
	.blkb 7
	.area idata
	.byte 'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5457:
	.blkb 9
	.area idata
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5445:
	.blkb 13
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5433:
	.blkb 10
	.area idata
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5397:
	.blkb 29
	.area idata
	.byte 'L,'o,47,'R,'o,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'D
	.byte 'o,'w,'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5361:
	.blkb 27
	.area idata
	.byte 'L,'o,47,'R,'o,32,'C,'e,'n,'t,'e,'r,32,'D,'o,'w
	.byte 'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5325:
	.blkb 29
	.area idata
	.byte 'L,'t,47,'R,'t,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'D
	.byte 'o,'w,'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5289:
	.blkb 27
	.area idata
	.byte 'L,'t,47,'R,'t,32,'C,'e,'n,'t,'e,'r,32,'D,'o,'w
	.byte 'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5253:
	.blkb 18
	.area idata
	.byte 'P,'r,'e,'f,'e,'r,'r,'e,'d,32,'D,'o,'w,'n,'m,'i
	.byte 'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5217:
	.blkb 19
	.area idata
	.byte 'E,'x,'t,'e,'n,'d,'e,'d,32,'B,'i,'t,'s,'t,'r,'e
	.byte 'a,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5193:
	.blkb 5
	.area idata
	.byte 'L,'i,'n,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5157:
	.blkb 15
	.area idata
	.byte 'a,'c,51,95,'c,'o,'p,'y,'r,'i,'g,'h,'t,'b,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5122:
	.blkb 5
	.area idata
	.byte 48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5119:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'s,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5085:
	.blkb 9
	.area idata
	.byte 'R,'e,'s,'e,'r,'v,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5083:
	.blkb 8
	.area idata
	.byte 45,54,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5081:
	.blkb 8
	.area idata
	.byte 45,52,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5079:
	.blkb 8
	.area idata
	.byte 45,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5078:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'c,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5042:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'d,'i,'a,'l,'n,'o,'r,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L5006:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'r,'o,'o,'m,'t,'y,'p,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4970:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'m,'i,'x,'l,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4934:
	.blkb 10
	.area idata
	.byte 'a,'c,51,95,'l,'f,'e,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4898:
	.blkb 12
	.area idata
	.byte 'a,'c,51,95,'d,'s,'u,'r,'m,'o,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4862:
	.blkb 11
	.area idata
	.byte 'a,'c,51,95,'a,'c,'m,'o,'d,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4826:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'d,'a,'t,'a,'r,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4790:
	.blkb 11
	.area idata
	.byte 'P,'r,'o,'g,'r,'a,'m,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4723:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4678:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4655:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4632:
	.blkb 8
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4609:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4586:
	.blkb 9
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4550:
	.blkb 14
	.area idata
	.byte 'O,'r,'i,'g,'i,'n,'a,'t,'o,'r,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4514:
	.blkb 12
	.area idata
	.byte 'R,'e,'v,'i,'s,'i,'o,'n,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4477:
	.blkb 3
	.area idata
	.byte 51,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4475:
	.blkb 6
	.area idata
	.byte 50,57,46,57,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4474:
	.blkb 11
	.area idata
	.byte 'F,'r,'a,'m,'e,32,'R,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4437:
	.blkb 11
	.area idata
	.byte 55,46,49,32,'S,'c,'r,'e,'e,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4432:
	.blkb 4
	.area idata
	.byte 55,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4427:
	.blkb 4
	.area idata
	.byte 52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4422:
	.blkb 6
	.area idata
	.byte 50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4417:
	.blkb 4
	.area idata
	.byte 50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4412:
	.blkb 2
	.area idata
	.byte 52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4407:
	.blkb 4
	.area idata
	.byte 53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4402:
	.blkb 6
	.area idata
	.byte 50,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4397:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4392:
	.blkb 4
	.area idata
	.byte 51,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4387:
	.blkb 6
	.area idata
	.byte 52,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4382:
	.blkb 4
	.area idata
	.byte 52,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4377:
	.blkb 4
	.area idata
	.byte 53,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4372:
	.blkb 4
	.area idata
	.byte 56,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4367:
	.blkb 6
	.area idata
	.byte 50,43,53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4362:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4357:
	.blkb 8
	.area idata
	.byte 51,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4352:
	.blkb 4
	.area idata
	.byte 52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4347:
	.blkb 6
	.area idata
	.byte 52,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4342:
	.blkb 8
	.area idata
	.byte 52,43,50,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4337:
	.blkb 6
	.area idata
	.byte 52,43,50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4332:
	.blkb 4
	.area idata
	.byte 52,43,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4327:
	.blkb 8
	.area idata
	.byte 53,46,49,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4325:
	.blkb 6
	.area idata
	.byte 53,46,49,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4324:
	.blkb 14
	.area idata
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4312:
	.blkb 23
	.area idata
	.byte 'E,'E,'P,'P,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4289:
	.blkb 15
	.area idata
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4253:
	.blkb 17
	.area idata
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4216:
	.blkb 9
	.area idata
	.byte 'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4214:
	.blkb 13
	.area idata
	.byte 'N,'o,'t,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4213:
	.blkb 5
	.area idata
	.byte 'V,'A,'N,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4167:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4130:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'A,'C,51
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4125:
	.blkb 15
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4120:
	.blkb 11
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'P,'C,'M,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4118:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4081:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4076:
	.blkb 11
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4071:
	.blkb 14
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4066:
	.blkb 15
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4061:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4056:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4051:
	.blkb 7
	.area idata
	.byte 'S,'D,32,54,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4046:
	.blkb 7
	.area idata
	.byte 'S,'D,32,53,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4044:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4043:
	.blkb 4
	.area idata
	.byte 'S,'D,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4020:
	.blkb 5
	.area idata
	.byte 'N,'a,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L4008:
	.blkb 50
	.area idata
	.byte 'M,'D,45,'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'o,'r,32
	.byte 'w,47,32,'V,'A,'N,'C,32,'D,'e,'t,'e,'c,'t,'i,'o
	.byte 'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3985:
	.blkb 13
	.area idata
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3970:
	.blkb 5
	.area idata
	.byte 49,46,48,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3947:
	.blkb 8
	.area idata
	.byte 'P,'r,'o,'d,'u,'c,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3935:
	.blkb 8
	.area idata
	.byte 'M,54,50,48,53,'C,'R,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3912:
	.blkb 9
	.area idata
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3900:
	.blkb 18
	.area idata
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3877:
	.blkb 8
	.area idata
	.byte 'W,'e,'b,'s,'i,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
L3865:
	.blkb 18
	.area idata
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard1.c
; }
; /******************************************************************************/
; 
; 							
