	.module Dashboard2.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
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
	.byte 6,3
	.byte 6,5
	.byte 6,2
	.byte 6,18
	.byte 6,19
	.byte 6,4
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
	.byte 7,3
	.byte 7,5
	.byte 7,2
	.byte 7,18
	.byte 7,19
	.byte 7,4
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
	.byte 8,3
	.byte 8,5
	.byte 8,2
	.byte 8,18
	.byte 8,19
	.byte 8,4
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
	.byte 9,3
	.byte 9,5
	.byte 9,2
	.byte 9,18
	.byte 9,19
	.byte 9,4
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
	.byte 0,32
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
	.byte 2,15
	.byte 2,22
	.byte 2,20
	.byte 2,14
	.byte 2,21
	.byte 2,16
	.byte 5,4
	.byte 6,2
	.byte 6,3
	.byte 6,5
	.byte 6,17
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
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
	.byte 6,1
	.byte 6,4
	.byte 6,6
	.byte 6,7
	.byte 6,20
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[138:138]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e line_number_LSB _line_number_LSB c
_pline_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e pline_number_MSB _pline_number_MSB c
_pline_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e aes_lock2 _aes_lock2 c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e psdi_format _psdi_format c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e audio2 _audio2 c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbsym e frame_tx _frame_tx c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 310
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
; 	  	   					  		   		 	       0x05, 0x04, 6,1, 6,3, 6,5, 6,2, 6,0x12, 6,0x13, 6,4, 6, 0x11, 6, 6, 6, 7, 6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	   5,    5,    7,1, 7,3, 7,5, 7,2, 7,0x12, 7,0x13, 7,4, 7, 0x11, 7, 6, 7, 7, 7, 0x14, 7, 0x15, 7, 0x16, 7, 0x17, 7, 0x18, 7, 0x19, 7, 0x1A, 7, 0x1B,
; 													   5,    8,    8,1, 8,3, 8,5, 8,2, 8,0x12, 8,0x13, 8,4, 8, 0x11, 8, 6, 8, 7, 8, 0x14, 8, 0x15, 8, 0x16, 8, 0x17, 8, 0x18, 8, 0x19, 8, 0x1A, 8, 0x1B,
; 													   5,	 9,	   9,1, 9,3, 9,5, 9,2, 9,0x12, 9,0x13, 9,4, 9, 0x11, 9, 6, 9, 7, 9, 0x14, 9, 0x15, 9, 0x16, 9, 0x17, 9, 0x18, 9, 0x19, 9, 0x1A, 9, 0x1B,
; 													   
; 													   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; 
; 
; #ifndef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 32, 
; 	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 	  	   	  //5
; 							
; 							5, 2, 5,3, 5,6,   					  //8
; 							
; 							0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 
; 							//0x02, 0x0D,	
; 							0x02, 0x0F,	2, 0x16,	  //14
; 							
; 							0x02, 0x14, 0x02, 0x0E,
; 							2,    0x15, 2,    0x10,	   			  //18
; 							
; 							5, 4, 
; 							6, 2,       6, 3, 6, 5,  
; 							6, 0x11, 	6, 0x15, 6, 0x16,  
; 							6, 0x17, 6, 0x18, 6, 0x19,  
; 							6, 0x1A, 6, 0x1B,	  		   //+14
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
; 							6, 1, 6, 4,6, 6,   6, 7, 6, 0x14, 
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
	.dbline 311
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X16
	xjmp L5
X16:
X0:
	.dbline 311
	.dbline 312
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L7
X1:
	.dbline 312
	.dbline 313
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 314
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 315
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 317
; 	   //signal_status_change = YES;
; 	   }
	xjmp L8
L7:
	.dbline 318
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L9
X2:
	.dbline 318
	.dbline 319
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 320
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 321
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 323
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 324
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
	.dbline 324
	.dbline 325
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 326
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 327
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 328
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 329
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 330
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 331
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 332
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 333
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 334
; 	   } 
	xjmp L12
L11:
	.dbline 335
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
	.dbline 335
	.dbline 336
; 	   parameter_refresh = LINE_NUMBER;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 337
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 338
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 339
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 340
; 	   } 
	xjmp L20
L19:
	.dbline 341
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L22
X12:
	.dbline 341
	.dbline 342
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 343
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 344
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 345
; 	   }
	xjmp L23
L22:
	.dbline 408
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
	.dbline 408
	.dbline 409
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brlo L26
X15:
	.dbline 410
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L27
L26:
	.dbline 412
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L27:
	.dbline 413
; 	   }
L24:
L23:
L20:
L12:
L10:
L8:
	.dbline 414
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
	.dbline 421
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 463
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
	.dbline 464
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 465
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
	.dbline 467
; 
;    WDR();
	wdr
	.dbline 469
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 470
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 471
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
	.dbline 473
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,182
	.dbline 474
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 475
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
	.dbline 497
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
	ldi R20,138
	.dbline 498
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 499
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
	.dbline 501
;    
;    WDR();
	wdr
	.dbline 509
;    
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;    
;    WDR();
	wdr
	.dbline 515
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 632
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
	.dbline 633
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 634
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
	.dbline 636
; 
;    temp = sizeof(Response52_Message);
	ldi R20,10
	.dbline 637
;    Response52.length = temp;
	mov R2,R20
	clr R3
	sts _Response52+1,R3
	sts _Response52,R2
	.dbline 638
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
	.dbline 640
; 
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 641
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 642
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
	.dbline 644
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 645
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 646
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
	.dbline 648
; 
;    temp = sizeof(Response55_Message);
	.dbline 649
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 650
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
	.dbline 652
; 
;    temp = sizeof(Response56_Message);
	.dbline 653
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 654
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
	.dbline 656
; 
;    temp = sizeof(Response57_Message);
	.dbline 657
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 658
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
	.dbline 660
; 
;    temp = sizeof(Response58_Message);
	.dbline 661
;    Response58.length = temp;
	mov R2,R20
	clr R3
	sts _Response58+1,R3
	sts _Response58,R2
	.dbline 662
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
	.dbline 664
; 
;    temp = sizeof(Response59_Message);
	.dbline 665
;    Response59.length = temp;
	mov R2,R20
	clr R3
	sts _Response59+1,R3
	sts _Response59,R2
	.dbline 666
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
	.dbline 671
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 672
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X51
	xjmp L43
X51:
X17:
	.dbline 672
	.dbline 673
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 674
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L45
X18:
	lds R2,_start_parameter_dump
	tst R2
	brne L45
X19:
	.dbline 674
	.dbline 676
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 677
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 679
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 680
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 681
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
	.dbline 683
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
	.dbline 686
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 687
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 688
; 	   	  }
	xjmp L44
L45:
	.dbline 689
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X52
	xjmp L48
X52:
X20:
	.dbline 689
	.dbline 690
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 691
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 693
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 694
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X53
	xjmp L50
X53:
X21:
	.dbline 694
	.dbline 695
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 697
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 698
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
	.dbline 700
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
	.dbline 701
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
	.dbline 703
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
	.dbline 705
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L59
X22:
	.dbline 705
	.dbline 706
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
	.dbline 707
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
	.dbline 708
; 			   	  	 }
	xjmp L51
L59:
	.dbline 709
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L65
X23:
	.dbline 709
	.dbline 710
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
	.dbline 711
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
	.dbline 712
; 			   	  	   }
	xjmp L51
L65:
	.dbline 713
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L71
X24:
	.dbline 713
	.dbline 714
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
	.dbline 715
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
	.dbline 716
; 			   	  	   }
	xjmp L51
L71:
	.dbline 717
; 			   	  else{
	.dbline 718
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
	.dbline 719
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
	.dbline 720
; 			   	  	   }
	.dbline 721
; 			   }
	xjmp L51
L50:
	.dbline 723
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X54
	xjmp L81
X54:
X25:
	.dbline 723
	.dbline 724
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 725
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 726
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
	.dbline 728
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
	.dbline 729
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
	.dbline 731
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
	.dbline 733
; 		 	   // value
; 		 	   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L90
X26:
	.dbline 733
	.dbline 734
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
	.dbline 735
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
	.dbline 736
; 			   	  	 }
	xjmp L82
L90:
	.dbline 737
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L96
X27:
	.dbline 737
	.dbline 738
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
	.dbline 739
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
	.dbline 740
; 			   	  	   }
	xjmp L82
L96:
	.dbline 741
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L102
X28:
	.dbline 741
	.dbline 742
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
	.dbline 743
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
	.dbline 744
; 			   	  	   }
	xjmp L82
L102:
	.dbline 745
; 			   	  else{
	.dbline 746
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
	.dbline 747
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
	.dbline 748
; 			   	  	   }
	.dbline 749
; 			   }
	xjmp L82
L81:
	.dbline 939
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
	.dbline 939
	.dbline 940
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 941
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 942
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
	.dbline 944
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
	.dbline 945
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
	.dbline 947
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
	.dbline 949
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
	.dbline 950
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
	.dbline 951
; 			   }
	xjmp L113
L112:
	.dbline 952
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X56
	xjmp L125
X56:
X30:
	.dbline 952
	.dbline 953
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 954
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 955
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
	.dbline 957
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
	.dbline 958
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
	.dbline 960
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
	.dbline 962
; 		 	   // value
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L134
X31:
	.dbline 962
	.dbline 963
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
	.dbline 964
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
	.dbline 965
; 			   	  }
	xjmp L126
L134:
	.dbline 966
; 			   else{ 
	.dbline 967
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
	.dbline 968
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
	.dbline 969
; 			   	  }
	.dbline 970
; 			   }
	xjmp L126
L125:
	.dbline 972
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X57
	xjmp L144
X57:
X32:
	.dbline 972
	.dbline 973
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 974
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 975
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
	.dbline 977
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
	.dbline 978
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
	.dbline 980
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
	.dbline 982
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L153
X33:
	.dbline 982
	.dbline 984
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
	.dbline 985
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
	.dbline 991
; 				  	/* }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L145
L153:
	.dbline 992
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X58
	xjmp L159
X58:
X34:
	.dbline 992
	.dbline 998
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
	.dbline 998
	.dbline 999
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L163
X36:
	.dbline 999
	.dbline 1000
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
	.dbline 1001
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
	.dbline 1002
; 				  	 	}
	xjmp L145
L163:
	.dbline 1003
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L169
X37:
	lds R2,_lock60_5994
	tst R2
	brne L169
X38:
	.dbline 1003
	.dbline 1004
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
	.dbline 1005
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
	.dbline 1006
; 				  	 	  }
	xjmp L145
L169:
	.dbline 1007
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
	.dbline 1007
	.dbline 1008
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
	.dbline 1009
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
	.dbline 1010
; 				  	 	  }
	.dbline 1011
; 			   	  	 }
	xjmp L145
L161:
	.dbline 1012
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X62
	xjmp L181
X62:
X41:
	.dbline 1012
	.dbline 1013
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L183
X42:
	lds R2,_lock60_5994
	tst R2
	brne L183
X43:
	.dbline 1013
	.dbline 1014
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
	.dbline 1015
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
	.dbline 1016
; 				  	 	}
	xjmp L145
L183:
	.dbline 1017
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
	.dbline 1017
	.dbline 1018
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
	.dbline 1019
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
	.dbline 1020
; 				  	 	}
	.dbline 1021
; 			   	  	 }
	xjmp L145
L181:
	.dbline 1022
; 				  else{
	.dbline 1023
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
	.dbline 1024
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
	.dbline 1025
; 				  	 }	
	.dbline 1027
; 				  //}
; 				  }
	xjmp L145
L159:
	.dbline 1028
; 			   else{
	.dbline 1030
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
	.dbline 1031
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
	.dbline 1037
; 				 /* 	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 1038
; 			   }
	xjmp L145
L144:
	.dbline 1039
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X65
	xjmp L203
X65:
X46:
	.dbline 1039
	.dbline 1040
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1041
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1042
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1043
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
	.dbline 1045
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
	.dbline 1046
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
	.dbline 1048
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
	.dbline 1050
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L212
X47:
	.dbline 1050
	.dbline 1051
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
	.dbline 1052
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
	.dbline 1053
; 			   	 	}
	xjmp L213
L212:
	.dbline 1054
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L218
X48:
	.dbline 1054
	.dbline 1055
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
	.dbline 1056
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
	.dbline 1057
; 			   	 	}
	xjmp L219
L218:
	.dbline 1058
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L224
X49:
	.dbline 1058
	.dbline 1059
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
	.dbline 1060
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
	.dbline 1061
; 			   	 	}
	xjmp L225
L224:
	.dbline 1062
; 				 else{
	.dbline 1063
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
	.dbline 1064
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
	.dbline 1065
; 			   	 	}
L225:
L219:
L213:
	.dbline 1066
; 			     }
L203:
L145:
L126:
L113:
L82:
L51:
	.dbline 1068
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1069
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1071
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
	.dbline 1073
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1074
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1077
; 	   
; 	   		
; 			}
	xjmp L44
L48:
	.dbline 1078
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L44
X50:
	.dbline 1078
	.dbline 1079
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1081
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1082
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1084
; 	   
; 			}
	.dbline 1086
; 	   
; 	}
	xjmp L44
L43:
	.dbline 1087
;  else{
	.dbline 1088
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1089
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1090
; 	 }
L44:
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L3782:
	.word `L3773
	.word `L237
	.word `L240
	.word `L247
	.word `L255
	.word `L237
	.word `L1137
	.word `L3550
	.word `L237
	.word `L237
	.word `L237
	.word `L237
	.word `L237
	.word `L3679
	.word `L3697
	.word `L3721
	.word `L3753
	.word `L237
	.word `L237
	.word `L3775
	.word `L3777
	.word `L3779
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
	.dbline 1094
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1098
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1099
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X742
	xjmp L237
X742:
X66:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X743
	xjmp L237
X743:
X67:
	ldi R24,<L3782
	ldi R25,>L3782
	movw R30,R20
	subi R30,67
	sbci R31,0
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X68:
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
	.dbline 1099
L240:
	.dbline 1101
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1102
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1103
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1104
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1107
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
	.dbline 1109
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
	.dbline 1110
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
	.dbline 1113
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L238
L247:
	.dbline 1115
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1117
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
	.dbline 1117
	.dbline 1118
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
	.dbline 1119
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1120
; 			}
	xjmp L238
L248:
	.dbline 1121
; 		 else{
	.dbline 1123
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1124
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1126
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
	.dbline 1127
; 		 	 }
	.dbline 1128
; 		 break;
	xjmp L238
L255:
	.dbline 1130
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1131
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
	breq X744
	xjmp L256
X744:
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
	.dbline 1131
	.dbline 1132
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L262
X73:
	.dbline 1132
	.dbline 1133
; 			   MESSAGE_CREATOR_PARAMETER_22();
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 1134
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1135
; 			   }
L262:
	.dbline 1137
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
	.dbline 1138
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1139
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X745
	xjmp L238
X745:
X74:
	.dbline 1140
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1141
; 		 	}
	xjmp L238
L256:
	.dbline 1142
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
	breq X746
	xjmp L266
X746:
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
	.dbline 1142
	.dbline 1143
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L272
X77:
	.dbline 1143
	.dbline 1144
; 			   MESSAGE_CREATOR_PARAMETER_23();
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 1145
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1146
; 			   }
L272:
	.dbline 1148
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
	.dbline 1149
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1150
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X747
	xjmp L238
X747:
X78:
	.dbline 1151
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1152
; 		 	}
	xjmp L238
L266:
	.dbline 1153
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
	breq X748
	xjmp L276
X748:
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
	.dbline 1153
	.dbline 1154
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L282
X81:
	.dbline 1154
	.dbline 1155
; 			   MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 1156
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1157
; 			   }
L282:
	.dbline 1159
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
	.dbline 1160
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1161
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X749
	xjmp L238
X749:
X82:
	.dbline 1162
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1163
; 		 	}
	xjmp L238
L276:
	.dbline 1164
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
	breq X750
	xjmp L286
X750:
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
	.dbline 1164
	.dbline 1165
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L292
X85:
	.dbline 1165
	.dbline 1166
; 			   MESSAGE_CREATOR_PARAMETER_210();
	xcall _MESSAGE_CREATOR_PARAMETER_210
	.dbline 1167
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1168
; 			   }
L292:
	.dbline 1170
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
	.dbline 1171
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1172
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X751
	xjmp L238
X751:
X86:
	.dbline 1173
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1174
; 		 	}
	xjmp L238
L286:
	.dbline 1175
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
	breq X752
	xjmp L296
X752:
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
	.dbline 1175
	.dbline 1176
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L302
X89:
	.dbline 1176
	.dbline 1177
; 			   MESSAGE_CREATOR_PARAMETER_214();
	xcall _MESSAGE_CREATOR_PARAMETER_214
	.dbline 1178
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1179
; 			   }
L302:
	.dbline 1181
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
	.dbline 1182
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1183
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X753
	xjmp L238
X753:
X90:
	.dbline 1184
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1185
; 		 	}
	xjmp L238
L296:
	.dbline 1187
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
	breq X754
	xjmp L306
X754:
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
	.dbline 1187
	.dbline 1188
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L312
X93:
	.dbline 1188
	.dbline 1189
; 			   MESSAGE_CREATOR_PARAMETER_215();
	xcall _MESSAGE_CREATOR_PARAMETER_215
	.dbline 1190
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1191
; 			   }
L312:
	.dbline 1193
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
	.dbline 1194
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1195
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X755
	xjmp L238
X755:
X94:
	.dbline 1196
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1197
; 		 	}
	xjmp L238
L306:
	.dbline 1198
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
	breq X756
	xjmp L316
X756:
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
	.dbline 1198
	.dbline 1199
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L322
X97:
	.dbline 1199
	.dbline 1200
; 			  	 MESSAGE_CREATOR_PARAMETER_216();
	xcall _MESSAGE_CREATOR_PARAMETER_216
	.dbline 1201
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1202
; 				 }
L322:
	.dbline 1204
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
	.dbline 1205
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1207
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X757
	xjmp L238
X757:
X98:
	.dbline 1208
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1209
; 		 	  }
	xjmp L238
L316:
	.dbline 1262
; ///6		 
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(6,1);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(7,1);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(8,1);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(9,1);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }
; */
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
	breq X758
	xjmp L326
X758:
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L326
X100:
	.dbline 1262
	.dbline 1263
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L332
X101:
	.dbline 1263
	.dbline 1264
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1265
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1266
; 				 }
L332:
	.dbline 1268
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
	.dbline 1269
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1271
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X759
	xjmp L238
X759:
X102:
	.dbline 1272
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1273
; 		 	}
	xjmp L238
L326:
	.dbline 1274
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
	breq X760
	xjmp L336
X760:
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L336
X104:
	.dbline 1274
	.dbline 1275
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L342
X105:
	.dbline 1275
	.dbline 1276
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(7,2);
	ldi R18,2
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1277
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1278
; 				 }
L342:
	.dbline 1280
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
	.dbline 1281
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1283
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X761
	xjmp L238
X761:
X106:
	.dbline 1284
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1285
; 		 	}
	xjmp L238
L336:
	.dbline 1286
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
	breq X762
	xjmp L346
X762:
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L346
X108:
	.dbline 1286
	.dbline 1287
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L352
X109:
	.dbline 1287
	.dbline 1288
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(8,2);
	ldi R18,2
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1289
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1290
; 				 }
L352:
	.dbline 1292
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
	.dbline 1293
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1295
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X763
	xjmp L238
X763:
X110:
	.dbline 1296
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1297
; 		 	}
	xjmp L238
L346:
	.dbline 1298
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
	breq X764
	xjmp L356
X764:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L356
X112:
	.dbline 1298
	.dbline 1299
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L362
X113:
	.dbline 1299
	.dbline 1300
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(9,2);
	ldi R18,2
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1301
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1302
; 				 }
L362:
	.dbline 1304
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
	.dbline 1305
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1307
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X765
	xjmp L238
X765:
X114:
	.dbline 1308
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1309
; 		 	}
	xjmp L238
L356:
	.dbline 1311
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
	breq X766
	xjmp L366
X766:
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L366
X116:
	.dbline 1311
	.dbline 1312
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L372
X117:
	.dbline 1312
	.dbline 1313
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1314
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1315
; 				 }
L372:
	.dbline 1317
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
	.dbline 1318
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1320
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X767
	xjmp L238
X767:
X118:
	.dbline 1321
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1322
; 		 	}
	xjmp L238
L366:
	.dbline 1323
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
	breq X768
	xjmp L376
X768:
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L376
X120:
	.dbline 1323
	.dbline 1324
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L382
X121:
	.dbline 1324
	.dbline 1325
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(7,3);
	ldi R18,3
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1326
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1327
; 				 }
L382:
	.dbline 1329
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
	.dbline 1330
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1332
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X769
	xjmp L238
X769:
X122:
	.dbline 1333
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1334
; 		 	}
	xjmp L238
L376:
	.dbline 1335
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
	breq X770
	xjmp L386
X770:
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L386
X124:
	.dbline 1335
	.dbline 1336
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L392
X125:
	.dbline 1336
	.dbline 1337
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(8,3);
	ldi R18,3
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1338
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1339
; 				 }
L392:
	.dbline 1341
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
	.dbline 1342
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1344
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X771
	xjmp L238
X771:
X126:
	.dbline 1345
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1346
; 		 	}
	xjmp L238
L386:
	.dbline 1347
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
	breq X772
	xjmp L396
X772:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L396
X128:
	.dbline 1347
	.dbline 1348
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L402
X129:
	.dbline 1348
	.dbline 1349
; 			  	 MESSAGE_CREATOR_PARAMETER_63_73(9,3);
	ldi R18,3
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_63_73
	.dbline 1350
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1351
; 				 }
L402:
	.dbline 1353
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
	.dbline 1354
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1356
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X773
	xjmp L238
X773:
X130:
	.dbline 1357
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1358
; 		 	}
	xjmp L238
L396:
	.dbline 1411
; /*		 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(6,4);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(7,4);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(8,4);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_64_74(9,4);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; */ 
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
	breq X774
	xjmp L406
X774:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L406
X132:
	.dbline 1411
	.dbline 1412
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L412
X133:
	.dbline 1412
	.dbline 1413
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1414
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1415
; 				 }
L412:
	.dbline 1417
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
	.dbline 1418
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1420
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X775
	xjmp L238
X775:
X134:
	.dbline 1421
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1422
; 		 	}
	xjmp L238
L406:
	.dbline 1423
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
	breq X776
	xjmp L416
X776:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L416
X136:
	.dbline 1423
	.dbline 1424
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L422
X137:
	.dbline 1424
	.dbline 1425
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(7,5);
	ldi R18,5
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1426
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1427
; 				 }
L422:
	.dbline 1429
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
	.dbline 1430
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1432
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X777
	xjmp L238
X777:
X138:
	.dbline 1433
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1434
; 		 	}
	xjmp L238
L416:
	.dbline 1435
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
	breq X778
	xjmp L426
X778:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L426
X140:
	.dbline 1435
	.dbline 1436
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L432
X141:
	.dbline 1436
	.dbline 1437
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(8,5);
	ldi R18,5
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1438
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1439
; 				 }
L432:
	.dbline 1441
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
	.dbline 1442
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1444
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X779
	xjmp L238
X779:
X142:
	.dbline 1445
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1446
; 		 	}
	xjmp L238
L426:
	.dbline 1447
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
	breq X780
	xjmp L436
X780:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L436
X144:
	.dbline 1447
	.dbline 1448
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L442
X145:
	.dbline 1448
	.dbline 1449
; 			  	 MESSAGE_CREATOR_PARAMETER_65_75(9,5);
	ldi R18,5
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_65_75
	.dbline 1450
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1451
; 				 }
L442:
	.dbline 1453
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
	.dbline 1454
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1456
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X781
	xjmp L238
X781:
X146:
	.dbline 1457
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1458
; 		 	}
	xjmp L238
L436:
	.dbline 1460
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
	breq X782
	xjmp L446
X782:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L446
X148:
	.dbline 1460
	.dbline 1461
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L452
X149:
	.dbline 1461
	.dbline 1462
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1463
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1464
; 				 }
L452:
	.dbline 1466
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
	.dbline 1467
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1469
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X783
	xjmp L238
X783:
X150:
	.dbline 1470
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1471
; 		 	}
	xjmp L238
L446:
	.dbline 1472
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
	breq X784
	xjmp L456
X784:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L456
X152:
	.dbline 1472
	.dbline 1473
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L462
X153:
	.dbline 1473
	.dbline 1474
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(7,6);
	ldi R18,6
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1475
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1476
; 				 }
L462:
	.dbline 1478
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
	.dbline 1479
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1481
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X785
	xjmp L238
X785:
X154:
	.dbline 1482
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1483
; 		 	}
	xjmp L238
L456:
	.dbline 1485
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
	breq X786
	xjmp L466
X786:
X155:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L466
X156:
	.dbline 1485
	.dbline 1486
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L472
X157:
	.dbline 1486
	.dbline 1487
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(8,6);
	ldi R18,6
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1488
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1489
; 				 }
L472:
	.dbline 1491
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
	.dbline 1492
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1494
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X787
	xjmp L238
X787:
X158:
	.dbline 1495
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1496
; 		 	}
	xjmp L238
L466:
	.dbline 1497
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
	breq X788
	xjmp L476
X788:
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L476
X160:
	.dbline 1497
	.dbline 1498
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L482
X161:
	.dbline 1498
	.dbline 1499
; 			  	 MESSAGE_CREATOR_PARAMETER_66_76(9,6);
	ldi R18,6
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_66_76
	.dbline 1500
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1501
; 				 }
L482:
	.dbline 1503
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
	.dbline 1504
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1506
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X789
	xjmp L238
X789:
X162:
	.dbline 1507
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1508
; 		 	}
	xjmp L238
L476:
	.dbline 1511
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
	breq X790
	xjmp L486
X790:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L486
X164:
	.dbline 1511
	.dbline 1512
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L492
X165:
	.dbline 1512
	.dbline 1513
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1514
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1515
; 				 }
L492:
	.dbline 1517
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
	.dbline 1518
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1520
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X791
	xjmp L238
X791:
X166:
	.dbline 1521
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1522
; 		 	}
	xjmp L238
L486:
	.dbline 1523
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
	breq X792
	xjmp L496
X792:
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L496
X168:
	.dbline 1523
	.dbline 1524
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L502
X169:
	.dbline 1524
	.dbline 1525
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(7,7);
	ldi R18,7
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1526
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1527
; 				 }
L502:
	.dbline 1529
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
	.dbline 1530
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1532
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X793
	xjmp L238
X793:
X170:
	.dbline 1533
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1534
; 		 	}
	xjmp L238
L496:
	.dbline 1535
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
	breq X794
	xjmp L506
X794:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L506
X172:
	.dbline 1535
	.dbline 1536
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L512
X173:
	.dbline 1536
	.dbline 1537
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(8,7);
	ldi R18,7
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1538
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1539
; 				 }
L512:
	.dbline 1541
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
	.dbline 1542
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1544
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X795
	xjmp L238
X795:
X174:
	.dbline 1545
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1546
; 		 	}
	xjmp L238
L506:
	.dbline 1547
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
	breq X796
	xjmp L516
X796:
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L516
X176:
	.dbline 1547
	.dbline 1548
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L522
X177:
	.dbline 1548
	.dbline 1549
; 			  	 MESSAGE_CREATOR_PARAMETER_67_77(9,7);
	ldi R18,7
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_67_77
	.dbline 1550
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1551
; 				 }
L522:
	.dbline 1553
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
	.dbline 1554
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1556
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X797
	xjmp L238
X797:
X178:
	.dbline 1557
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1558
; 		 	}
	xjmp L238
L516:
	.dbline 1560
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
	breq X798
	xjmp L526
X798:
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L526
X180:
	.dbline 1560
	.dbline 1561
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L532
X181:
	.dbline 1561
	.dbline 1562
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(6,0x11);
	ldi R18,17
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1563
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1564
; 				 }
L532:
	.dbline 1566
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
	.dbline 1567
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1569
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X799
	xjmp L238
X799:
X182:
	.dbline 1570
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1571
; 		 	}
	xjmp L238
L526:
	.dbline 1572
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
	breq X800
	xjmp L536
X800:
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L536
X184:
	.dbline 1572
	.dbline 1573
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L542
X185:
	.dbline 1573
	.dbline 1574
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(7,0x11);
	ldi R18,17
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1575
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1576
; 				 }
L542:
	.dbline 1578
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
	.dbline 1579
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1581
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X801
	xjmp L238
X801:
X186:
	.dbline 1582
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1583
; 		 	}
	xjmp L238
L536:
	.dbline 1584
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
	breq X802
	xjmp L546
X802:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L546
X188:
	.dbline 1584
	.dbline 1585
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L552
X189:
	.dbline 1585
	.dbline 1586
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(8,0x11);
	ldi R18,17
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1587
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1588
; 				 }
L552:
	.dbline 1590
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
	.dbline 1591
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1593
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X803
	xjmp L238
X803:
X190:
	.dbline 1594
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1595
; 		 	}
	xjmp L238
L546:
	.dbline 1596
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
	breq X804
	xjmp L556
X804:
X191:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L556
X192:
	.dbline 1596
	.dbline 1597
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L562
X193:
	.dbline 1597
	.dbline 1598
; 			  	 MESSAGE_CREATOR_PARAMETER_611_711(9,0x11);
	ldi R18,17
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_611_711
	.dbline 1599
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1600
; 				 }
L562:
	.dbline 1602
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
	.dbline 1603
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1605
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X805
	xjmp L238
X805:
X194:
	.dbline 1606
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1607
; 		 	}
	xjmp L238
L556:
	.dbline 1609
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
	breq X806
	xjmp L566
X806:
X195:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L566
X196:
	.dbline 1609
	.dbline 1610
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L572
X197:
	.dbline 1610
	.dbline 1611
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(6,0x12);
	ldi R18,18
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1612
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1613
; 				 }
L572:
	.dbline 1615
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
	.dbline 1616
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1618
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X807
	xjmp L238
X807:
X198:
	.dbline 1619
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1620
; 		 	}
	xjmp L238
L566:
	.dbline 1621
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
	breq X808
	xjmp L576
X808:
X199:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L576
X200:
	.dbline 1621
	.dbline 1622
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L582
X201:
	.dbline 1622
	.dbline 1623
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(7,0x12);
	ldi R18,18
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1624
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1625
; 				 }
L582:
	.dbline 1627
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
	.dbline 1628
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1630
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X809
	xjmp L238
X809:
X202:
	.dbline 1631
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1632
; 		 	}
	xjmp L238
L576:
	.dbline 1633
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
	breq X810
	xjmp L586
X810:
X203:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L586
X204:
	.dbline 1633
	.dbline 1634
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L592
X205:
	.dbline 1634
	.dbline 1635
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(8,0x12);
	ldi R18,18
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1636
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1637
; 				 }
L592:
	.dbline 1639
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
	.dbline 1640
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1642
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X811
	xjmp L238
X811:
X206:
	.dbline 1643
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1644
; 		 	}
	xjmp L238
L586:
	.dbline 1645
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
	breq X812
	xjmp L596
X812:
X207:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L596
X208:
	.dbline 1645
	.dbline 1646
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L602
X209:
	.dbline 1646
	.dbline 1647
; 			  	 MESSAGE_CREATOR_PARAMETER_612_712(9,0x12);
	ldi R18,18
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_612_712
	.dbline 1648
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1649
; 				 }
L602:
	.dbline 1651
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
	.dbline 1652
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1654
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X813
	xjmp L238
X813:
X210:
	.dbline 1655
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1656
; 		 	}
	xjmp L238
L596:
	.dbline 1658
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
	breq X814
	xjmp L606
X814:
X211:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L606
X212:
	.dbline 1658
	.dbline 1659
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L612
X213:
	.dbline 1659
	.dbline 1660
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(6,0x13);
	ldi R18,19
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1661
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1662
; 				 }
L612:
	.dbline 1664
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
	.dbline 1665
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1667
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X815
	xjmp L238
X815:
X214:
	.dbline 1668
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1669
; 		 	}
	xjmp L238
L606:
	.dbline 1670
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
	breq X816
	xjmp L616
X816:
X215:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L616
X216:
	.dbline 1670
	.dbline 1671
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L622
X217:
	.dbline 1671
	.dbline 1672
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(7,0x13);
	ldi R18,19
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1673
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1674
; 				 }
L622:
	.dbline 1676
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
	.dbline 1677
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1679
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X817
	xjmp L238
X817:
X218:
	.dbline 1680
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1681
; 		 	}
	xjmp L238
L616:
	.dbline 1682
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
	breq X818
	xjmp L626
X818:
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L626
X220:
	.dbline 1682
	.dbline 1683
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L632
X221:
	.dbline 1683
	.dbline 1684
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(8,0x13);
	ldi R18,19
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1685
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1686
; 				 }
L632:
	.dbline 1688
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
	.dbline 1689
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1691
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X819
	xjmp L238
X819:
X222:
	.dbline 1692
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1693
; 		 	}
	xjmp L238
L626:
	.dbline 1694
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
	breq X820
	xjmp L636
X820:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L636
X224:
	.dbline 1694
	.dbline 1695
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L642
X225:
	.dbline 1695
	.dbline 1696
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(9,0x13);
	ldi R18,19
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_613_713
	.dbline 1697
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1698
; 				 }
L642:
	.dbline 1700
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
	.dbline 1701
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1703
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X821
	xjmp L238
X821:
X226:
	.dbline 1704
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1705
; 		 	}
	xjmp L238
L636:
	.dbline 1707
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
	breq X822
	xjmp L646
X822:
X227:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L646
X228:
	.dbline 1707
	.dbline 1708
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L652
X229:
	.dbline 1708
	.dbline 1709
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(6,0x14);
	ldi R18,20
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1710
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1711
; 				 }
L652:
	.dbline 1713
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
	.dbline 1714
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1716
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X823
	xjmp L238
X823:
X230:
	.dbline 1717
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1718
; 		 	}
	xjmp L238
L646:
	.dbline 1719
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
	breq X824
	xjmp L656
X824:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L656
X232:
	.dbline 1719
	.dbline 1720
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L662
X233:
	.dbline 1720
	.dbline 1721
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(7,0x14);
	ldi R18,20
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1722
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1723
; 				 }
L662:
	.dbline 1725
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
	.dbline 1726
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1728
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X825
	xjmp L238
X825:
X234:
	.dbline 1729
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1730
; 		 	}
	xjmp L238
L656:
	.dbline 1731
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
	breq X826
	xjmp L666
X826:
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L666
X236:
	.dbline 1731
	.dbline 1732
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L672
X237:
	.dbline 1732
	.dbline 1733
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(8,0x14);
	ldi R18,20
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1734
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1735
; 				 }
L672:
	.dbline 1737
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
	.dbline 1738
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1740
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X827
	xjmp L238
X827:
X238:
	.dbline 1741
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1742
; 		 	}
	xjmp L238
L666:
	.dbline 1743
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
	breq X828
	xjmp L676
X828:
X239:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L676
X240:
	.dbline 1743
	.dbline 1744
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L682
X241:
	.dbline 1744
	.dbline 1745
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(9,0x14);
	ldi R18,20
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_614_714
	.dbline 1746
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1747
; 				 }
L682:
	.dbline 1749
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
	.dbline 1750
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1752
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X829
	xjmp L238
X829:
X242:
	.dbline 1753
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1754
; 		 	}
	xjmp L238
L676:
	.dbline 1756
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
	breq X830
	xjmp L686
X830:
X243:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L686
X244:
	.dbline 1756
	.dbline 1757
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L692
X245:
	.dbline 1757
	.dbline 1758
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
	ldi R18,21
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1759
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1760
; 				 }
L692:
	.dbline 1762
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
	.dbline 1763
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1765
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X831
	xjmp L238
X831:
X246:
	.dbline 1766
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1767
; 		 	}
	xjmp L238
L686:
	.dbline 1768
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
	breq X832
	xjmp L696
X832:
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L696
X248:
	.dbline 1768
	.dbline 1769
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L702
X249:
	.dbline 1769
	.dbline 1770
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(7,0x15);
	ldi R18,21
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1771
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1772
; 				 }
L702:
	.dbline 1774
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
	.dbline 1775
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1777
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X833
	xjmp L238
X833:
X250:
	.dbline 1778
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1779
; 		 	}
	xjmp L238
L696:
	.dbline 1780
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
	breq X834
	xjmp L706
X834:
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L706
X252:
	.dbline 1780
	.dbline 1781
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L712
X253:
	.dbline 1781
	.dbline 1782
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(8,0x15);
	ldi R18,21
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1783
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1784
; 				 }
L712:
	.dbline 1786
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
	.dbline 1787
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1789
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X835
	xjmp L238
X835:
X254:
	.dbline 1790
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1791
; 		 	}
	xjmp L238
L706:
	.dbline 1792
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
	breq X836
	xjmp L716
X836:
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L716
X256:
	.dbline 1792
	.dbline 1793
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L722
X257:
	.dbline 1793
	.dbline 1794
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(9,0x15);
	ldi R18,21
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1795
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1796
; 				 }
L722:
	.dbline 1798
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
	.dbline 1799
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1801
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X837
	xjmp L238
X837:
X258:
	.dbline 1802
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1803
; 		 	}
	xjmp L238
L716:
	.dbline 1806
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
	breq X838
	xjmp L726
X838:
X259:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L726
X260:
	.dbline 1806
	.dbline 1807
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L732
X261:
	.dbline 1807
	.dbline 1808
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(6,0x16);
	ldi R18,22
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1809
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1810
; 				 }
L732:
	.dbline 1812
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
	.dbline 1813
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1815
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X839
	xjmp L238
X839:
X262:
	.dbline 1816
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1817
; 		 	}
	xjmp L238
L726:
	.dbline 1818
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
	breq X840
	xjmp L736
X840:
X263:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L736
X264:
	.dbline 1818
	.dbline 1819
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L742
X265:
	.dbline 1819
	.dbline 1820
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(7,0x16);
	ldi R18,22
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1821
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1822
; 				 }
L742:
	.dbline 1824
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
	.dbline 1825
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1827
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X841
	xjmp L238
X841:
X266:
	.dbline 1828
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1829
; 		 	}
	xjmp L238
L736:
	.dbline 1830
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
	breq X842
	xjmp L746
X842:
X267:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L746
X268:
	.dbline 1830
	.dbline 1831
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L752
X269:
	.dbline 1831
	.dbline 1832
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(8,0x16);
	ldi R18,22
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1833
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1834
; 				 }
L752:
	.dbline 1836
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
	.dbline 1837
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1839
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X843
	xjmp L238
X843:
X270:
	.dbline 1840
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1841
; 		 	}
	xjmp L238
L746:
	.dbline 1842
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
	breq X844
	xjmp L756
X844:
X271:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L756
X272:
	.dbline 1842
	.dbline 1843
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L762
X273:
	.dbline 1843
	.dbline 1844
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(9,0x16);
	ldi R18,22
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_616_716
	.dbline 1845
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1846
; 				 }
L762:
	.dbline 1848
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
	.dbline 1849
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1851
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X845
	xjmp L238
X845:
X274:
	.dbline 1852
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1853
; 		 	}
	xjmp L238
L756:
	.dbline 1856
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
	breq X846
	xjmp L766
X846:
X275:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L766
X276:
	.dbline 1856
	.dbline 1857
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L772
X277:
	.dbline 1857
	.dbline 1858
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(6,0x17);
	ldi R18,23
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1859
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1860
; 				 }
L772:
	.dbline 1862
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
	.dbline 1863
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1865
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X847
	xjmp L238
X847:
X278:
	.dbline 1866
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1867
; 		 	}
	xjmp L238
L766:
	.dbline 1868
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
	breq X848
	xjmp L776
X848:
X279:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L776
X280:
	.dbline 1868
	.dbline 1869
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L782
X281:
	.dbline 1869
	.dbline 1870
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(7,0x17);
	ldi R18,23
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1871
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1872
; 				 }
L782:
	.dbline 1874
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
	.dbline 1875
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1877
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X849
	xjmp L238
X849:
X282:
	.dbline 1878
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1879
; 		 	}
	xjmp L238
L776:
	.dbline 1880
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
	breq X850
	xjmp L786
X850:
X283:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L786
X284:
	.dbline 1880
	.dbline 1881
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L792
X285:
	.dbline 1881
	.dbline 1882
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(8,0x17);
	ldi R18,23
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1883
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1884
; 				 }
L792:
	.dbline 1886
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
	.dbline 1887
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1889
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X851
	xjmp L238
X851:
X286:
	.dbline 1890
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1891
; 		 	}
	xjmp L238
L786:
	.dbline 1892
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
	breq X852
	xjmp L796
X852:
X287:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L796
X288:
	.dbline 1892
	.dbline 1893
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L802
X289:
	.dbline 1893
	.dbline 1894
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(9,0x17);
	ldi R18,23
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_617_717
	.dbline 1895
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1896
; 				 }
L802:
	.dbline 1898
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
	.dbline 1899
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1901
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X853
	xjmp L238
X853:
X290:
	.dbline 1902
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1903
; 		 	}
	xjmp L238
L796:
	.dbline 1905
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
	breq X854
	xjmp L806
X854:
X291:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L806
X292:
	.dbline 1905
	.dbline 1906
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L812
X293:
	.dbline 1906
	.dbline 1907
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(6,0x18);
	ldi R18,24
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1908
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1909
; 				 }
L812:
	.dbline 1911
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
	.dbline 1912
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1914
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X855
	xjmp L238
X855:
X294:
	.dbline 1915
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1916
; 		 	}
	xjmp L238
L806:
	.dbline 1917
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
	breq X856
	xjmp L816
X856:
X295:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L816
X296:
	.dbline 1917
	.dbline 1918
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L822
X297:
	.dbline 1918
	.dbline 1919
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(7,0x18);
	ldi R18,24
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1920
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1921
; 				 }
L822:
	.dbline 1923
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
	.dbline 1924
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1926
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X857
	xjmp L238
X857:
X298:
	.dbline 1927
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1928
; 		 	}
	xjmp L238
L816:
	.dbline 1929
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
	breq X858
	xjmp L826
X858:
X299:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L826
X300:
	.dbline 1929
	.dbline 1930
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L832
X301:
	.dbline 1930
	.dbline 1931
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(8,0x18);
	ldi R18,24
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1932
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1933
; 				 }
L832:
	.dbline 1935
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
	.dbline 1936
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1938
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X859
	xjmp L238
X859:
X302:
	.dbline 1939
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1940
; 		 	}
	xjmp L238
L826:
	.dbline 1941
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
	breq X860
	xjmp L836
X860:
X303:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L836
X304:
	.dbline 1941
	.dbline 1942
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L842
X305:
	.dbline 1942
	.dbline 1943
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(9,0x18);
	ldi R18,24
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_618_718
	.dbline 1944
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1945
; 				 }
L842:
	.dbline 1947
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
	.dbline 1948
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1950
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X861
	xjmp L238
X861:
X306:
	.dbline 1951
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1952
; 		 	}
	xjmp L238
L836:
	.dbline 1954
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
	breq X862
	xjmp L846
X862:
X307:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L846
X308:
	.dbline 1954
	.dbline 1955
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L852
X309:
	.dbline 1955
	.dbline 1956
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(6,0x19);
	ldi R18,25
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1957
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1958
; 				 }
L852:
	.dbline 1960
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
	.dbline 1961
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1963
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X863
	xjmp L238
X863:
X310:
	.dbline 1964
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1965
; 		 	}
	xjmp L238
L846:
	.dbline 1966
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
	breq X864
	xjmp L856
X864:
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L856
X312:
	.dbline 1966
	.dbline 1967
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L862
X313:
	.dbline 1967
	.dbline 1968
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(7,0x19);
	ldi R18,25
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1969
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1970
; 				 }
L862:
	.dbline 1972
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
	.dbline 1973
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1975
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X865
	xjmp L238
X865:
X314:
	.dbline 1976
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1977
; 		 	}
	xjmp L238
L856:
	.dbline 1978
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
	breq X866
	xjmp L866
X866:
X315:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L866
X316:
	.dbline 1978
	.dbline 1979
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L872
X317:
	.dbline 1979
	.dbline 1980
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(8,0x19);
	ldi R18,25
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1981
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1982
; 				 }
L872:
	.dbline 1984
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
	.dbline 1985
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1987
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X867
	xjmp L238
X867:
X318:
	.dbline 1988
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1989
; 		 	}
	xjmp L238
L866:
	.dbline 1990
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
	breq X868
	xjmp L876
X868:
X319:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L876
X320:
	.dbline 1990
	.dbline 1991
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L882
X321:
	.dbline 1991
	.dbline 1992
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(9,0x19);
	ldi R18,25
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_619_719
	.dbline 1993
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1994
; 				 }
L882:
	.dbline 1996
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
	.dbline 1997
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1999
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X869
	xjmp L238
X869:
X322:
	.dbline 2000
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2001
; 		 	}
	xjmp L238
L876:
	.dbline 2003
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
	breq X870
	xjmp L886
X870:
X323:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L886
X324:
	.dbline 2003
	.dbline 2004
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L892
X325:
	.dbline 2004
	.dbline 2005
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(6,0x1A);
	ldi R18,26
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2006
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2007
; 				 }
L892:
	.dbline 2009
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
	.dbline 2010
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2012
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X871
	xjmp L238
X871:
X326:
	.dbline 2013
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2014
; 		 	}
	xjmp L238
L886:
	.dbline 2015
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
	breq X872
	xjmp L896
X872:
X327:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L896
X328:
	.dbline 2015
	.dbline 2016
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L902
X329:
	.dbline 2016
	.dbline 2017
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(7,0x1A);
	ldi R18,26
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2018
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2019
; 				 }
L902:
	.dbline 2021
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
	.dbline 2022
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2024
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X873
	xjmp L238
X873:
X330:
	.dbline 2025
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2026
; 		 	}
	xjmp L238
L896:
	.dbline 2028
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
	breq X874
	xjmp L906
X874:
X331:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L906
X332:
	.dbline 2028
	.dbline 2029
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L912
X333:
	.dbline 2029
	.dbline 2030
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(8,0x1A);
	ldi R18,26
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2031
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2032
; 				 }
L912:
	.dbline 2034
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
	.dbline 2035
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2037
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X875
	xjmp L238
X875:
X334:
	.dbline 2038
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2039
; 		 	}
	xjmp L238
L906:
	.dbline 2040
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
	breq X876
	xjmp L916
X876:
X335:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L916
X336:
	.dbline 2040
	.dbline 2041
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L922
X337:
	.dbline 2041
	.dbline 2042
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(9,0x1A);
	ldi R18,26
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_61A_71A
	.dbline 2043
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2044
; 				 }
L922:
	.dbline 2046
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
	.dbline 2047
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2049
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X877
	xjmp L238
X877:
X338:
	.dbline 2050
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2051
; 		 	}
	xjmp L238
L916:
	.dbline 2053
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
	breq X878
	xjmp L926
X878:
X339:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L926
X340:
	.dbline 2053
	.dbline 2054
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L932
X341:
	.dbline 2054
	.dbline 2055
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(6,0x1B);
	ldi R18,27
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2056
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2057
; 				 }
L932:
	.dbline 2059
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
	.dbline 2060
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2062
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X879
	xjmp L238
X879:
X342:
	.dbline 2063
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2064
; 		 	}
	xjmp L238
L926:
	.dbline 2065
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
	breq X880
	xjmp L936
X880:
X343:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L936
X344:
	.dbline 2065
	.dbline 2066
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L942
X345:
	.dbline 2066
	.dbline 2067
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(7,0x1B);
	ldi R18,27
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2068
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2069
; 				 }
L942:
	.dbline 2071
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
	.dbline 2072
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2074
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X881
	xjmp L238
X881:
X346:
	.dbline 2075
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2076
; 		 	}
	xjmp L238
L936:
	.dbline 2078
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
	breq X882
	xjmp L946
X882:
X347:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L946
X348:
	.dbline 2078
	.dbline 2079
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L952
X349:
	.dbline 2079
	.dbline 2080
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(8,0x1B);
	ldi R18,27
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2081
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2082
; 				 }
L952:
	.dbline 2084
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
	.dbline 2085
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2087
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X883
	xjmp L238
X883:
X350:
	.dbline 2088
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2089
; 		 	}
	xjmp L238
L946:
	.dbline 2090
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
	breq X884
	xjmp L956
X884:
X351:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L956
X352:
	.dbline 2090
	.dbline 2091
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L962
X353:
	.dbline 2091
	.dbline 2092
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(9,0x1B);
	ldi R18,27
	ldi R16,9
	xcall _MESSAGE_CREATOR_PARAMETER_61B_71B
	.dbline 2093
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2094
; 				 }
L962:
	.dbline 2096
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
	.dbline 2097
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2099
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X885
	xjmp L238
X885:
X354:
	.dbline 2100
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2101
; 		 	}
	xjmp L238
L956:
	.dbline 2103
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
	breq X886
	xjmp L966
X886:
X355:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L966
X356:
	.dbline 2103
	.dbline 2104
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L972
X357:
	.dbline 2104
	.dbline 2105
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 2106
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2107
; 			   }
L972:
	.dbline 2109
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
	.dbline 2110
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2111
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X887
	xjmp L238
X887:
X358:
	.dbline 2112
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2113
; 		 	}
	xjmp L238
L966:
	.dbline 2114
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
	breq X888
	xjmp L976
X888:
X359:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L976
X360:
	.dbline 2114
	.dbline 2115
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L982
X361:
	.dbline 2115
	.dbline 2116
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 2117
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2118
; 			   }
L982:
	.dbline 2120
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
	.dbline 2121
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2122
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X889
	xjmp L238
X889:
X362:
	.dbline 2123
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2124
; 		 	}
	xjmp L238
L976:
	.dbline 2125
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
	breq X890
	xjmp L986
X890:
X363:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L986
X364:
	.dbline 2125
	.dbline 2126
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L992
X365:
	.dbline 2126
	.dbline 2127
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 2128
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2129
; 			   }
L992:
	.dbline 2131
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
	.dbline 2132
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2133
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X891
	xjmp L238
X891:
X366:
	.dbline 2134
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2135
; 		 	}
	xjmp L238
L986:
	.dbline 2136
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
	breq X892
	xjmp L996
X892:
X367:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L996
X368:
	.dbline 2136
	.dbline 2137
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1002
X369:
	.dbline 2137
	.dbline 2138
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 2139
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2140
; 			   }
L1002:
	.dbline 2142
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
	.dbline 2143
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2144
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X893
	xjmp L238
X893:
X370:
	.dbline 2145
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2146
; 		 	}
	xjmp L238
L996:
	.dbline 2147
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
	breq X894
	xjmp L1006
X894:
X371:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1006
X372:
	.dbline 2147
	.dbline 2148
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1012
X373:
	.dbline 2148
	.dbline 2149
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 2150
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2151
; 			   }
L1012:
	.dbline 2153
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
	.dbline 2154
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2155
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X895
	xjmp L238
X895:
X374:
	.dbline 2156
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2157
; 		 	}
	xjmp L238
L1006:
	.dbline 2158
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
	breq X896
	xjmp L1016
X896:
X375:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L1016
X376:
	.dbline 2158
	.dbline 2159
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1022
X377:
	.dbline 2159
	.dbline 2160
; 			   MESSAGE_CREATOR_PARAMETER_2D();
	xcall _MESSAGE_CREATOR_PARAMETER_2D
	.dbline 2161
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2162
; 			   }
L1022:
	.dbline 2164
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
	.dbline 2165
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2166
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X897
	xjmp L238
X897:
X378:
	.dbline 2167
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2168
; 		 	}
	xjmp L238
L1016:
	.dbline 2169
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
	breq X898
	xjmp L1026
X898:
X379:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L1026
X380:
	.dbline 2169
	.dbline 2170
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1032
X381:
	.dbline 2170
	.dbline 2171
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 2172
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2173
; 			   }
L1032:
	.dbline 2175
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
	.dbline 2176
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2177
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X899
	xjmp L238
X899:
X382:
	.dbline 2178
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2179
; 		 	}
	xjmp L238
L1026:
	.dbline 2278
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
	breq X900
	xjmp L1036
X900:
X383:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1036
X384:
	.dbline 2278
	.dbline 2279
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1042
X385:
	.dbline 2279
	.dbline 2280
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 2281
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2282
; 			   }
L1042:
	.dbline 2284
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
	.dbline 2285
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2286
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X901
	xjmp L238
X901:
X386:
	.dbline 2287
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2288
; 		 	}
	xjmp L238
L1036:
	.dbline 2289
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
	breq X902
	xjmp L1046
X902:
X387:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1046
X388:
	.dbline 2289
	.dbline 2290
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1052
X389:
	.dbline 2290
	.dbline 2291
; 			  	 MESSAGE_CREATOR_PARAMETER_51();
	xcall _MESSAGE_CREATOR_PARAMETER_51
	.dbline 2292
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2293
; 				 }
L1052:
	.dbline 2295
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
	.dbline 2296
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2298
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X903
	xjmp L238
X903:
X390:
	.dbline 2299
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2300
; 		 	  }
	xjmp L238
L1046:
	.dbline 2301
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
	breq X904
	xjmp L1056
X904:
X391:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1056
X392:
	.dbline 2301
	.dbline 2302
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1062
X393:
	.dbline 2302
	.dbline 2303
; 			  	 MESSAGE_CREATOR_PARAMETER_52();
	xcall _MESSAGE_CREATOR_PARAMETER_52
	.dbline 2304
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2305
; 				 }
L1062:
	.dbline 2307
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
	.dbline 2308
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2310
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X905
	xjmp L238
X905:
X394:
	.dbline 2311
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2312
; 		 	  }
	xjmp L238
L1056:
	.dbline 2313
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
	breq X906
	xjmp L1066
X906:
X395:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1066
X396:
	.dbline 2313
	.dbline 2314
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1072
X397:
	.dbline 2314
	.dbline 2315
; 			  	 MESSAGE_CREATOR_PARAMETER_53();
	xcall _MESSAGE_CREATOR_PARAMETER_53
	.dbline 2316
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2317
; 				 }
L1072:
	.dbline 2319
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
	.dbline 2320
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2322
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X907
	xjmp L238
X907:
X398:
	.dbline 2323
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2324
; 		 	 }
	xjmp L238
L1066:
	.dbline 2325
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
	breq X908
	xjmp L1076
X908:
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
	.dbline 2325
	.dbline 2326
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1082
X401:
	.dbline 2326
	.dbline 2327
; 			  	 MESSAGE_CREATOR_PARAMETER_54();
	xcall _MESSAGE_CREATOR_PARAMETER_54
	.dbline 2328
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2329
; 				 }
L1082:
	.dbline 2331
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
	.dbline 2332
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2334
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X909
	xjmp L238
X909:
X402:
	.dbline 2335
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2336
; 		 	}
	xjmp L238
L1076:
	.dbline 2337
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
	breq X910
	xjmp L1086
X910:
X403:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1086
X404:
	.dbline 2337
	.dbline 2338
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1092
X405:
	.dbline 2338
	.dbline 2339
; 			  	 MESSAGE_CREATOR_PARAMETER_55();
	xcall _MESSAGE_CREATOR_PARAMETER_55
	.dbline 2340
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2341
; 				 }
L1092:
	.dbline 2343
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
	.dbline 2344
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2346
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X911
	xjmp L238
X911:
X406:
	.dbline 2347
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2348
; 		 	}
	xjmp L238
L1086:
	.dbline 2349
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
	breq X912
	xjmp L1096
X912:
X407:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1096
X408:
	.dbline 2349
	.dbline 2350
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1102
X409:
	.dbline 2350
	.dbline 2351
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 2352
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2353
; 				 }
L1102:
	.dbline 2355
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
	.dbline 2356
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2358
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X913
	xjmp L238
X913:
X410:
	.dbline 2359
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2360
; 		 	}
	xjmp L238
L1096:
	.dbline 2361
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
	breq X914
	xjmp L1106
X914:
X411:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1106
X412:
	.dbline 2361
	.dbline 2362
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1112
X413:
	.dbline 2362
	.dbline 2363
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 2364
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2365
; 				 }
L1112:
	.dbline 2367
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
	.dbline 2368
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2370
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X915
	xjmp L238
X915:
X414:
	.dbline 2371
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2372
; 		 	}
	xjmp L238
L1106:
	.dbline 2373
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
	breq X916
	xjmp L1116
X916:
X415:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L1116
X416:
	.dbline 2373
	.dbline 2374
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1122
X417:
	.dbline 2374
	.dbline 2375
; 			  	 MESSAGE_CREATOR_PARAMETER_58();
	xcall _MESSAGE_CREATOR_PARAMETER_58
	.dbline 2376
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2377
; 				 }
L1122:
	.dbline 2379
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
	.dbline 2380
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2382
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X917
	xjmp L238
X917:
X418:
	.dbline 2383
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2384
; 		 	}
	xjmp L238
L1116:
	.dbline 2385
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
	breq X918
	xjmp L1126
X918:
X419:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L1126
X420:
	.dbline 2385
	.dbline 2386
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1132
X421:
	.dbline 2386
	.dbline 2387
; 			  	 MESSAGE_CREATOR_PARAMETER_59();
	xcall _MESSAGE_CREATOR_PARAMETER_59
	.dbline 2388
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2389
; 				 }
L1132:
	.dbline 2391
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
	.dbline 2392
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2394
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X919
	xjmp L238
X919:
X422:
	.dbline 2395
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2396
; 		 	}
	xjmp L238
L1126:
	.dbline 2398
;   
; 		 else{
	.dbline 2400
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2401
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2403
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
	.dbline 2404
; 		 	 }
	.dbline 2405
; 		 break;
	xjmp L238
L1137:
	.dbline 2407
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2408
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
	breq X920
	xjmp L1138
X920:
X423:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X921
	xjmp L1138
X921:
X424:
	.dbline 2408
	.dbline 2409
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2410
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2411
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
	.dbline 2413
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
	.dbline 2414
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
	.dbline 2416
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
	.dbline 2418
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L1155
X425:
	.dbline 2418
	.dbline 2419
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
	.dbline 2420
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
	.dbline 2421
; 			   	  }
	xjmp L238
L1155:
	.dbline 2422
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L1161
X426:
	.dbline 2422
	.dbline 2423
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
	.dbline 2424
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
	.dbline 2425
; 			   		}
	xjmp L238
L1161:
	.dbline 2426
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L1167
X427:
	.dbline 2426
	.dbline 2427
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
	.dbline 2428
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
	.dbline 2429
; 			   		}
	xjmp L238
L1167:
	.dbline 2430
; 			   else{
	.dbline 2431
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
	.dbline 2432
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
	.dbline 2433
; 			   		}
	.dbline 2434
; 			}
	xjmp L238
L1138:
	.dbline 2435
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
	breq X922
	xjmp L1177
X922:
X428:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X923
	xjmp L1177
X923:
X429:
	.dbline 2435
	.dbline 2436
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2437
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2438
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
	.dbline 2440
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
	.dbline 2441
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
	.dbline 2443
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
	.dbline 2445
; 		 	// value
; 		 	if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L1194
X430:
	.dbline 2445
	.dbline 2446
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
	.dbline 2447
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
	.dbline 2448
; 			   	  }
	xjmp L238
L1194:
	.dbline 2449
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L1200
X431:
	.dbline 2449
	.dbline 2450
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
	.dbline 2451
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
	.dbline 2452
; 			   		}
	xjmp L238
L1200:
	.dbline 2453
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L1206
X432:
	.dbline 2453
	.dbline 2454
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
	.dbline 2455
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
	.dbline 2456
; 			   		}
	xjmp L238
L1206:
	.dbline 2457
; 			   else{
	.dbline 2458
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
	.dbline 2459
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
	.dbline 2460
; 			   		}
	.dbline 2461
; 			}
	xjmp L238
L1177:
	.dbline 2462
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
	breq X924
	xjmp L1216
X924:
X433:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X925
	xjmp L1216
X925:
X434:
	.dbline 2462
	.dbline 2463
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2464
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2465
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
	.dbline 2467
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
	.dbline 2468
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
	.dbline 2470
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
	.dbline 2472
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L1233
X435:
	.dbline 2472
	.dbline 2473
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
	.dbline 2474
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
	.dbline 2475
; 			   }
	xjmp L238
L1233:
	.dbline 2476
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L1239
X436:
	.dbline 2476
	.dbline 2477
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
	.dbline 2478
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
	.dbline 2479
; 			   }
	xjmp L238
L1239:
	.dbline 2480
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L1245
X437:
	.dbline 2480
	.dbline 2481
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
	.dbline 2482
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
	.dbline 2483
; 			   }
	xjmp L238
L1245:
	.dbline 2484
; 			else{
	.dbline 2485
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
	.dbline 2486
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
	.dbline 2487
; 			   }
	.dbline 2492
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L238
L1216:
	.dbline 2493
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
	breq X926
	xjmp L1255
X926:
X438:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X927
	xjmp L1255
X927:
X439:
	.dbline 2493
	.dbline 2494
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2495
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2496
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
	.dbline 2498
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
	.dbline 2499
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
	.dbline 2501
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
	.dbline 2503
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L1272
X440:
	.dbline 2503
	.dbline 2504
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
	.dbline 2505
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
	.dbline 2506
; 			   }
	xjmp L238
L1272:
	.dbline 2507
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L1278
X441:
	.dbline 2507
	.dbline 2508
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
	.dbline 2509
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
	.dbline 2510
; 			   }
	xjmp L238
L1278:
	.dbline 2511
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L1284
X442:
	.dbline 2511
	.dbline 2512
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
	.dbline 2513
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
	.dbline 2514
; 			   }
	xjmp L238
L1284:
	.dbline 2515
; 			else{
	.dbline 2516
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
	.dbline 2517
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
	.dbline 2518
; 			   }
	.dbline 2519
; 			}
	xjmp L238
L1255:
	.dbline 2521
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
	breq X928
	xjmp L1294
X928:
X443:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X929
	xjmp L1294
X929:
X444:
	.dbline 2521
	.dbline 2522
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2523
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2524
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
	.dbline 2526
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
	.dbline 2527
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
	.dbline 2529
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
	.dbline 2531
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L1311
X445:
	.dbline 2531
	.dbline 2533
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
	.dbline 2534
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
	.dbline 2540
; 				  /*	 }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L238
L1311:
	.dbline 2541
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X930
	xjmp L1317
X930:
X446:
	.dbline 2541
	.dbline 2543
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
	.dbline 2544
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
	.dbline 2547
; 				 /* 	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X931
	xjmp L1323
X931:
X447:
	.dbline 2547
	.dbline 2548
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L1325
X448:
	.dbline 2548
	.dbline 2549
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
	.dbline 2550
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
	.dbline 2551
; 				  	 	}
	xjmp L238
L1325:
	.dbline 2552
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L1331
X449:
	lds R2,_lock60_5994
	tst R2
	brne L1331
X450:
	.dbline 2552
	.dbline 2553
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
	.dbline 2554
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
	.dbline 2555
; 				  	 	  }
	xjmp L238
L1331:
	.dbline 2556
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X932
	xjmp L238
X932:
X451:
	lds R24,_lock60_5994
	cpi R24,1
	breq X933
	xjmp L238
X933:
X452:
	.dbline 2556
	.dbline 2557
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
	.dbline 2558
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
	.dbline 2559
; 				  	 	  }
	.dbline 2560
; 			   	  	 }
	xjmp L238
L1323:
	.dbline 2561
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X934
	xjmp L1343
X934:
X453:
	.dbline 2561
	.dbline 2562
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L1345
X454:
	lds R2,_lock60_5994
	tst R2
	brne L1345
X455:
	.dbline 2562
	.dbline 2563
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
	.dbline 2564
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
	.dbline 2565
; 				  	 	}
	xjmp L238
L1345:
	.dbline 2566
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X935
	xjmp L238
X935:
X456:
	lds R24,_lock60_5994
	cpi R24,1
	breq X936
	xjmp L238
X936:
X457:
	.dbline 2566
	.dbline 2567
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
	.dbline 2568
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
	.dbline 2569
; 				  	 	}
	.dbline 2570
; 			   	  	 }
	xjmp L238
L1343:
	.dbline 2571
; 				  else{
	.dbline 2572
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
	.dbline 2573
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
	.dbline 2574
; 				  	 }	
	.dbline 2576
; 				  //}
; 				  }
	xjmp L238
L1317:
	.dbline 2577
; 			   else{
	.dbline 2579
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
	.dbline 2580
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
	.dbline 2586
; 				  /*	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 2587
; 			   }
	xjmp L238
L1294:
	.dbline 2589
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
	breq X937
	xjmp L1365
X937:
X458:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X938
	xjmp L1365
X938:
X459:
	.dbline 2589
	.dbline 2590
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2591
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2592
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
	.dbline 2594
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
	.dbline 2595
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
	.dbline 2597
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
	.dbline 2599
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L1382
X460:
	.dbline 2599
	.dbline 2600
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
	.dbline 2601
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
	.dbline 2602
; 			   }
	xjmp L238
L1382:
	.dbline 2603
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L1388
X461:
	.dbline 2603
	.dbline 2604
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
	.dbline 2605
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
	.dbline 2606
; 			   }
	xjmp L238
L1388:
	.dbline 2607
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L1394
X462:
	.dbline 2607
	.dbline 2608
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
	.dbline 2609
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
	.dbline 2610
; 			   }
	xjmp L238
L1394:
	.dbline 2611
; 			else{
	.dbline 2612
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
	.dbline 2613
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
	.dbline 2614
; 			   }
	.dbline 2615
; 			}
	xjmp L238
L1365:
	.dbline 2617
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
	breq X939
	xjmp L1404
X939:
X463:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X940
	xjmp L1404
X940:
X464:
	.dbline 2617
	.dbline 2618
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2619
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2620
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
	.dbline 2622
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
	.dbline 2623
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
	.dbline 2625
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
	.dbline 2627
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L1421
X465:
	.dbline 2627
	.dbline 2628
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
	.dbline 2629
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
	.dbline 2630
; 			   }
	xjmp L238
L1421:
	.dbline 2631
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L1427
X466:
	.dbline 2631
	.dbline 2632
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
	.dbline 2633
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
	.dbline 2634
; 			   }
	xjmp L238
L1427:
	.dbline 2635
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L1433
X467:
	.dbline 2635
	.dbline 2636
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
	.dbline 2637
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
	.dbline 2638
; 			   }
	xjmp L238
L1433:
	.dbline 2639
; 			else{
	.dbline 2640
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
	.dbline 2641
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
	.dbline 2642
; 			   }
	.dbline 2643
; 			}
	xjmp L238
L1404:
	.dbline 2644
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
	breq X941
	xjmp L1443
X941:
X468:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X942
	xjmp L1443
X942:
X469:
	.dbline 2644
	.dbline 2645
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2646
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2647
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
	.dbline 2649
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
	.dbline 2650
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
	.dbline 2652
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
	.dbline 2654
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L1460
X470:
	.dbline 2654
	.dbline 2655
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
	.dbline 2656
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
	.dbline 2657
; 			   }
	xjmp L238
L1460:
	.dbline 2658
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L1466
X471:
	.dbline 2658
	.dbline 2659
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
	.dbline 2660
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
	.dbline 2661
; 			   }
	xjmp L238
L1466:
	.dbline 2662
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L1472
X472:
	.dbline 2662
	.dbline 2663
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
	.dbline 2664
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
	.dbline 2665
; 			   }
	xjmp L238
L1472:
	.dbline 2666
; 			else{
	.dbline 2667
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
	.dbline 2668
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
	.dbline 2669
; 			   }
	.dbline 2670
; 			}
	xjmp L238
L1443:
	.dbline 2671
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
	breq X943
	xjmp L1482
X943:
X473:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X944
	xjmp L1482
X944:
X474:
	.dbline 2671
	.dbline 2672
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2673
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2674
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
	.dbline 2676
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
	.dbline 2677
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
	.dbline 2679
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
	.dbline 2681
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L1499
X475:
	.dbline 2681
	.dbline 2682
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
	.dbline 2683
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
	.dbline 2684
; 			   }
	xjmp L238
L1499:
	.dbline 2685
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L1505
X476:
	.dbline 2685
	.dbline 2686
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
	.dbline 2687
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
	.dbline 2688
; 			   }
	xjmp L238
L1505:
	.dbline 2689
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L1511
X477:
	.dbline 2689
	.dbline 2690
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
	.dbline 2691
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
	.dbline 2692
; 			   }
	xjmp L238
L1511:
	.dbline 2693
; 			else{
	.dbline 2694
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
	.dbline 2695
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
	.dbline 2696
; 			   }
	.dbline 2697
; 			}
	xjmp L238
L1482:
	.dbline 2699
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
	breq X945
	xjmp L1521
X945:
X478:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X946
	xjmp L1521
X946:
X479:
	.dbline 2699
	.dbline 2700
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2701
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2702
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
	.dbline 2704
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
	.dbline 2705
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
	.dbline 2707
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
	.dbline 2709
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L1538
X480:
	.dbline 2709
	.dbline 2710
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
	.dbline 2711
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
	.dbline 2712
; 			   }
	xjmp L238
L1538:
	.dbline 2713
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L1544
X481:
	.dbline 2713
	.dbline 2714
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
	.dbline 2715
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
	.dbline 2716
; 			   }
	xjmp L238
L1544:
	.dbline 2717
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L1550
X482:
	.dbline 2717
	.dbline 2718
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
	.dbline 2719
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
	.dbline 2720
; 			   }
	xjmp L238
L1550:
	.dbline 2721
; 			else{
	.dbline 2722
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
	.dbline 2723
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
	.dbline 2724
; 			   }
	.dbline 2725
; 			}
	xjmp L238
L1521:
	.dbline 2726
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
	breq X947
	xjmp L1560
X947:
X483:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X948
	xjmp L1560
X948:
X484:
	.dbline 2726
	.dbline 2727
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2728
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2729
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
	.dbline 2731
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
	.dbline 2732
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
	.dbline 2734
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
	.dbline 2736
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1577
X485:
	.dbline 2736
	.dbline 2737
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
	.dbline 2738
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
	.dbline 2739
; 			   }
	xjmp L238
L1577:
	.dbline 2740
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1583
X486:
	.dbline 2740
	.dbline 2741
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
	.dbline 2742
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
	.dbline 2743
; 			   }
	xjmp L238
L1583:
	.dbline 2744
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1589
X487:
	.dbline 2744
	.dbline 2745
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
	.dbline 2746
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
	.dbline 2747
; 			   }
	xjmp L238
L1589:
	.dbline 2748
; 			else{
	.dbline 2749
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
	.dbline 2750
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
	.dbline 2751
; 			   }
	.dbline 2752
; 			}
	xjmp L238
L1560:
	.dbline 2754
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
	breq X949
	xjmp L1599
X949:
X488:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X950
	xjmp L1599
X950:
X489:
	.dbline 2754
	.dbline 2755
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2756
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2757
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
	.dbline 2759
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
	.dbline 2760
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
	.dbline 2762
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
	.dbline 2764
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1616
X490:
	.dbline 2764
	.dbline 2765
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
	.dbline 2766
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
	.dbline 2767
; 			   }
	xjmp L238
L1616:
	.dbline 2768
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1622
X491:
	.dbline 2768
	.dbline 2769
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
	.dbline 2770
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
	.dbline 2771
; 			   }
	xjmp L238
L1622:
	.dbline 2772
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1628
X492:
	.dbline 2772
	.dbline 2773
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
	.dbline 2774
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
	.dbline 2775
; 			   }
	xjmp L238
L1628:
	.dbline 2776
; 			else{
	.dbline 2777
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
	.dbline 2778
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
	.dbline 2779
; 			   }
	.dbline 2780
; 			}
	xjmp L238
L1599:
	.dbline 2781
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
	breq X951
	xjmp L1638
X951:
X493:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X952
	xjmp L1638
X952:
X494:
	.dbline 2781
	.dbline 2782
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2783
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2784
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
	.dbline 2786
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
	.dbline 2787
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
	.dbline 2789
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
	.dbline 2791
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1655
X495:
	.dbline 2791
	.dbline 2792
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
	.dbline 2793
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
	.dbline 2794
; 			   }
	xjmp L238
L1655:
	.dbline 2795
; 			else{ 
	.dbline 2796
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
	.dbline 2797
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
	.dbline 2798
; 			   }
	.dbline 2799
; 			}
	xjmp L238
L1638:
	.dbline 2801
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
	breq X953
	xjmp L1665
X953:
X496:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X954
	xjmp L1665
X954:
X497:
	.dbline 2801
	.dbline 2802
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2803
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2804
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
	.dbline 2806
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
	.dbline 2807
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
	.dbline 2809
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
	.dbline 2811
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
	.dbline 2812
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
	.dbline 2813
; 			}
	xjmp L238
L1665:
	.dbline 2814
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
	breq X955
	xjmp L1686
X955:
X498:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1686
X499:
	.dbline 2814
	.dbline 2815
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1692
X500:
	.dbline 2815
	.dbline 2816
; 			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
	.dbline 2817
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2818
; 				 }
L1692:
	.dbline 2820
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
	.dbline 2821
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2823
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X956
	xjmp L238
X956:
X501:
	.dbline 2824
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2825
; 		 	  }
	xjmp L238
L1686:
	.dbline 2898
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
	brne L1696
X502:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1696
X503:
	.dbline 2898
	.dbline 2899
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
	.dbline 2900
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2901
; 			}
	xjmp L238
L1696:
	.dbline 2902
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
	brne L1702
X504:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1702
X505:
	.dbline 2902
	.dbline 2903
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
	.dbline 2904
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2905
; 			}
	xjmp L238
L1702:
	.dbline 2906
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
	brne L1708
X506:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1708
X507:
	.dbline 2906
	.dbline 2907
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
	.dbline 2908
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2909
; 			}
	xjmp L238
L1708:
	.dbline 2910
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
	brne L1714
X508:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1714
X509:
	.dbline 2910
	.dbline 2911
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
	.dbline 2912
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2913
; 			}
	xjmp L238
L1714:
	.dbline 2914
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
	brne L1720
X510:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1720
X511:
	.dbline 2914
	.dbline 2915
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
	.dbline 2916
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2917
; 			}
	xjmp L238
L1720:
	.dbline 2918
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
	brne L1726
X512:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1726
X513:
	.dbline 2918
	.dbline 2919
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
	.dbline 2920
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2921
; 			}
	xjmp L238
L1726:
	.dbline 2922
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
	brne L1732
X514:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1732
X515:
	.dbline 2922
	.dbline 2923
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
	.dbline 2924
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2925
; 			}
	xjmp L238
L1732:
	.dbline 2926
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
	brne L1738
X516:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L1738
X517:
	.dbline 2926
	.dbline 2927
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
	.dbline 2928
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2929
; 			}
	xjmp L238
L1738:
	.dbline 2930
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
	brne L1744
X518:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L1744
X519:
	.dbline 2930
	.dbline 2931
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
	.dbline 2932
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2933
; 			}
	xjmp L238
L1744:
	.dbline 2935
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
	breq X957
	xjmp L1750
X957:
X520:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X958
	xjmp L1750
X958:
X521:
	.dbline 2935
	.dbline 2936
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2937
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2938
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
	.dbline 2940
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
	.dbline 2941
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
	.dbline 2943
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
	.dbline 2945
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
	.dbline 2946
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
	.dbline 2947
; 			}
	xjmp L238
L1750:
	.dbline 2948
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
	breq X959
	xjmp L1771
X959:
X522:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X960
	xjmp L1771
X960:
X523:
	.dbline 2948
	.dbline 2949
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2950
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2951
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
	.dbline 2953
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
	.dbline 2954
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
	.dbline 2956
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
	.dbline 2958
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
	.dbline 2959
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
	.dbline 2960
; 			}
	xjmp L238
L1771:
	.dbline 2962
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
	breq X961
	xjmp L1792
X961:
X524:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X962
	xjmp L1792
X962:
X525:
	.dbline 2962
	.dbline 2963
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2964
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2965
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
	.dbline 2967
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
	.dbline 2968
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
	.dbline 2970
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
	.dbline 2972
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
	.dbline 2973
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
	.dbline 2974
; 			}
	xjmp L238
L1792:
	.dbline 2975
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
	breq X963
	xjmp L1813
X963:
X526:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X964
	xjmp L1813
X964:
X527:
	.dbline 2975
	.dbline 2976
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2977
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2978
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
	.dbline 2980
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
	.dbline 2981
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
	.dbline 2983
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
	.dbline 2985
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
	.dbline 2986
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
	.dbline 2987
; 			}
	xjmp L238
L1813:
	.dbline 2989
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
	breq X965
	xjmp L1834
X965:
X528:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X966
	xjmp L1834
X966:
X529:
	.dbline 2989
	.dbline 2990
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2991
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2992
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
	.dbline 2994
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
	.dbline 2995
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
	.dbline 2997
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
	.dbline 2999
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
	.dbline 3000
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
	.dbline 3001
; 			}
	xjmp L238
L1834:
	.dbline 3002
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
	breq X967
	xjmp L1855
X967:
X530:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X968
	xjmp L1855
X968:
X531:
	.dbline 3002
	.dbline 3003
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3004
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3005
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
	.dbline 3007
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
	.dbline 3008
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
	.dbline 3010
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
	.dbline 3012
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
	.dbline 3013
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
	.dbline 3014
; 			}
	xjmp L238
L1855:
	.dbline 3015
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
	breq X969
	xjmp L1876
X969:
X532:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X970
	xjmp L1876
X970:
X533:
	.dbline 3015
	.dbline 3016
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3017
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3018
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
	.dbline 3020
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
	.dbline 3021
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
	.dbline 3023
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
	.dbline 3025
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
	.dbline 3026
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
	.dbline 3027
; 			}
	xjmp L238
L1876:
	.dbline 3028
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
	breq X971
	xjmp L1897
X971:
X534:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X972
	xjmp L1897
X972:
X535:
	.dbline 3028
	.dbline 3029
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3030
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3031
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
	.dbline 3033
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
	.dbline 3034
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
	.dbline 3036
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
	.dbline 3038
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
	.dbline 3039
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
	.dbline 3040
; 			}
	xjmp L238
L1897:
	.dbline 3041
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
	breq X973
	xjmp L1918
X973:
X536:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X974
	xjmp L1918
X974:
X537:
	.dbline 3041
	.dbline 3042
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3043
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3044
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
	.dbline 3046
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
	.dbline 3047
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
	.dbline 3049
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
	.dbline 3051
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
	.dbline 3052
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
	.dbline 3053
; 			}
	xjmp L238
L1918:
	.dbline 3054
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
	breq X975
	xjmp L1939
X975:
X538:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X976
	xjmp L1939
X976:
X539:
	.dbline 3054
	.dbline 3055
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3056
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3057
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
	.dbline 3059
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
	.dbline 3060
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
	.dbline 3062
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
	.dbline 3064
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
	.dbline 3065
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
	.dbline 3066
; 			}
	xjmp L238
L1939:
	.dbline 3067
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
	breq X977
	xjmp L1960
X977:
X540:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X978
	xjmp L1960
X978:
X541:
	.dbline 3067
	.dbline 3068
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3069
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3070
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
	.dbline 3072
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
	.dbline 3073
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
	.dbline 3075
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
	.dbline 3077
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
	.dbline 3078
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
	.dbline 3079
; 			}
	xjmp L238
L1960:
	.dbline 3080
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
	breq X979
	xjmp L1981
X979:
X542:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X980
	xjmp L1981
X980:
X543:
	.dbline 3080
	.dbline 3081
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3082
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3083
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
	.dbline 3085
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
	.dbline 3086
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
	.dbline 3088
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
	.dbline 3090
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
	.dbline 3091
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
	.dbline 3092
; 			}
	xjmp L238
L1981:
	.dbline 3093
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
	breq X981
	xjmp L2002
X981:
X544:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X982
	xjmp L2002
X982:
X545:
	.dbline 3093
	.dbline 3094
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3095
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3096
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
	.dbline 3098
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
	.dbline 3099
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
	.dbline 3101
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
	.dbline 3103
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
	.dbline 3104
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
	.dbline 3105
; 			}
	xjmp L238
L2002:
	.dbline 3106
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
	breq X983
	xjmp L2023
X983:
X546:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X984
	xjmp L2023
X984:
X547:
	.dbline 3106
	.dbline 3107
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3108
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3109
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
	.dbline 3111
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
	.dbline 3112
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
	.dbline 3114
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
	.dbline 3116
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
	.dbline 3117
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
	.dbline 3118
; 			}
	xjmp L238
L2023:
	.dbline 3119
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
	breq X985
	xjmp L2044
X985:
X548:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X986
	xjmp L2044
X986:
X549:
	.dbline 3119
	.dbline 3120
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3121
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3122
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
	.dbline 3124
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
	.dbline 3125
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
	.dbline 3127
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
	.dbline 3129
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
	.dbline 3130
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
	.dbline 3131
; 			}
	xjmp L238
L2044:
	.dbline 3132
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
	breq X987
	xjmp L2065
X987:
X550:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X988
	xjmp L2065
X988:
X551:
	.dbline 3132
	.dbline 3133
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3134
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3135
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
	.dbline 3137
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
	.dbline 3138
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
	.dbline 3140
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
	.dbline 3142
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
	.dbline 3143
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
	.dbline 3144
; 			}
	xjmp L238
L2065:
	.dbline 3145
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
	breq X989
	xjmp L2086
X989:
X552:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X990
	xjmp L2086
X990:
X553:
	.dbline 3145
	.dbline 3146
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3147
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3148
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
	.dbline 3150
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
	.dbline 3151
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
	.dbline 3153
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
	.dbline 3155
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
	.dbline 3156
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
	.dbline 3157
; 			}
	xjmp L238
L2086:
	.dbline 3158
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
	breq X991
	xjmp L2107
X991:
X554:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X992
	xjmp L2107
X992:
X555:
	.dbline 3158
	.dbline 3159
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3160
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3161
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
	.dbline 3163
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
	.dbline 3164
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
	.dbline 3166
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
	.dbline 3168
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
	.dbline 3169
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
	.dbline 3170
; 			}
	xjmp L238
L2107:
	.dbline 3171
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
	breq X993
	xjmp L2128
X993:
X556:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X994
	xjmp L2128
X994:
X557:
	.dbline 3171
	.dbline 3172
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3173
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3174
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
	.dbline 3176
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
	.dbline 3177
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
	.dbline 3179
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
	.dbline 3181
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
	.dbline 3182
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
	.dbline 3183
; 			}
	xjmp L238
L2128:
	.dbline 3184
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
	breq X995
	xjmp L2149
X995:
X558:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X996
	xjmp L2149
X996:
X559:
	.dbline 3184
	.dbline 3185
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3186
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3187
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
	.dbline 3189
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
	.dbline 3190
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
	.dbline 3192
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
	.dbline 3194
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
	.dbline 3195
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
	.dbline 3196
; 			}
	xjmp L238
L2149:
	.dbline 3197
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
	breq X997
	xjmp L2170
X997:
X560:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X998
	xjmp L2170
X998:
X561:
	.dbline 3197
	.dbline 3198
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3199
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3200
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
	.dbline 3202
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
	.dbline 3203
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
	.dbline 3205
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
	.dbline 3207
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
	.dbline 3208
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
	.dbline 3209
; 			}
	xjmp L238
L2170:
	.dbline 3210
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
	breq X999
	xjmp L2191
X999:
X562:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1000
	xjmp L2191
X1000:
X563:
	.dbline 3210
	.dbline 3211
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3212
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3213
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
	.dbline 3215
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
	.dbline 3216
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
	.dbline 3218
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
	.dbline 3220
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
	.dbline 3221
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
	.dbline 3222
; 			}
	xjmp L238
L2191:
	.dbline 3225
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
	breq X1001
	xjmp L2212
X1001:
X564:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1002
	xjmp L2212
X1002:
X565:
	.dbline 3225
	.dbline 3226
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3227
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3228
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
	.dbline 3230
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
	.dbline 3231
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
	.dbline 3233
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
	.dbline 3235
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
	.dbline 3236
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
	.dbline 3237
; 			}
	xjmp L238
L2212:
	.dbline 3238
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
	breq X1003
	xjmp L2233
X1003:
X566:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1004
	xjmp L2233
X1004:
X567:
	.dbline 3238
	.dbline 3239
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3240
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3241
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
	.dbline 3243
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
	.dbline 3244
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
	.dbline 3246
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
	.dbline 3248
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
	.dbline 3249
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
	.dbline 3250
; 			}
	xjmp L238
L2233:
	.dbline 3251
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
	breq X1005
	xjmp L2254
X1005:
X568:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1006
	xjmp L2254
X1006:
X569:
	.dbline 3251
	.dbline 3252
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3253
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3254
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
	.dbline 3256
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
	.dbline 3257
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
	.dbline 3259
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
	.dbline 3261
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
	.dbline 3262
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
	.dbline 3263
; 			}
	xjmp L238
L2254:
	.dbline 3264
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
	breq X1007
	xjmp L2275
X1007:
X570:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1008
	xjmp L2275
X1008:
X571:
	.dbline 3264
	.dbline 3265
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3266
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3267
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
	.dbline 3269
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
	.dbline 3270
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
	.dbline 3272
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
	.dbline 3274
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
	.dbline 3275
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
	.dbline 3276
; 			}
	xjmp L238
L2275:
	.dbline 3277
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
	breq X1009
	xjmp L2296
X1009:
X572:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1010
	xjmp L2296
X1010:
X573:
	.dbline 3277
	.dbline 3278
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3279
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3280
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
	.dbline 3282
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
	.dbline 3283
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
	.dbline 3285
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
	.dbline 3287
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
	.dbline 3288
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
	.dbline 3289
; 			}
	xjmp L238
L2296:
	.dbline 3290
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
	breq X1011
	xjmp L2317
X1011:
X574:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1012
	xjmp L2317
X1012:
X575:
	.dbline 3290
	.dbline 3291
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3292
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3293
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
	.dbline 3295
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
	.dbline 3296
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
	.dbline 3298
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
	.dbline 3300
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
	.dbline 3301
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
	.dbline 3302
; 			}
	xjmp L238
L2317:
	.dbline 3303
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
	breq X1013
	xjmp L2338
X1013:
X576:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1014
	xjmp L2338
X1014:
X577:
	.dbline 3303
	.dbline 3304
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3305
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3306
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
	.dbline 3308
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
	.dbline 3309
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
	.dbline 3311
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
	.dbline 3313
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
	.dbline 3314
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
	.dbline 3315
; 			}
	xjmp L238
L2338:
	.dbline 3316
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
	breq X1015
	xjmp L2359
X1015:
X578:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1016
	xjmp L2359
X1016:
X579:
	.dbline 3316
	.dbline 3317
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3318
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3319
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
	.dbline 3321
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
	.dbline 3322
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
	.dbline 3324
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
	.dbline 3326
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
	.dbline 3327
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
	.dbline 3328
; 			}
	xjmp L238
L2359:
	.dbline 3329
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
	breq X1017
	xjmp L2380
X1017:
X580:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1018
	xjmp L2380
X1018:
X581:
	.dbline 3329
	.dbline 3330
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3331
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3332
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
	.dbline 3334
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
	.dbline 3335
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
	.dbline 3337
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
	.dbline 3339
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
	.dbline 3340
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
	.dbline 3341
; 			}
	xjmp L238
L2380:
	.dbline 3342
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
	breq X1019
	xjmp L2401
X1019:
X582:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1020
	xjmp L2401
X1020:
X583:
	.dbline 3342
	.dbline 3343
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3344
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3345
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
	.dbline 3347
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
	.dbline 3348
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
	.dbline 3350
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
	.dbline 3352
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
	.dbline 3353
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
	.dbline 3354
; 			}
	xjmp L238
L2401:
	.dbline 3355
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
	breq X1021
	xjmp L2422
X1021:
X584:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1022
	xjmp L2422
X1022:
X585:
	.dbline 3355
	.dbline 3356
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3357
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3358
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
	.dbline 3360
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
	.dbline 3361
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
	.dbline 3363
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
	.dbline 3365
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
	.dbline 3366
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
	.dbline 3367
; 			}
	xjmp L238
L2422:
	.dbline 3368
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
	breq X1023
	xjmp L2443
X1023:
X586:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1024
	xjmp L2443
X1024:
X587:
	.dbline 3368
	.dbline 3369
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3370
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3371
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
	.dbline 3373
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
	.dbline 3374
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
	.dbline 3376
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
	.dbline 3378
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
	.dbline 3379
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
	.dbline 3380
; 			}
	xjmp L238
L2443:
	.dbline 3381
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
	breq X1025
	xjmp L2464
X1025:
X588:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1026
	xjmp L2464
X1026:
X589:
	.dbline 3381
	.dbline 3382
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3383
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3384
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
	.dbline 3386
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
	.dbline 3387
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
	.dbline 3389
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
	.dbline 3391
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
	.dbline 3392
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
	.dbline 3393
; 			}
	xjmp L238
L2464:
	.dbline 3394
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
	breq X1027
	xjmp L2485
X1027:
X590:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1028
	xjmp L2485
X1028:
X591:
	.dbline 3394
	.dbline 3395
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3396
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3397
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
	.dbline 3399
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
	.dbline 3400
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
	.dbline 3402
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
	.dbline 3404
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
	.dbline 3405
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
	.dbline 3406
; 			}
	xjmp L238
L2485:
	.dbline 3407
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
	breq X1029
	xjmp L2506
X1029:
X592:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1030
	xjmp L2506
X1030:
X593:
	.dbline 3407
	.dbline 3408
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3409
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3410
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
	.dbline 3412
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
	.dbline 3413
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
	.dbline 3415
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
	.dbline 3417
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
	.dbline 3418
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
	.dbline 3419
; 			}
	xjmp L238
L2506:
	.dbline 3420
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
	breq X1031
	xjmp L2527
X1031:
X594:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1032
	xjmp L2527
X1032:
X595:
	.dbline 3420
	.dbline 3421
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3422
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3423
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
	.dbline 3425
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
	.dbline 3426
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
	.dbline 3428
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
	.dbline 3430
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
	.dbline 3431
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
	.dbline 3432
; 			}
	xjmp L238
L2527:
	.dbline 3433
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
	breq X1033
	xjmp L2548
X1033:
X596:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1034
	xjmp L2548
X1034:
X597:
	.dbline 3433
	.dbline 3434
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3435
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3436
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
	.dbline 3438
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
	.dbline 3439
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
	.dbline 3441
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
	.dbline 3443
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
	.dbline 3444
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
	.dbline 3445
; 			}
	xjmp L238
L2548:
	.dbline 3446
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
	breq X1035
	xjmp L2569
X1035:
X598:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1036
	xjmp L2569
X1036:
X599:
	.dbline 3446
	.dbline 3447
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3448
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3449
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
	.dbline 3451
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
	.dbline 3452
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
	.dbline 3454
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
	.dbline 3456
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
	.dbline 3457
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
	.dbline 3458
; 			}
	xjmp L238
L2569:
	.dbline 3460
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
	breq X1037
	xjmp L2590
X1037:
X600:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1038
	xjmp L2590
X1038:
X601:
	.dbline 3460
	.dbline 3461
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3462
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3463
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
	.dbline 3465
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
	.dbline 3466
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
	.dbline 3468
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
	.dbline 3470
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
	.dbline 3471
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
	.dbline 3472
; 			}
	xjmp L238
L2590:
	.dbline 3473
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
	breq X1039
	xjmp L2611
X1039:
X602:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1040
	xjmp L2611
X1040:
X603:
	.dbline 3473
	.dbline 3474
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3475
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3476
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
	.dbline 3478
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
	.dbline 3479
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
	.dbline 3481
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
	.dbline 3483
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
	.dbline 3484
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
	.dbline 3485
; 			}
	xjmp L238
L2611:
	.dbline 3486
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
	breq X1041
	xjmp L2632
X1041:
X604:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1042
	xjmp L2632
X1042:
X605:
	.dbline 3486
	.dbline 3487
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3488
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3489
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
	.dbline 3491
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
	.dbline 3492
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
	.dbline 3494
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
	.dbline 3496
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
	.dbline 3497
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
	.dbline 3498
; 			}
	xjmp L238
L2632:
	.dbline 3499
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
	breq X1043
	xjmp L2653
X1043:
X606:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1044
	xjmp L2653
X1044:
X607:
	.dbline 3499
	.dbline 3500
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3501
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3502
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
	.dbline 3504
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
	.dbline 3505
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
	.dbline 3507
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
	.dbline 3509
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
	.dbline 3510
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
	.dbline 3511
; 			}
	xjmp L238
L2653:
	.dbline 3512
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
	breq X1045
	xjmp L2674
X1045:
X608:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1046
	xjmp L2674
X1046:
X609:
	.dbline 3512
	.dbline 3513
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3514
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3515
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
	.dbline 3517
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
	.dbline 3518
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
	.dbline 3520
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
	.dbline 3522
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
	.dbline 3523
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
	.dbline 3524
; 			}
	xjmp L238
L2674:
	.dbline 3525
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
	breq X1047
	xjmp L2695
X1047:
X610:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1048
	xjmp L2695
X1048:
X611:
	.dbline 3525
	.dbline 3526
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3527
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3528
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
	.dbline 3530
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
	.dbline 3531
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
	.dbline 3533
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
	.dbline 3535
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
	.dbline 3536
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
	.dbline 3537
; 			}
	xjmp L238
L2695:
	.dbline 3538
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
	breq X1049
	xjmp L2716
X1049:
X612:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1050
	xjmp L2716
X1050:
X613:
	.dbline 3538
	.dbline 3539
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3540
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3541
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
	.dbline 3543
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
	.dbline 3544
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
	.dbline 3546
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
	.dbline 3548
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
	.dbline 3549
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
	.dbline 3550
; 			}
	xjmp L238
L2716:
	.dbline 3551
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
	breq X1051
	xjmp L2737
X1051:
X614:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1052
	xjmp L2737
X1052:
X615:
	.dbline 3551
	.dbline 3552
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3553
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3554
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
	.dbline 3556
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
	.dbline 3557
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
	.dbline 3559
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
	.dbline 3561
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
	.dbline 3562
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
	.dbline 3563
; 			}
	xjmp L238
L2737:
	.dbline 3564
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
	breq X1053
	xjmp L2758
X1053:
X616:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1054
	xjmp L2758
X1054:
X617:
	.dbline 3564
	.dbline 3565
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3566
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3567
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
	.dbline 3569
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
	.dbline 3570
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
	.dbline 3572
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
	.dbline 3574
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
	.dbline 3575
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
	.dbline 3576
; 			}
	xjmp L238
L2758:
	.dbline 3577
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
	breq X1055
	xjmp L2779
X1055:
X618:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1056
	xjmp L2779
X1056:
X619:
	.dbline 3577
	.dbline 3578
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3579
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3580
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
	.dbline 3582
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
	.dbline 3583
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
	.dbline 3585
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
	.dbline 3587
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
	.dbline 3588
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
	.dbline 3589
; 			}
	xjmp L238
L2779:
	.dbline 3590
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
	breq X1057
	xjmp L2800
X1057:
X620:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1058
	xjmp L2800
X1058:
X621:
	.dbline 3590
	.dbline 3591
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3592
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3593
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
	.dbline 3595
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
	.dbline 3596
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
	.dbline 3598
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
	.dbline 3600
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
	.dbline 3601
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
	.dbline 3602
; 			}
	xjmp L238
L2800:
	.dbline 3603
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
	breq X1059
	xjmp L2821
X1059:
X622:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1060
	xjmp L2821
X1060:
X623:
	.dbline 3603
	.dbline 3604
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3605
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3606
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
	.dbline 3608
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
	.dbline 3609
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
	.dbline 3611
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
	.dbline 3613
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
	.dbline 3614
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
	.dbline 3615
; 			}
	xjmp L238
L2821:
	.dbline 3616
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
	breq X1061
	xjmp L2842
X1061:
X624:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1062
	xjmp L2842
X1062:
X625:
	.dbline 3616
	.dbline 3617
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3618
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3619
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
	.dbline 3621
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
	.dbline 3622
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
	.dbline 3624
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
	.dbline 3626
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
	.dbline 3627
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
	.dbline 3628
; 			}
	xjmp L238
L2842:
	.dbline 3629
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
	breq X1063
	xjmp L2863
X1063:
X626:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1064
	xjmp L2863
X1064:
X627:
	.dbline 3629
	.dbline 3630
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3631
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3632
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
	.dbline 3634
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
	.dbline 3635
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
	.dbline 3637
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
	.dbline 3639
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
	.dbline 3640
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
	.dbline 3641
; 			}
	xjmp L238
L2863:
	.dbline 3642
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
	breq X1065
	xjmp L2884
X1065:
X628:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1066
	xjmp L2884
X1066:
X629:
	.dbline 3642
	.dbline 3643
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3644
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3645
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
	.dbline 3647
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
	.dbline 3648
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
	.dbline 3650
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
	.dbline 3652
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
	.dbline 3653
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
	.dbline 3654
; 			}
	xjmp L238
L2884:
	.dbline 3655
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
	breq X1067
	xjmp L2905
X1067:
X630:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1068
	xjmp L2905
X1068:
X631:
	.dbline 3655
	.dbline 3656
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3657
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3658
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
	.dbline 3660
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
	.dbline 3661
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
	.dbline 3663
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
	.dbline 3665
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
	.dbline 3666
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
	.dbline 3667
; 			}
	xjmp L238
L2905:
	.dbline 3668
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
	breq X1069
	xjmp L2926
X1069:
X632:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1070
	xjmp L2926
X1070:
X633:
	.dbline 3668
	.dbline 3669
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3670
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3671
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
	.dbline 3673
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
	.dbline 3674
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
	.dbline 3676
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
	.dbline 3678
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
	.dbline 3679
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
	.dbline 3680
; 			}
	xjmp L238
L2926:
	.dbline 3681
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
	breq X1071
	xjmp L2947
X1071:
X634:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1072
	xjmp L2947
X1072:
X635:
	.dbline 3681
	.dbline 3682
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3683
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3684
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
	.dbline 3686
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
	.dbline 3687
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
	.dbline 3689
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
	.dbline 3691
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
	.dbline 3692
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
	.dbline 3693
; 			}
	xjmp L238
L2947:
	.dbline 3695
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
	breq X1073
	xjmp L2968
X1073:
X636:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X1074
	xjmp L2968
X1074:
X637:
	.dbline 3695
	.dbline 3696
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3697
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3698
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
	.dbline 3700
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
	.dbline 3701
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
	.dbline 3703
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
	.dbline 3705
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
	.dbline 3706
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
	.dbline 3707
; 			}
	xjmp L238
L2968:
	.dbline 3708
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
	breq X1075
	xjmp L2989
X1075:
X638:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X1076
	xjmp L2989
X1076:
X639:
	.dbline 3708
	.dbline 3709
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3710
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3711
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
	.dbline 3713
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
	.dbline 3714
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
	.dbline 3716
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
	.dbline 3718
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
	.dbline 3719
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
	.dbline 3720
; 			}
	xjmp L238
L2989:
	.dbline 3721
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
	breq X1077
	xjmp L3010
X1077:
X640:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X1078
	xjmp L3010
X1078:
X641:
	.dbline 3721
	.dbline 3722
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3723
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3724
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
	.dbline 3726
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
	.dbline 3727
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
	.dbline 3729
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
	.dbline 3731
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
	.dbline 3732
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
	.dbline 3733
; 			}
	xjmp L238
L3010:
	.dbline 3734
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
	breq X1079
	xjmp L3031
X1079:
X642:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1080
	xjmp L3031
X1080:
X643:
	.dbline 3734
	.dbline 3735
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3736
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3737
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
	.dbline 3739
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
	.dbline 3740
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
	.dbline 3742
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
	.dbline 3744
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
	.dbline 3745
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
	.dbline 3746
; 			}
	xjmp L238
L3031:
	.dbline 3747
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
	breq X1081
	xjmp L3052
X1081:
X644:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X1082
	xjmp L3052
X1082:
X645:
	.dbline 3747
	.dbline 3748
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3749
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3750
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
	.dbline 3752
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
	.dbline 3753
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
	.dbline 3755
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
	.dbline 3757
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
	.dbline 3758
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
	.dbline 3759
; 			}
	xjmp L238
L3052:
	.dbline 3760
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
	breq X1083
	xjmp L3073
X1083:
X646:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X1084
	xjmp L3073
X1084:
X647:
	.dbline 3760
	.dbline 3761
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3762
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3763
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
	.dbline 3765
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
	.dbline 3766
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
	.dbline 3768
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
	.dbline 3770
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
	.dbline 3771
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
	.dbline 3772
; 			}
	xjmp L238
L3073:
	.dbline 3773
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
	breq X1085
	xjmp L3094
X1085:
X648:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X1086
	xjmp L3094
X1086:
X649:
	.dbline 3773
	.dbline 3774
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3775
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3776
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
	.dbline 3778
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
	.dbline 3779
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
	.dbline 3781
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
	.dbline 3783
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
	.dbline 3784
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
	.dbline 3785
; 			}
	xjmp L238
L3094:
	.dbline 3786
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
	breq X1087
	xjmp L3115
X1087:
X650:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X1088
	xjmp L3115
X1088:
X651:
	.dbline 3786
	.dbline 3787
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3788
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3789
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
	.dbline 3791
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
	.dbline 3792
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
	.dbline 3794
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
	.dbline 3796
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
	.dbline 3797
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
	.dbline 3798
; 			}
	xjmp L238
L3115:
	.dbline 3799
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
	breq X1089
	xjmp L3136
X1089:
X652:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X1090
	xjmp L3136
X1090:
X653:
	.dbline 3799
	.dbline 3800
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3801
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3802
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
	.dbline 3804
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
	.dbline 3805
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
	.dbline 3807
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
	.dbline 3809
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
	.dbline 3810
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
	.dbline 3811
; 			}
	xjmp L238
L3136:
	.dbline 3812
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
	breq X1091
	xjmp L3157
X1091:
X654:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X1092
	xjmp L3157
X1092:
X655:
	.dbline 3812
	.dbline 3813
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3814
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3815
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
	.dbline 3817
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
	.dbline 3818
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
	.dbline 3820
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
	.dbline 3822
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
	.dbline 3823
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
	.dbline 3824
; 			}
	xjmp L238
L3157:
	.dbline 3825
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
	breq X1093
	xjmp L3178
X1093:
X656:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X1094
	xjmp L3178
X1094:
X657:
	.dbline 3825
	.dbline 3826
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3827
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3828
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
	.dbline 3830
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
	.dbline 3831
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
	.dbline 3833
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
	.dbline 3835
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
	.dbline 3836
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
	.dbline 3837
; 			}
	xjmp L238
L3178:
	.dbline 3838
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
	breq X1095
	xjmp L3199
X1095:
X658:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X1096
	xjmp L3199
X1096:
X659:
	.dbline 3838
	.dbline 3839
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3840
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3841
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
	.dbline 3843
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
	.dbline 3844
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
	.dbline 3846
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
	.dbline 3848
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
	.dbline 3849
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
	.dbline 3850
; 			}
	xjmp L238
L3199:
	.dbline 3851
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
	breq X1097
	xjmp L3220
X1097:
X660:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X1098
	xjmp L3220
X1098:
X661:
	.dbline 3851
	.dbline 3852
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3853
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3854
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
	.dbline 3856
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
	.dbline 3857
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
	.dbline 3859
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
	.dbline 3861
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
	.dbline 3862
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
	.dbline 3863
; 			}
	xjmp L238
L3220:
	.dbline 3864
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
	breq X1099
	xjmp L3241
X1099:
X662:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X1100
	xjmp L3241
X1100:
X663:
	.dbline 3864
	.dbline 3865
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3866
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3867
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
	.dbline 3869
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
	.dbline 3870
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
	.dbline 3872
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
	.dbline 3874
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
	.dbline 3875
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
	.dbline 3876
; 			}
	xjmp L238
L3241:
	.dbline 3877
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
	breq X1101
	xjmp L3262
X1101:
X664:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X1102
	xjmp L3262
X1102:
X665:
	.dbline 3877
	.dbline 3878
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3879
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3880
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
	.dbline 3882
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
	.dbline 3883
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
	.dbline 3885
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
	.dbline 3887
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
	.dbline 3888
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
	.dbline 3889
; 			}
	xjmp L238
L3262:
	.dbline 3890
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
	breq X1103
	xjmp L3283
X1103:
X666:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X1104
	xjmp L3283
X1104:
X667:
	.dbline 3890
	.dbline 3891
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3892
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3893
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
	.dbline 3895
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
	.dbline 3896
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
	.dbline 3898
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
	.dbline 3900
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
	.dbline 3901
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
	.dbline 3902
; 			}
	xjmp L238
L3283:
	.dbline 3903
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
	breq X1105
	xjmp L3304
X1105:
X668:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X1106
	xjmp L3304
X1106:
X669:
	.dbline 3903
	.dbline 3904
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3905
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3906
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
	.dbline 3908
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
	.dbline 3909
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
	.dbline 3911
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
	.dbline 3913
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
	.dbline 3914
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
	.dbline 3915
; 			}
	xjmp L238
L3304:
	.dbline 3916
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
	breq X1107
	xjmp L3325
X1107:
X670:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X1108
	xjmp L3325
X1108:
X671:
	.dbline 3916
	.dbline 3917
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3918
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3919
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
	.dbline 3921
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
	.dbline 3922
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
	.dbline 3924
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
	.dbline 3926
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
	.dbline 3927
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
	.dbline 3928
; 			}
	xjmp L238
L3325:
	.dbline 3937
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
	breq X1109
	xjmp L3346
X1109:
X672:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X1110
	xjmp L3346
X1110:
X673:
	.dbline 3937
	.dbline 3938
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3939
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3940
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
	.dbline 3942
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
	.dbline 3943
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
	.dbline 3945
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
	.dbline 3947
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
	.dbline 3948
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
	.dbline 3949
; 			}
	xjmp L238
L3346:
	.dbline 3951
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
	breq X1111
	xjmp L3367
X1111:
X674:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X1112
	xjmp L3367
X1112:
X675:
	.dbline 3951
	.dbline 3952
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3953
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3954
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
	.dbline 3956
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
	.dbline 3957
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
	.dbline 3959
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
	.dbline 3961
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
	.dbline 3962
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
	.dbline 3963
; 			}
	xjmp L238
L3367:
	.dbline 3965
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
	breq X1113
	xjmp L3388
X1113:
X676:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X1114
	xjmp L3388
X1114:
X677:
	.dbline 3965
	.dbline 3966
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3967
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3968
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
	.dbline 3970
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
	.dbline 3971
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
	.dbline 3973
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
	.dbline 3975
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
	.dbline 3976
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
	.dbline 3977
; 			}
	xjmp L238
L3388:
	.dbline 3978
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
	breq X1115
	xjmp L3409
X1115:
X678:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X1116
	xjmp L3409
X1116:
X679:
	.dbline 3978
	.dbline 3979
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3980
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3981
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
	.dbline 3983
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
	.dbline 3984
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
	.dbline 3986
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
	.dbline 3988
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
	.dbline 3989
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
	.dbline 3990
; 			}
	xjmp L238
L3409:
	.dbline 4019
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
	breq X1117
	xjmp L3430
X1117:
X680:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X1118
	xjmp L3430
X1118:
X681:
	.dbline 4019
	.dbline 4020
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4021
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4022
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
	.dbline 4024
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
	.dbline 4025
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
	.dbline 4027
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
	.dbline 4029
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
	.dbline 4030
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
	.dbline 4032
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3430:
	.dbline 4033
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
	breq X1119
	xjmp L3453
X1119:
X682:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X1120
	xjmp L3453
X1120:
X683:
	.dbline 4033
	.dbline 4034
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4035
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4036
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
	.dbline 4038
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
	.dbline 4039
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
	.dbline 4041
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
	.dbline 4043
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
	.dbline 4044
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
	.dbline 4046
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3453:
	.dbline 4047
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
	breq X1121
	xjmp L3476
X1121:
X684:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X1122
	xjmp L3476
X1122:
X685:
	.dbline 4047
	.dbline 4048
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4049
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4050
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
	.dbline 4052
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
	.dbline 4053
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
	.dbline 4055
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
	.dbline 4057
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
	.dbline 4058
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
	.dbline 4060
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3476:
	.dbline 4062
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
	breq X1123
	xjmp L3499
X1123:
X686:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L3499
X687:
	.dbline 4062
	.dbline 4063
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3505
X688:
	.dbline 4063
	.dbline 4064
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 4065
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4066
; 				 }
L3505:
	.dbline 4068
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
	.dbline 4069
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4071
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1124
	xjmp L238
X1124:
X689:
	.dbline 4072
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4073
; 		 	  }
	xjmp L238
L3499:
	.dbline 4075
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
	breq X1125
	xjmp L3509
X1125:
X690:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L3509
X691:
	.dbline 4075
	.dbline 4076
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3515
X692:
	.dbline 4076
	.dbline 4077
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 4078
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4079
; 				 }
L3515:
	.dbline 4081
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
	.dbline 4082
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4084
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1126
	xjmp L238
X1126:
X693:
	.dbline 4085
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4086
; 		 	  }
	xjmp L238
L3509:
	.dbline 4088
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
	breq X1127
	xjmp L3519
X1127:
X694:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L3519
X695:
	.dbline 4088
	.dbline 4089
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3525
X696:
	.dbline 4089
	.dbline 4090
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 4091
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4092
; 				 }
L3525:
	.dbline 4094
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
	.dbline 4095
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4097
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1128
	xjmp L238
X1128:
X697:
	.dbline 4098
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4099
; 		 	  }
	xjmp L238
L3519:
	.dbline 4101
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
	breq X1129
	xjmp L3529
X1129:
X698:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L3529
X699:
	.dbline 4101
	.dbline 4102
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3535
X700:
	.dbline 4102
	.dbline 4103
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 4104
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4105
; 				 }
L3535:
	.dbline 4107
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
	.dbline 4108
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4110
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1130
	xjmp L238
X1130:
X701:
	.dbline 4111
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4112
; 		 	  }
	xjmp L238
L3529:
	.dbline 4119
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
	breq X1131
	xjmp L3539
X1131:
X702:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L3539
X703:
	.dbline 4119
	.dbline 4120
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3545
X704:
	.dbline 4120
	.dbline 4121
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 4122
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4123
; 				 }
L3545:
	.dbline 4125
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
	.dbline 4126
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4128
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1132
	xjmp L238
X1132:
X705:
	.dbline 4129
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4130
; 		 	  }
	xjmp L238
L3539:
	.dbline 4141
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
	.dbline 4143
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4144
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4146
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
	.dbline 4147
; 		 	 }
	.dbline 4148
; 		 break;
	xjmp L238
L3550:
	.dbline 4150
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4151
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
	breq X1133
	xjmp L3551
X1133:
X706:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X1134
	xjmp L3551
X1134:
X707:
	.dbline 4151
	.dbline 4352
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
	.dbline 4353
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4354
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
	.dbline 4356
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
	.dbline 4357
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
	.dbline 4359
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
	.dbline 4361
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
	.dbline 4362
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
	.dbline 4363
; 			}
	xjmp L238
L3551:
	.dbline 4379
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
	breq X1135
	xjmp L3576
X1135:
X708:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X1136
	xjmp L3576
X1136:
X709:
	.dbline 4379
	.dbline 4380
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4381
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4382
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
	.dbline 4384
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
	.dbline 4385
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
	.dbline 4387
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
	.dbline 4389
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
	.dbline 4390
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
	.dbline 4391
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
	.dbline 4392
; 			}
	xjmp L238
L3576:
	.dbline 4422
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
	breq X1137
	xjmp L3603
X1137:
X710:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X1138
	xjmp L3603
X1138:
X711:
	.dbline 4422
	.dbline 4423
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4424
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4425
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
	.dbline 4427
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
	.dbline 4428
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
	.dbline 4430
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
	.dbline 4432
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
	.dbline 4433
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
	.dbline 4435
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3603:
	.dbline 4436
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
	breq X1139
	xjmp L3628
X1139:
X712:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X1140
	xjmp L3628
X1140:
X713:
	.dbline 4436
	.dbline 4437
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4438
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4439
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
	.dbline 4441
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
	.dbline 4442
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
	.dbline 4444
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
	.dbline 4446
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
	.dbline 4447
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
	.dbline 4449
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3628:
	.dbline 4450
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
	breq X1141
	xjmp L3653
X1141:
X714:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X1142
	xjmp L3653
X1142:
X715:
	.dbline 4450
	.dbline 4451
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 4452
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4453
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
	.dbline 4455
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
	.dbline 4456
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
	.dbline 4458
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
	.dbline 4460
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
	.dbline 4461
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
	.dbline 4463
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L238
L3653:
	.dbline 4465
; 		
; 		 else{
	.dbline 4467
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4468
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4470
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
	.dbline 4471
; 		 	 }
	.dbline 4472
; 		 break;
	xjmp L238
L3679:
	.dbline 4475
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4476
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
	brne L3680
X716:
	.dbline 4476
	.dbline 4477
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3684
X717:
	.dbline 4477
	.dbline 4478
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 4479
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4480
; 				 }
L3684:
	.dbline 4482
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
	.dbline 4483
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4485
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1143
	xjmp L238
X1143:
X718:
	.dbline 4486
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4487
; 		 	  }
	xjmp L238
L3680:
	.dbline 4488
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
	brne L3688
X719:
	.dbline 4488
	.dbline 4489
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3692
X720:
	.dbline 4489
	.dbline 4490
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 4491
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4492
; 				 }
L3692:
	.dbline 4494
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
	.dbline 4495
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4497
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1144
	xjmp L238
X1144:
X721:
	.dbline 4498
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4499
; 		 	  }
	xjmp L238
L3688:
	.dbline 4501
; 		 
; 		 else{
	.dbline 4503
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4504
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4506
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
	.dbline 4507
; 			  }
	.dbline 4508
; 		 break;
	xjmp L238
L3697:
	.dbline 4510
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4511
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 4512
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4514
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
	brne L3698
X722:
	.dbline 4514
	.dbline 4516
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
	.dbline 4518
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
	.dbline 4524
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
	.dbline 4527
; #endif
; 
; 			}
	xjmp L238
L3698:
	.dbline 4528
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
	brne L3709
X723:
	.dbline 4528
	.dbline 4530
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
	.dbline 4532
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
	.dbline 4538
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
	.dbline 4540
; #endif
; 	  		}
	xjmp L238
L3709:
	.dbline 4542
; 		 
; 		 else {
	.dbline 4544
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4545
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4547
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
	.dbline 4549
; 		 	 
; 			  }
	.dbline 4550
; 		 break;
	xjmp L238
L3721:
	.dbline 4552
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4553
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
	breq X1145
	xjmp L3722
X1145:
X724:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3722
X725:
	.dbline 4553
	.dbline 4554
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3728
X726:
	.dbline 4554
	.dbline 4555
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 4556
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4557
; 				 }
L3728:
	.dbline 4559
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
	.dbline 4560
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4562
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1146
	xjmp L238
X1146:
X727:
	.dbline 4563
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4564
; 		 	  }
	xjmp L238
L3722:
	.dbline 4565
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
	breq X1147
	xjmp L3732
X1147:
X728:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3732
X729:
	.dbline 4565
	.dbline 4566
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3738
X730:
	.dbline 4566
	.dbline 4567
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 4568
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4569
; 				 }
L3738:
	.dbline 4571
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
	.dbline 4572
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4574
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1148
	xjmp L238
X1148:
X731:
	.dbline 4575
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4576
; 		 	  }
	xjmp L238
L3732:
	.dbline 4577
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
	breq X1149
	xjmp L3742
X1149:
X732:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L3742
X733:
	.dbline 4577
	.dbline 4578
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L3748
X734:
	.dbline 4578
	.dbline 4579
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 4580
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 4581
; 				 }
L3748:
	.dbline 4583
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
	.dbline 4584
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4586
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X1150
	xjmp L238
X1150:
X735:
	.dbline 4587
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 4588
; 		 	  }
	xjmp L238
L3742:
	.dbline 4610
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
	.dbline 4612
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4613
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4615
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
	.dbline 4617
; 		 	 
; 			  }
	.dbline 4618
; 		 break;
	xjmp L238
L3753:
	.dbline 4620
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4621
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
	brne L3754
X736:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3754
X737:
	.dbline 4621
	.dbline 4622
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
	.dbline 4623
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4624
; 		 	}
	xjmp L238
L3754:
	.dbline 4625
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
	brne L3760
X738:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3760
X739:
	.dbline 4625
	.dbline 4626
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
	.dbline 4627
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4628
; 		 	}
	xjmp L238
L3760:
	.dbline 4629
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
	brne L3766
X740:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L3766
X741:
	.dbline 4629
	.dbline 4630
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
	.dbline 4631
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 4632
; 		 	}
	xjmp L238
L3766:
	.dbline 4653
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
	.dbline 4655
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4656
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4658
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
	.dbline 4660
; 		 	 
; 			  } 
	.dbline 4661
; 		 break;
	xjmp L238
L3773:
	.dbline 4663
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4664
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4665
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 4667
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
	.dbline 4668
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 4669
; 		 break;
	xjmp L238
L3775:
	.dbline 4671
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4673
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4674
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4676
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
	.dbline 4677
; 		 break;
	xjmp L238
L3777:
	.dbline 4679
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4681
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4682
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4684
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
	.dbline 4685
; 		 break;
	xjmp L238
L3779:
	.dbline 4687
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4689
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4690
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4692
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
	.dbline 4693
; 		 break;
	xjmp L238
L237:
	.dbline 4696
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 4698
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 4699
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 4701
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
	.dbline 4702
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
	.dbline 4737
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
	.dbline 4738
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4739
;  char *p = "www.ward-beck.com";
	ldi R24,<L3784
	ldi R25,>L3784
	movw R10,R24
	.dbline 4741
;  
;  string_length = strlen("www.ward-beck.com");
	ldi R16,<L3784
	ldi R17,>L3784
	xcall _strlen
	movw R20,R16
	.dbline 4743
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4744
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4745
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4746
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3789
L3788:
	.dbline 4748
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4749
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
	.dbline 4750
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4751
; 	   }
L3789:
	.dbline 4748
	cp R22,R20
	cpc R23,R21
	brlt L3788
X1151:
	.dbline 4752
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4754
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4755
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
L3783:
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
	.dbline 4764
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 4765
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4766
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4767
;  char *p = "Website";
	ldi R24,<L3796
	ldi R25,>L3796
	movw R10,R24
	.dbline 4769
;  
;  string_length = strlen("Website");
	ldi R16,<L3796
	ldi R17,>L3796
	xcall _strlen
	movw R20,R16
	.dbline 4771
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4772
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4773
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4774
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4775
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4776
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4777
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4778
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4779
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4780
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3807
L3806:
	.dbline 4781
;  while (i < string_length){
	.dbline 4782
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
	.dbline 4783
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4784
; 	   }
L3807:
	.dbline 4781
	cp R22,R20
	cpc R23,R21
	brlt L3806
X1152:
	.dbline 4785
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4786
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4787
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4788
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4790
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4791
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
L3795:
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
	.dbline 4798
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 4799
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4800
;  char *p = "Ward-Beck Systems";
	ldi R24,<L3819
	ldi R25,>L3819
	movw R10,R24
	.dbline 4802
;  
;  string_length = strlen("Ward-Beck Systems");
	ldi R16,<L3819
	ldi R17,>L3819
	xcall _strlen
	movw R20,R16
	.dbline 4804
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4805
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4806
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4807
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3824
L3823:
	.dbline 4809
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4810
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
	.dbline 4811
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4812
; 	   }
L3824:
	.dbline 4809
	cp R22,R20
	cpc R23,R21
	brlt L3823
X1153:
	.dbline 4813
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4815
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4816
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
L3818:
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
	.dbline 4826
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
	.dbline 4827
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4828
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4829
;  char *p = "Supplier";
	ldi R24,<L3831
	ldi R25,>L3831
	movw R10,R24
	.dbline 4831
;  
;  string_length = strlen("Supplier");
	ldi R16,<L3831
	ldi R17,>L3831
	xcall _strlen
	movw R20,R16
	.dbline 4833
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4834
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4835
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4836
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4837
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4838
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4839
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4840
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4841
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4842
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3842
L3841:
	.dbline 4843
;  while (i < string_length){
	.dbline 4844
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
	.dbline 4845
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4846
; 	   }
L3842:
	.dbline 4843
	cp R22,R20
	cpc R23,R21
	brlt L3841
X1154:
	.dbline 4847
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4848
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4849
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4850
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4852
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4853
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
L3830:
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
	.dbline 4859
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 4860
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4861
;  char *p = "M6205CR";
	ldi R24,<L3854
	ldi R25,>L3854
	movw R10,R24
	.dbline 4863
;  
;  string_length = strlen("M6205CR");
	ldi R16,<L3854
	ldi R17,>L3854
	xcall _strlen
	movw R20,R16
	.dbline 4865
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4866
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4867
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 4868
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3859
L3858:
	.dbline 4870
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4871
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
	.dbline 4872
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4873
; 	   }
L3859:
	.dbline 4870
	cp R22,R20
	cpc R23,R21
	brlt L3858
X1155:
	.dbline 4874
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4876
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4877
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
L3853:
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
	.dbline 4886
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 4887
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4888
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4889
;  char *p = "Product";
	ldi R24,<L3866
	ldi R25,>L3866
	movw R10,R24
	.dbline 4891
;  
;  string_length = strlen("Product");
	ldi R16,<L3866
	ldi R17,>L3866
	xcall _strlen
	movw R20,R16
	.dbline 4893
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4894
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4895
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 4896
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4897
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4898
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4899
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4900
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4901
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4902
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3877
L3876:
	.dbline 4903
;  while (i < string_length){
	.dbline 4904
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
	.dbline 4905
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4906
; 	   }
L3877:
	.dbline 4903
	cp R22,R20
	cpc R23,R21
	brlt L3876
X1156:
	.dbline 4907
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4908
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4909
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4910
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4912
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4913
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
L3865:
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
	.dbline 4919
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 4920
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4921
;  char *p = "1.00";
	ldi R24,<L3889
	ldi R25,>L3889
	movw R10,R24
	.dbline 4923
;  
;  string_length = strlen("1.00");
	ldi R16,<L3889
	ldi R17,>L3889
	xcall _strlen
	movw R20,R16
	.dbline 4925
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4926
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4927
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 4928
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3894
L3893:
	.dbline 4930
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4931
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L3896
X1157:
	.dbline 4932
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L3897
L3896:
	.dbline 4934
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
L3897:
	.dbline 4935
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4936
; 	   }
L3894:
	.dbline 4930
	cp R22,R20
	cpc R23,R21
	brlt L3893
X1158:
	.dbline 4937
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4939
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4940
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
L3888:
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
	.dbline 4950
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
	.dbline 4951
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4952
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4953
;  char *p = "Software Rev";
	ldi R24,<L3904
	ldi R25,>L3904
	movw R10,R24
	.dbline 4955
;  
;  string_length = strlen("Software Rev");
	ldi R16,<L3904
	ldi R17,>L3904
	xcall _strlen
	movw R20,R16
	.dbline 4957
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4958
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4959
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 4960
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4961
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4962
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4963
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4964
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4965
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4966
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3915
L3914:
	.dbline 4967
;  while (i < string_length){
	.dbline 4968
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
	.dbline 4969
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4970
; 	   }
L3915:
	.dbline 4967
	cp R22,R20
	cpc R23,R21
	brlt L3914
X1159:
	.dbline 4971
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4972
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4973
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4974
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4976
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4977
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
L3903:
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
	.dbline 4989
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
	.dbline 4990
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4991
;  char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
	ldi R24,<L3927
	ldi R25,>L3927
	movw R10,R24
	.dbline 4993
;  
;  string_length = strlen("MD-SDI Embedded Audio Processor w/ VANC Detection");
	ldi R16,<L3927
	ldi R17,>L3927
	xcall _strlen
	movw R20,R16
	.dbline 4995
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4996
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4997
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4998
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3932
L3931:
	.dbline 5000
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 5001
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
	.dbline 5002
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5003
; 	   }
L3932:
	.dbline 5000
	cp R22,R20
	cpc R23,R21
	brlt L3931
X1160:
	.dbline 5004
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5006
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5007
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
L3926:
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
	.dbline 5016
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 5017
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5018
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5019
;  char *p = "Name";
	ldi R24,<L3939
	ldi R25,>L3939
	movw R10,R24
	.dbline 5021
;  
;  string_length = strlen("Name");
	ldi R16,<L3939
	ldi R17,>L3939
	xcall _strlen
	movw R20,R16
	.dbline 5023
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5024
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 5025
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 5026
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5027
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5028
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5029
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 5030
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5031
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5032
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3950
L3949:
	.dbline 5033
;  while (i < string_length){
	.dbline 5034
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
	.dbline 5035
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5036
; 	   }
L3950:
	.dbline 5033
	cp R22,R20
	cpc R23,R21
	brlt L3949
X1161:
	.dbline 5037
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5038
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5039
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5040
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5042
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5043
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
L3938:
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
	.dbline 5063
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
	.dbline 5065
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	.dbline 5065
	std y+59,R1
	std y+58,R0
	.dbline 5065
	clr R20
	clr R21
	.dbline 5066
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5067
;  char *p = "SDI";
	ldi R24,<L3962
	ldi R25,>L3962
	movw R12,R24
	.dbline 5073
;  
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = strlen("SDI");
	ldi R16,<L3962
	ldi R17,>L3962
	xcall _strlen
	movw R22,R16
	.dbline 5075
;  
;  p_entries[0] = "Unlocked";
	ldi R24,<L3963
	ldi R25,>L3963
	std y+21,R25
	std y+20,R24
	.dbline 5076
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+39,R25
	std y+38,R24
	.dbline 5077
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+20
	ldd R17,y+21
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5079
;  
;  p_entries[1] = "SD 525";
	ldi R24,<L3965
	ldi R25,>L3965
	std y+23,R25
	std y+22,R24
	.dbline 5080
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+41,R25
	std y+40,R24
	.dbline 5081
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+22
	ldd R17,y+23
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5083
;  
;  p_entries[2] = "SD 625";
	ldi R24,<L3970
	ldi R25,>L3970
	std y+25,R25
	std y+24,R24
	.dbline 5084
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+43,R25
	std y+42,R24
	.dbline 5085
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+24
	ldd R17,y+25
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 5087
;  
;  p_entries[3] = "HD 1080i/50";
	ldi R24,<L3975
	ldi R25,>L3975
	std y+27,R25
	std y+26,R24
	.dbline 5088
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+45,R25
	std y+44,R24
	.dbline 5089
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+26
	ldd R17,y+27
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 5091
;  
;  p_entries[4] = "HD 1080i/60";
	ldi R24,<L3980
	ldi R25,>L3980
	std y+29,R25
	std y+28,R24
	.dbline 5092
;  value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	std y+47,R25
	std y+46,R24
	.dbline 5093
;  string_length_entries[4] = strlen(p_entries[4]);
	ldd R16,y+28
	ldd R17,y+29
	xcall _strlen
	movw R10,R16
	std y+11,R11
	std y+10,R10
	.dbline 5095
;  
;  p_entries[5] = "HD 1080i/59.94";
	ldi R24,<L3985
	ldi R25,>L3985
	std y+31,R25
	std y+30,R24
	.dbline 5096
;  value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	std y+49,R25
	std y+48,R24
	.dbline 5097
;  string_length_entries[5] = strlen(p_entries[5]);
	ldd R16,y+30
	ldd R17,y+31
	xcall _strlen
	movw R10,R16
	std y+13,R11
	std y+12,R10
	.dbline 5099
;  
;  p_entries[6] = "HD 720p/59.94";
	ldi R24,<L3990
	ldi R25,>L3990
	std y+33,R25
	std y+32,R24
	.dbline 5100
;  value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	std y+51,R25
	std y+50,R24
	.dbline 5101
;  string_length_entries[6] = strlen(p_entries[6]);
	ldd R16,y+32
	ldd R17,y+33
	xcall _strlen
	movw R10,R16
	std y+15,R11
	std y+14,R10
	.dbline 5103
;  
;  p_entries[7] = "HD 720p/60";
	ldi R24,<L3995
	ldi R25,>L3995
	std y+35,R25
	std y+34,R24
	.dbline 5104
;  value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	std y+53,R25
	std y+52,R24
	.dbline 5105
;  string_length_entries[7] = strlen(p_entries[7]);
	ldd R16,y+34
	ldd R17,y+35
	xcall _strlen
	movw R10,R16
	std y+17,R11
	std y+16,R10
	.dbline 5107
;  
;  p_entries[8] = "Locked";
	ldi R24,<L4000
	ldi R25,>L4000
	std y+37,R25
	std y+36,R24
	.dbline 5108
;  value[8] = 0x0800;
	ldi R24,2048
	ldi R25,8
	std y+55,R25
	std y+54,R24
	.dbline 5109
;  string_length_entries[8] = strlen(p_entries[8]);
	ldd R16,y+36
	ldd R17,y+37
	xcall _strlen
	movw R10,R16
	std y+19,R11
	std y+18,R10
	.dbline 5111
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5112
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5113
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 5114
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5115
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5116
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5117
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5118
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5119
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5120
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5121
;  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L4014
L4013:
	.dbline 5122
;  while (i < string_length_parameter){
	.dbline 5123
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
	.dbline 5124
; 	   i++;
	ldd R24,y+56
	ldd R25,y+57
	adiw R24,1
	std y+57,R25
	std y+56,R24
	.dbline 5125
; 	   }
L4014:
	.dbline 5122
	ldd R0,y+56
	ldd R1,y+57
	cp R0,R22
	cpc R1,R23
	brlt L4013
X1162:
	.dbline 5126
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5127
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 5128
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5129
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 5130
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5131
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5132
;  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L4025
L4024:
	.dbline 5133
;  while (j < P21_ENTRIES){
	.dbline 5135
;  	  
; 	  WDR();
	wdr
	.dbline 5136
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,38
	ldd R26,y+58
	ldd R27,y+59
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5137
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,38
	ldd R26,y+58
	ldd R27,y+59
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5138
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+58
	ldd R27,y+59
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 5139
;  	  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L4028
L4027:
	.dbline 5140
; 	  while (i < string_length_entries[j]){
	.dbline 5141
;  	   		WDR();
	wdr
	.dbline 5142
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+56
	ldd R31,y+57
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,20
	ldd R26,y+58
	ldd R27,y+59
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+56
	ldd R27,y+57
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5143
; 	   		i++;
	ldd R24,y+56
	ldd R25,y+57
	adiw R24,1
	std y+57,R25
	std y+56,R24
	.dbline 5144
; 	   		}
L4028:
	.dbline 5140
	movw R24,R28
	adiw R24,2
	ldd R30,y+58
	ldd R31,y+59
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+56
	ldd R1,y+57
	cp R0,R2
	cpc R1,R3
	brge X1165
	xjmp L4027
X1165:
X1163:
	.dbline 5145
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
	.dbline 5146
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5147
; 	  j++;
	ldd R24,y+58
	ldd R25,y+59
	adiw R24,1
	std y+59,R25
	std y+58,R24
	.dbline 5148
;  	  }
L4025:
	.dbline 5133
	ldd R24,y+58
	ldd R25,y+59
	cpi R24,9
	ldi R30,0
	cpc R25,R30
	brge X1166
	xjmp L4024
X1166:
X1164:
	.dbline 5150
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5151
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5153
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5154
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
L3961:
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
	.dbline 5168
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
	.dbline 5170
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 5170
	std y+29,R1
	std y+28,R0
	.dbline 5170
	clr R20
	clr R21
	.dbline 5171
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5172
;  char *p = "External AES Input 1";
	ldi R24,<L4037
	ldi R25,>L4037
	movw R12,R24
	.dbline 5178
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5180
;  
;  p_entries[0] = "Locked";
	ldi R24,<L4000
	ldi R25,>L4000
	std y+11,R25
	std y+10,R24
	.dbline 5181
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 5182
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5184
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L4039
	ldi R25,>L4039
	std y+13,R25
	std y+12,R24
	.dbline 5185
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 5186
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5188
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L4044
	ldi R25,>L4044
	std y+15,R25
	std y+14,R24
	.dbline 5189
;  value[2] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 5190
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 5192
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L4049
	ldi R25,>L4049
	std y+17,R25
	std y+16,R24
	.dbline 5193
;  value[3] = 0x0003;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 5194
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 5197
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5198
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5199
;  *(Current_Message + 2) = 0x02;
	sts _Current_Message+2,R24
	.dbline 5200
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5201
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 5202
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5203
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5204
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5205
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5206
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5207
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4063
L4062:
	.dbline 5208
;  while (i < string_length_parameter){
	.dbline 5209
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
	.dbline 5210
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5211
; 	   }
L4063:
	.dbline 5208
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L4062
X1167:
	.dbline 5212
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5213
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5214
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5215
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5216
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5217
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5218
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4074
L4073:
	.dbline 5219
;  while (j < P22_ENTRIES){
	.dbline 5221
;  	  
; 	  WDR();
	wdr
	.dbline 5222
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,18
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5223
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,18
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5224
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 5225
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4077
L4076:
	.dbline 5226
; 	  while (i < string_length_entries[j]){
	.dbline 5227
;  	   		WDR();
	wdr
	.dbline 5228
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,10
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+26
	ldd R27,y+27
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5229
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5230
; 	   		}
L4077:
	.dbline 5226
	movw R24,R28
	adiw R24,2
	ldd R30,y+28
	ldd R31,y+29
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R2
	cpc R1,R3
	brge X1170
	xjmp L4076
X1170:
X1168:
	.dbline 5231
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
	.dbline 5232
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5233
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 5234
;  	  }
L4074:
	.dbline 5219
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1171
	xjmp L4073
X1171:
X1169:
	.dbline 5236
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5237
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5239
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5240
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
L4036:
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
	.dbline 5254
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
	.dbline 5256
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 5256
	std y+29,R1
	std y+28,R0
	.dbline 5256
	clr R20
	clr R21
	.dbline 5257
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5258
;  char *p = "External AES Input 2";
	ldi R24,<L4086
	ldi R25,>L4086
	movw R12,R24
	.dbline 5264
;  
;  int string_length_entries[P23_ENTRIES];
;  int value[P23_ENTRIES];
;  char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5266
;  
;  p_entries[0] = "Locked";
	ldi R24,<L4000
	ldi R25,>L4000
	std y+11,R25
	std y+10,R24
	.dbline 5267
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 5268
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5270
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L4039
	ldi R25,>L4039
	std y+13,R25
	std y+12,R24
	.dbline 5271
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 5272
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5274
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L4044
	ldi R25,>L4044
	std y+15,R25
	std y+14,R24
	.dbline 5275
;  value[2] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 5276
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 5278
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L4049
	ldi R25,>L4049
	std y+17,R25
	std y+16,R24
	.dbline 5279
;  value[3] = 0x0003;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 5280
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 5283
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5284
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5285
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 5286
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5287
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5288
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5289
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5290
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5291
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5292
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5293
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4109
L4108:
	.dbline 5294
;  while (i < string_length_parameter){
	.dbline 5295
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
	.dbline 5296
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5297
; 	   }
L4109:
	.dbline 5294
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L4108
X1172:
	.dbline 5298
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5299
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5300
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5301
;  *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5302
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5303
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5304
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4120
L4119:
	.dbline 5305
;  while (j < P23_ENTRIES){
	.dbline 5307
;  	  
; 	  WDR();
	wdr
	.dbline 5308
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,18
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5309
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,18
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5310
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 5311
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L4123
L4122:
	.dbline 5312
; 	  while (i < string_length_entries[j]){
	.dbline 5313
;  	   		WDR();
	wdr
	.dbline 5314
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,10
	ldd R26,y+28
	ldd R27,y+29
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+26
	ldd R27,y+27
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5315
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 5316
; 	   		}
L4123:
	.dbline 5312
	movw R24,R28
	adiw R24,2
	ldd R30,y+28
	ldd R31,y+29
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R2
	cpc R1,R3
	brge X1175
	xjmp L4122
X1175:
X1173:
	.dbline 5317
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
	.dbline 5318
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5319
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 5320
;  	  }
L4120:
	.dbline 5305
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1176
	xjmp L4119
X1176:
X1174:
	.dbline 5322
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5323
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5325
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5326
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
L4085:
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
	.dbline 5339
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
	.dbline 5341
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5341
	std y+17,R1
	std y+16,R0
	.dbline 5341
	clr R20
	clr R21
	.dbline 5342
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5343
;  char *p = "VANC";
	ldi R24,<L4132
	ldi R25,>L4132
	movw R12,R24
	.dbline 5349
;  
;  int string_length_entries[P2D_ENTRIES];
;  int value[P2D_ENTRIES];
;  char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5351
;  
;  p_entries[0] = "Not Detected";
	ldi R24,<L4133
	ldi R25,>L4133
	std y+7,R25
	std y+6,R24
	.dbline 5352
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 5353
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5355
;  
;  p_entries[1] = "Detected";
	ldi R24,<L4135
	ldi R25,>L4135
	std y+9,R25
	std y+8,R24
	.dbline 5356
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+13,R25
	std y+12,R24
	.dbline 5357
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5359
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5360
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5361
;  *(Current_Message + 2) = 0x0D;
	ldi R24,13
	sts _Current_Message+2,R24
	.dbline 5362
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5363
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5364
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5365
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5366
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5367
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5368
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5369
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4149
L4148:
	.dbline 5370
;  while (i < string_length_parameter){
	.dbline 5371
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
	.dbline 5372
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5373
; 	   }
L4149:
	.dbline 5370
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L4148
X1177:
	.dbline 5374
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5375
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 5376
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5377
;  *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5378
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5379
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5380
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4160
L4159:
	.dbline 5381
;  while (j < P23_ENTRIES){
	.dbline 5383
;  	  
; 	  WDR();
	wdr
	.dbline 5384
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,10
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5385
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,10
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5386
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 5387
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4163
L4162:
	.dbline 5388
; 	  while (i < string_length_entries[j]){
	.dbline 5389
;  	   		WDR();
	wdr
	.dbline 5390
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,6
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+14
	ldd R27,y+15
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5391
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5392
; 	   		}
L4163:
	.dbline 5388
	movw R24,R28
	adiw R24,2
	ldd R30,y+16
	ldd R31,y+17
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R2
	cpc R1,R3
	brge X1180
	xjmp L4162
X1180:
X1178:
	.dbline 5393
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
	.dbline 5394
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5395
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 5396
;  	  }
L4160:
	.dbline 5381
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1181
	xjmp L4159
X1181:
X1179:
	.dbline 5398
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5399
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5401
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5402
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
L4131:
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
	.dbline 5411
; }
; /******************************************************************************
; const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x07, 0xff, 0,1};
; */
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
	.dbline 5413
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5413
	.dbline 5413
	.dbline 5414
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 5415
;  char *p = "VANC Line Number";
	ldi R24,<L4172
	ldi R25,>L4172
	movw R14,R24
	.dbline 5422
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
	.dbline 5424
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 5425
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 5426
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5428
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5429
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5430
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 5431
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 5432
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5433
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5434
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5435
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5436
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5437
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5438
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4183
L4182:
	.dbline 5439
;  while (i < string_length_parameter){
	.dbline 5440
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
	.dbline 5441
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5442
; 	   }
L4183:
	.dbline 5439
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4182
X1182:
	.dbline 5443
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5444
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5445
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 5446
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
	.dbline 5447
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 5448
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
	.dbline 5449
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 5450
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
	.dbline 5451
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 5453
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 5455
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5456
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
L4171:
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
	.dbline 5467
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
	.dbline 5468
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5469
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5470
;  char *p = "Embedded Audio";
	ldi R24,<L4208
	ldi R25,>L4208
	movw R10,R24
	.dbline 5472
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5474
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5475
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5476
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 5477
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5478
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5479
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5480
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 5481
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5482
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5483
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4219
L4218:
	.dbline 5484
;  while (i < string_length){
	.dbline 5485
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
	.dbline 5486
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5487
; 	   }
L4219:
	.dbline 5484
	cp R22,R20
	cpc R23,R21
	brlt L4218
X1183:
	.dbline 5488
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5489
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5490
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5491
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5493
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5494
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
L4207:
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
	.dbline 5502
; }
; /*****************************************************************************
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; */
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
; {
	.dbline 5503
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5504
;  char *p = "EEPP  ----  ----  ----";
	ldi R24,<L4231
	ldi R25,>L4231
	movw R10,R24
	.dbline 5506
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5508
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5509
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5510
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 5511
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4236
L4235:
	.dbline 5513
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 5514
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
	.dbline 5515
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5516
; 	   }
L4236:
	.dbline 5513
	cp R22,R20
	cpc R23,R21
	brlt L4235
X1184:
	.dbline 5517
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5519
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5520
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
L4230:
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
	.dbline 5556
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
	.dbline 5558
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	.dbline 5558
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	std z+1,R1
	std z+0,R0
	.dbline 5558
	clr R20
	clr R21
	.dbline 5559
;  char version_number = 0;
	clr R14
	.dbline 5560
;  char *p = "Configuration";
	ldi R24,<L4243
	ldi R25,>L4243
	movw R12,R24
	.dbline 5566
;  
;  int string_length_entries[P210_ENTRIES];
;  int value[P210_ENTRIES];
;  char *p_entries[P210_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5568
;  
;  p_entries[0] = "5.1+2";
	ldi R24,<L4244
	ldi R25,>L4244
	std y+3,R25
	std y+2,R24
	.dbline 5569
;  value[0] = 0;
	clr R2
	clr R3
	movw R30,R28
	subi R30,158  ; addi 98
	sbci R31,255
	std z+1,R3
	std z+0,R2
	.dbline 5570
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+2
	ldd R17,y+3
	xcall _strlen
	std y+51,R17
	std y+50,R16
	.dbline 5572
;  
;  p_entries[1] = "5.1+1+1";
	ldi R24,<L4246
	ldi R25,>L4246
	std y+5,R25
	std y+4,R24
	.dbline 5573
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5574
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+4
	ldd R17,y+5
	xcall _strlen
	movw R10,R16
	std y+53,R11
	std y+52,R10
	.dbline 5576
;  
;  p_entries[2] = "4+4";
	ldi R24,<L4251
	ldi R25,>L4251
	std y+7,R25
	std y+6,R24
	.dbline 5577
;  value[2] = 2;
	ldi R24,2
	ldi R25,0
	movw R30,R28
	subi R30,154  ; addi 102
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5578
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	movw R10,R16
	std y+55,R11
	std y+54,R10
	.dbline 5580
;  
;  p_entries[3] = "4+2+2";
	ldi R24,<L4256
	ldi R25,>L4256
	std y+9,R25
	std y+8,R24
	.dbline 5581
;  value[3] = 3;
	ldi R24,3
	ldi R25,0
	movw R30,R28
	subi R30,152  ; addi 104
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5582
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+57,R11
	std y+56,R10
	.dbline 5584
;  
;  p_entries[4] = "4+2+1+1";
	ldi R24,<L4261
	ldi R25,>L4261
	std y+11,R25
	std y+10,R24
	.dbline 5585
;  value[4] = 4;
	ldi R24,4
	ldi R25,0
	movw R30,R28
	subi R30,150  ; addi 106
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5586
;  string_length_entries[4] = strlen(p_entries[4]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	movw R10,R16
	std y+59,R11
	std y+58,R10
	.dbline 5588
;  
;  p_entries[5] = "4+4x1";
	ldi R24,<L4266
	ldi R25,>L4266
	std y+13,R25
	std y+12,R24
	.dbline 5589
;  value[5] = 5;
	ldi R24,5
	ldi R25,0
	movw R30,R28
	subi R30,148  ; addi 108
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5590
;  string_length_entries[5] = strlen(p_entries[5]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+61,R11
	std y+60,R10
	.dbline 5592
;  
;  p_entries[6] = "4x2";
	ldi R24,<L4271
	ldi R25,>L4271
	std y+15,R25
	std y+14,R24
	.dbline 5593
;  value[6] = 6;
	ldi R24,6
	ldi R25,0
	movw R30,R28
	subi R30,146  ; addi 110
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5594
;  string_length_entries[6] = strlen(p_entries[6]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+63,R11
	std y+62,R10
	.dbline 5596
;  
;  p_entries[7] = "3x2+2x1";
	ldi R24,<L4276
	ldi R25,>L4276
	std y+17,R25
	std y+16,R24
	.dbline 5597
;  value[7] = 7;
	ldi R24,7
	ldi R25,0
	movw R30,R28
	subi R30,144  ; addi 112
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5598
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
	.dbline 5600
;  
;  p_entries[8] = "2x2+4x2";
	ldi R24,<L4281
	ldi R25,>L4281
	std y+19,R25
	std y+18,R24
	.dbline 5601
;  value[8] = 8;
	ldi R24,8
	ldi R25,0
	movw R30,R28
	subi R30,142  ; addi 114
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5602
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
	.dbline 5604
;  
;  p_entries[9] = "2+5x1";
	ldi R24,<L4286
	ldi R25,>L4286
	std y+21,R25
	std y+20,R24
	.dbline 5605
;  value[9] = 9;
	ldi R24,9
	ldi R25,0
	movw R30,R28
	subi R30,140  ; addi 116
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5606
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
	.dbline 5608
;  
;  p_entries[10] = "8x1";
	ldi R24,<L4291
	ldi R25,>L4291
	std y+23,R25
	std y+22,R24
	.dbline 5609
;  value[10] = 2;
	ldi R24,2
	ldi R25,0
	movw R30,R28
	subi R30,138  ; addi 118
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5610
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
	.dbline 5612
;  
;  p_entries[11] = "5.1";
	ldi R24,<L4296
	ldi R25,>L4296
	std y+25,R25
	std y+24,R24
	.dbline 5613
;  value[11] = 11;
	ldi R24,11
	ldi R25,0
	movw R30,R28
	subi R30,136  ; addi 120
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5614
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
	.dbline 5616
;  
;  p_entries[12] = "4+2";
	ldi R24,<L4301
	ldi R25,>L4301
	std y+27,R25
	std y+26,R24
	.dbline 5617
;  value[12] = 12;
	ldi R24,12
	ldi R25,0
	movw R30,R28
	subi R30,134  ; addi 122
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5618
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
	.dbline 5620
;  
;  p_entries[13] = "4+2x1";
	ldi R24,<L4306
	ldi R25,>L4306
	std y+29,R25
	std y+28,R24
	.dbline 5621
;  value[13] = 13;
	ldi R24,13
	ldi R25,0
	movw R30,R28
	subi R30,132  ; addi 124
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5622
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
	.dbline 5624
;  
;  p_entries[14] = "3x2";
	ldi R24,<L4311
	ldi R25,>L4311
	std y+31,R25
	std y+30,R24
	.dbline 5625
;  value[14] = 14;
	ldi R24,14
	ldi R25,0
	movw R30,R28
	subi R30,130  ; addi 126
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5626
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
	.dbline 5628
;  
;  p_entries[15] = "2x2+2x1";
	ldi R24,<L4316
	ldi R25,>L4316
	std y+33,R25
	std y+32,R24
	.dbline 5629
;  value[15] = 15;
	ldi R24,15
	ldi R25,0
	movw R30,R28
	subi R30,128  ; addi 128
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5630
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
	.dbline 5632
;  
;  p_entries[16] = "2+4x1";
	ldi R24,<L4321
	ldi R25,>L4321
	std y+35,R25
	std y+34,R24
	.dbline 5633
;  value[16] = 16;
	ldi R24,16
	ldi R25,0
	movw R30,R28
	subi R30,126  ; addi 130
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5634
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
	.dbline 5636
;  
;  p_entries[17] = "5x1";
	ldi R24,<L4326
	ldi R25,>L4326
	std y+37,R25
	std y+36,R24
	.dbline 5637
;  value[17] = 17;
	ldi R24,17
	ldi R25,0
	movw R30,R28
	subi R30,124  ; addi 132
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5638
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
	.dbline 5640
;  
;  p_entries[18] = "4";
	ldi R24,<L4331
	ldi R25,>L4331
	std y+39,R25
	std y+38,R24
	.dbline 5641
;  value[18] = 18;
	ldi R24,18
	ldi R25,0
	movw R30,R28
	subi R30,122  ; addi 134
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5642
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
	.dbline 5644
;  
;  p_entries[19] = "2+2";
	ldi R24,<L4336
	ldi R25,>L4336
	std y+41,R25
	std y+40,R24
	.dbline 5645
;  value[19] = 19;
	ldi R24,19
	ldi R25,0
	movw R30,R28
	subi R30,120  ; addi 136
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5646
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
	.dbline 5648
;  
;  p_entries[20] = "2+2x1";
	ldi R24,<L4341
	ldi R25,>L4341
	std y+43,R25
	std y+42,R24
	.dbline 5649
;  value[20] = 20;
	ldi R24,20
	ldi R25,0
	movw R30,R28
	subi R30,118  ; addi 138
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5650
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
	.dbline 5652
;  
;  p_entries[21] = "4x1";
	ldi R24,<L4346
	ldi R25,>L4346
	std y+45,R25
	std y+44,R24
	.dbline 5653
;  value[21] = 21;
	ldi R24,21
	ldi R25,0
	movw R30,R28
	subi R30,116  ; addi 140
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5654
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
	.dbline 5656
;  
;  p_entries[22] = "7.1";
	ldi R24,<L4351
	ldi R25,>L4351
	std y+47,R25
	std y+46,R24
	.dbline 5657
;  value[22] = 22;
	ldi R24,22
	ldi R25,0
	movw R30,R28
	subi R30,114  ; addi 142
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5658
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
	.dbline 5660
;  
;  p_entries[23] = "7.1 Screen";
	ldi R24,<L4356
	ldi R25,>L4356
	std y+49,R25
	std y+48,R24
	.dbline 5661
;  value[23] = 23;
	ldi R24,23
	ldi R25,0
	movw R30,R28
	subi R30,112  ; addi 144
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5662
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
	.dbline 5664
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5665
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5666
;  *(Current_Message + 2) = 0x10;
	ldi R24,16
	sts _Current_Message+2,R24
	.dbline 5667
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5668
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5669
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5670
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5671
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5672
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 5673
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5674
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L4370
L4369:
	.dbline 5675
;  while (i < string_length_parameter){
	.dbline 5676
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
	.dbline 5677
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
	.dbline 5678
; 	   }
L4370:
	.dbline 5675
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	cp R0,R22
	cpc R1,R23
	brlt L4369
X1185:
	.dbline 5679
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5680
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5681
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5682
;  *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,24
	std z+0,R24
	.dbline 5683
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5684
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5685
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L4381
L4380:
	.dbline 5686
;  while (j < P210_ENTRIES){
	.dbline 5688
;  	  
; 	  WDR();
	wdr
	.dbline 5689
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	subi R24,158  ; offset = 98
	sbci R25,255
	push R30
	push R31
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5690
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	subi R24,158  ; offset = 98
	sbci R25,255
	push R30
	push R31
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5691
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,50
	push R30
	push R31
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 5692
;  	  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L4384
L4383:
	.dbline 5693
; 	  while (i < string_length_entries[j]){
	.dbline 5694
;  	   		WDR();
	wdr
	.dbline 5695
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R26,R28
	subi R26,110  ; addi 146
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	push R30
	push R31
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	push R30
	push R31
	movw R30,R28
	subi R30,110  ; addi 146
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5696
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
	.dbline 5697
; 	   		}
L4384:
	.dbline 5693
	movw R24,R28
	adiw R24,50
	movw R26,R28
	subi R26,108  ; addi 148
	sbci R27,255
	ld R30,x+
	ld R31,x
	lsl R30
	rol R31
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
	brge X1188
	xjmp L4383
X1188:
X1186:
	.dbline 5698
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
	.dbline 5699
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5700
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
	.dbline 5701
;  	  }
L4381:
	.dbline 5686
	movw R30,R28
	subi R30,108  ; addi 148
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	cpi R24,24
	ldi R30,0
	cpc R25,R30
	brge X1189
	xjmp L4380
X1189:
X1187:
	.dbline 5703
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5704
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5706
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5707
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
L4242:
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
	.dbline 5720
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
	.dbline 5722
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5722
	std y+17,R1
	std y+16,R0
	.dbline 5722
	clr R20
	clr R21
	.dbline 5723
;  char version_number = 0;
	clr R14
	.dbline 5724
;  char *p = "Frame Rate";
	ldi R24,<L4393
	ldi R25,>L4393
	movw R12,R24
	.dbline 5730
;  
;  int string_length_entries[P214_ENTRIES];
;  int value[P214_ENTRIES];
;  char *p_entries[P214_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5732
;  
;  p_entries[0] = "29.97";
	ldi R24,<L4394
	ldi R25,>L4394
	std y+7,R25
	std y+6,R24
	.dbline 5733
;  value[0] = 0;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5734
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 5736
;  
;  p_entries[1] = "30";
	ldi R24,<L4396
	ldi R25,>L4396
	std y+9,R25
	std y+8,R24
	.dbline 5737
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+13,R25
	std y+12,R24
	.dbline 5738
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 5740
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5741
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5742
;  *(Current_Message + 2) = 0x14;
	ldi R24,20
	sts _Current_Message+2,R24
	.dbline 5743
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5744
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5745
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5746
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5747
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5748
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 5749
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5750
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4410
L4409:
	.dbline 5751
;  while (i < string_length_parameter){
	.dbline 5752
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
	.dbline 5753
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5754
; 	   }
L4410:
	.dbline 5751
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L4409
X1190:
	.dbline 5755
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5756
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5757
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5758
;  *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5759
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5760
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5761
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4421
L4420:
	.dbline 5762
;  while (j < P214_ENTRIES){
	.dbline 5764
;  	  
; 	  WDR();
	wdr
	.dbline 5765
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,10
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	std z+0,R2
	.dbline 5766
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,10
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5767
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,2
	movw R24,R28
	adiw R24,2
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 5768
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4424
L4423:
	.dbline 5769
; 	  while (i < string_length_entries[j]){
	.dbline 5770
;  	   		WDR();
	wdr
	.dbline 5771
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,6
	ldd R26,y+16
	ldd R27,y+17
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+14
	ldd R27,y+15
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5772
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5773
; 	   		}
L4424:
	.dbline 5769
	movw R24,R28
	adiw R24,2
	ldd R30,y+16
	ldd R31,y+17
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R2
	cpc R1,R3
	brge X1193
	xjmp L4423
X1193:
X1191:
	.dbline 5774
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
	.dbline 5775
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5776
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 5777
;  	  }
L4421:
	.dbline 5762
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X1194
	xjmp L4420
X1194:
X1192:
	.dbline 5779
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5780
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5782
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5783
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
L4392:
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
	.dbline 5795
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
	.dbline 5797
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5797
	.dbline 5797
	.dbline 5798
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 5799
;  char *p = "Revision id";
	ldi R24,<L4433
	ldi R25,>L4433
	movw R14,R24
	.dbline 5806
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
	.dbline 5808
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 5809
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 5810
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5812
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5813
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5814
;  *(Current_Message + 2) = 0x15;
	ldi R24,21
	sts _Current_Message+2,R24
	.dbline 5815
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 5816
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5817
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5818
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5819
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5820
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5821
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5822
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4444
L4443:
	.dbline 5823
;  while (i < string_length_parameter){
	.dbline 5824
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
	.dbline 5825
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5826
; 	   }
L4444:
	.dbline 5823
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4443
X1195:
	.dbline 5827
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5828
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5829
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 5830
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
	.dbline 5831
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 5832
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
	.dbline 5833
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 5834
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
	.dbline 5835
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 5837
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 5839
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5840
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
L4432:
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
	.dbline 5852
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
	.dbline 5854
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 5854
	.dbline 5854
	.dbline 5855
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 5856
;  char *p = "Originator id";
	ldi R24,<L4469
	ldi R25,>L4469
	movw R14,R24
	.dbline 5863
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
	.dbline 5865
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 5866
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 5867
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5869
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5870
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 5871
;  *(Current_Message + 2) = 0x16;
	ldi R24,22
	sts _Current_Message+2,R24
	.dbline 5872
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 5873
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 5874
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 5875
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5876
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5877
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 5878
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5879
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4480
L4479:
	.dbline 5880
;  while (i < string_length_parameter){
	.dbline 5881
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
	.dbline 5882
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 5883
; 	   }
L4480:
	.dbline 5880
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4479
X1196:
	.dbline 5884
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5885
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5886
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 5887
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
	.dbline 5888
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 5889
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
	.dbline 5890
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 5891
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
	.dbline 5892
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 5894
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 5896
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5897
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
L4468:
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
	.dbline 5906
; }
; /***********************************************************************************
; // Product ID 
; const char Parameter51_Message[] = {0x00, 0x05, 0x1, 18, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL, NULL_CONSTRAINT, 0};
; */
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_51(void)
; {
	.dbline 5907
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5908
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5909
;  char *p = "Raw Data";
	ldi R24,<L4505
	ldi R25,>L4505
	movw R10,R24
	.dbline 5911
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5913
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5914
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5915
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 5916
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5917
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5918
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5919
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5920
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5921
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5922
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4516
L4515:
	.dbline 5923
;  while (i < string_length){
	.dbline 5924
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
	.dbline 5925
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5926
; 	   }
L4516:
	.dbline 5923
	cp R22,R20
	cpc R23,R21
	brlt L4515
X1197:
	.dbline 5927
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5928
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5929
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5930
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5932
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5933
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
L4504:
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
	.dbline 5942
; }
; /***************************************************************************************
; // Product ID 
; const char Parameter52_Message[] = {0x00, 0x05, 0x2, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
; */
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52(void)
; {
	.dbline 5943
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5944
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5945
;  char *p = "PGM 3";
	ldi R24,<L4528
	ldi R25,>L4528
	movw R10,R24
	.dbline 5947
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5949
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5950
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5951
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 5952
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5953
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5954
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5955
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5956
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5957
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5958
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4539
L4538:
	.dbline 5959
;  while (i < string_length){
	.dbline 5960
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
	.dbline 5961
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5962
; 	   }
L4539:
	.dbline 5959
	cp R22,R20
	cpc R23,R21
	brlt L4538
X1198:
	.dbline 5963
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5964
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5965
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5966
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5968
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5969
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
L4527:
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
	.dbline 5978
; }
; /******************************************************************************
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
; */
; #define P53_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_53(void)
; {
	.dbline 5979
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5980
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5981
;  char *p = "Dolby E";
	ldi R24,<L4551
	ldi R25,>L4551
	movw R10,R24
	.dbline 5983
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5985
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5986
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5987
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 5988
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5989
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5990
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5991
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5992
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5993
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5994
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4562
L4561:
	.dbline 5995
;  while (i < string_length){
	.dbline 5996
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
	.dbline 5997
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5998
; 	   }
L4562:
	.dbline 5995
	cp R22,R20
	cpc R23,R21
	brlt L4561
X1199:
	.dbline 5999
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6000
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6001
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6002
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6004
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6005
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
L4550:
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
	.dbline 6014
; }
; /**************************************************************************
; // Product ID 
; const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P54_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_54(void)
; {
	.dbline 6015
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6016
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6017
;  char *p = "PGM 1";
	ldi R24,<L4574
	ldi R25,>L4574
	movw R10,R24
	.dbline 6019
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6021
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6022
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6023
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 6024
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6025
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6026
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6027
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6028
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6029
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6030
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4585
L4584:
	.dbline 6031
;  while (i < string_length){
	.dbline 6032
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
	.dbline 6033
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6034
; 	   }
L4585:
	.dbline 6031
	cp R22,R20
	cpc R23,R21
	brlt L4584
X1200:
	.dbline 6035
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6036
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6037
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6038
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6040
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6041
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
L4573:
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
	.dbline 6050
; }
; /******************************************************************************
; // Product ID 
; const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P55_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_55(void)
; {
	.dbline 6051
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6052
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6053
;  char *p = "PGM 2";
	ldi R24,<L4597
	ldi R25,>L4597
	movw R10,R24
	.dbline 6055
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6057
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6058
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6059
;  *(Current_Message + 2) = 0x05;
	sts _Current_Message+2,R24
	.dbline 6060
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6061
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6062
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6063
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6064
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6065
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6066
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4608
L4607:
	.dbline 6067
;  while (i < string_length){
	.dbline 6068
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
	.dbline 6069
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6070
; 	   }
L4608:
	.dbline 6067
	cp R22,R20
	cpc R23,R21
	brlt L4607
X1201:
	.dbline 6071
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6072
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6073
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6074
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6076
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6077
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
L4596:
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
	.dbline 6086
; }
; /*****************************************************************************
; // Product ID 
; const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P56_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_56(void)
; {
	.dbline 6087
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6088
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6089
;  char *p = "PGM 3";
	ldi R24,<L4528
	ldi R25,>L4528
	movw R10,R24
	.dbline 6091
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6093
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6094
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6095
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 6096
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6097
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6098
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6099
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6100
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6101
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 6102
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4630
L4629:
	.dbline 6103
;  while (i < string_length){
	.dbline 6104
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
	.dbline 6105
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6106
; 	   }
L4630:
	.dbline 6103
	cp R22,R20
	cpc R23,R21
	brlt L4629
X1202:
	.dbline 6107
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6108
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6109
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6110
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6112
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6113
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
L4619:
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
	.dbline 6122
; }
; /******************************************************************************
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; */
; #define P57_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_57(void)
; {
	.dbline 6123
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6124
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6125
;  char *p = "PGM 4";
	ldi R24,<L4642
	ldi R25,>L4642
	movw R10,R24
	.dbline 6127
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6129
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6130
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6131
;  *(Current_Message + 2) = 0x07;
	ldi R24,7
	sts _Current_Message+2,R24
	.dbline 6132
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6133
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 6134
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6135
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6136
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6137
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6138
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4653
L4652:
	.dbline 6139
;  while (i < string_length){
	.dbline 6140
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
	.dbline 6141
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6142
; 	   }
L4653:
	.dbline 6139
	cp R22,R20
	cpc R23,R21
	brlt L4652
X1203:
	.dbline 6143
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6144
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6145
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6146
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6148
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6149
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
L4641:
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
	.dbline 6154
; }
; /*******************************************************************************/
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_58(void)
; {
	.dbline 6155
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6156
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6157
;  char *p = "PGM 3";
	ldi R24,<L4528
	ldi R25,>L4528
	movw R10,R24
	.dbline 6159
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6161
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6162
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6163
;  *(Current_Message + 2) = 0x08;
	ldi R24,8
	sts _Current_Message+2,R24
	.dbline 6164
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6165
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6166
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6167
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6168
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6169
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6170
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4675
L4674:
	.dbline 6171
;  while (i < string_length){
	.dbline 6172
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
	.dbline 6173
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6174
; 	   }
L4675:
	.dbline 6171
	cp R22,R20
	cpc R23,R21
	brlt L4674
X1204:
	.dbline 6175
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6176
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6177
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6178
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6180
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6181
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
L4664:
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
	.dbline 6186
; }
; /*******************************************************************************/
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_59(void)
; {
	.dbline 6187
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6188
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6189
;  char *p = "PGM 4";
	ldi R24,<L4642
	ldi R25,>L4642
	movw R10,R24
	.dbline 6191
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6193
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6194
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 6195
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 6196
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6197
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6198
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6199
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6200
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6201
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 6202
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L4697
L4696:
	.dbline 6203
;  while (i < string_length){
	.dbline 6204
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
	.dbline 6205
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6206
; 	   }
L4697:
	.dbline 6203
	cp R22,R20
	cpc R23,R21
	brlt L4696
X1205:
	.dbline 6207
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6208
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6209
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6210
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 6212
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6213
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
L4686:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_62_72 _MESSAGE_CREATOR_PARAMETER_62_72 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+40
;           OID2 -> y+54
;           OID1 -> y+52
	.even
_MESSAGE_CREATOR_PARAMETER_62_72::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,42
	.dbline -1
	.dbline 6279
; }
; 
; /*********************************************************************************
; // DIALNORM
; const char Parameter61_Message[] = {0x00, 0x06, 0x01, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXTBOX, 11, chP, chr, cho, chg, chr, cha, chm, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; 
; #define P61_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Program id";
;  
;  int string_length_entries[P61_ENTRIES];
;  int value[P61_ENTRIES];
;  char *p_entries[P61_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /*******************************************************************************
; // DIALNORM
; const char Parameter62_Message[] = {0x00, 0x06, 0x02, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, cha, cht, cha, chr, cha, cht, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; */
; #define P62_ENTRIES 19
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6281
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	.dbline 6281
	clr R10
	clr R11
	.dbline 6281
	clr R20
	clr R21
	.dbline 6282
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6283
;  char *p = "ac3_datarate";
	ldi R24,<L4709
	ldi R25,>L4709
	movw R12,R24
	.dbline 6288
;  
;  char *p_entries[P62_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6290
;  
;  p_entries[0] = "32 kbps";
	ldi R24,<L4710
	ldi R25,>L4710
	std y+3,R25
	std y+2,R24
	.dbline 6291
;  p_entries[1] = "40 kbps";
	ldi R24,<L4712
	ldi R25,>L4712
	std y+5,R25
	std y+4,R24
	.dbline 6292
;  p_entries[2] = "48 kbps";
	ldi R24,<L4714
	ldi R25,>L4714
	std y+7,R25
	std y+6,R24
	.dbline 6293
;  p_entries[3] = "56 kbps";
	ldi R24,<L4716
	ldi R25,>L4716
	std y+9,R25
	std y+8,R24
	.dbline 6294
;  p_entries[4] = "64 kbps";
	ldi R24,<L4718
	ldi R25,>L4718
	std y+11,R25
	std y+10,R24
	.dbline 6295
;  p_entries[5] = "80 kbps";
	ldi R24,<L4720
	ldi R25,>L4720
	std y+13,R25
	std y+12,R24
	.dbline 6296
;  p_entries[6] = "96 kbps";
	ldi R24,<L4722
	ldi R25,>L4722
	std y+15,R25
	std y+14,R24
	.dbline 6297
;  p_entries[7] = "112 kbps";
	ldi R24,<L4724
	ldi R25,>L4724
	std y+17,R25
	std y+16,R24
	.dbline 6298
;  p_entries[8] = "128 kbps";
	ldi R24,<L4726
	ldi R25,>L4726
	std y+19,R25
	std y+18,R24
	.dbline 6299
;  p_entries[9] = "160 kbps";
	ldi R24,<L4728
	ldi R25,>L4728
	std y+21,R25
	std y+20,R24
	.dbline 6300
;  p_entries[10] = "192 kbps";
	ldi R24,<L4730
	ldi R25,>L4730
	std y+23,R25
	std y+22,R24
	.dbline 6301
;  p_entries[11] = "224 kbps";
	ldi R24,<L4732
	ldi R25,>L4732
	std y+25,R25
	std y+24,R24
	.dbline 6302
;  p_entries[12] = "256 kbps";
	ldi R24,<L4734
	ldi R25,>L4734
	std y+27,R25
	std y+26,R24
	.dbline 6303
;  p_entries[13] = "320 kbps";
	ldi R24,<L4736
	ldi R25,>L4736
	std y+29,R25
	std y+28,R24
	.dbline 6304
;  p_entries[14] = "384 kbps";
	ldi R24,<L4738
	ldi R25,>L4738
	std y+31,R25
	std y+30,R24
	.dbline 6305
;  p_entries[15] = "448 kbps";
	ldi R24,<L4740
	ldi R25,>L4740
	std y+33,R25
	std y+32,R24
	.dbline 6306
;  p_entries[16] = "512 kbps";
	ldi R24,<L4742
	ldi R25,>L4742
	std y+35,R25
	std y+34,R24
	.dbline 6307
;  p_entries[17] = "576 kbps";
	ldi R24,<L4744
	ldi R25,>L4744
	std y+37,R25
	std y+36,R24
	.dbline 6308
;  p_entries[18] = "640 kbps";
	ldi R24,<L4746
	ldi R25,>L4746
	std y+39,R25
	std y+38,R24
	.dbline 6312
;  //p_entries[19] = "Reserved";
;  //p_entries[20] = "Not Specified";
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6313
;  *(Current_Message + 1) = OID1;
	ldd R0,y+52
	sts _Current_Message+1,R0
	.dbline 6314
;  *(Current_Message + 2) = OID2;
	ldd R0,y+54
	sts _Current_Message+2,R0
	.dbline 6315
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6316
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6317
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6318
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6319
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6320
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6321
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6322
;  i = 0;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	xjmp L4757
L4756:
	.dbline 6323
;  while (i < string_length_parameter){
	.dbline 6324
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+40
	ldd R31,y+41
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+40
	ldd R31,y+41
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6325
; 	   i++;
	ldd R24,y+40
	ldd R25,y+41
	adiw R24,1
	std y+41,R25
	std y+40,R24
	.dbline 6326
; 	   }
L4757:
	.dbline 6323
	ldd R0,y+40
	ldd R1,y+41
	cp R0,R22
	cpc R1,R23
	brlt L4756
X1206:
	.dbline 6327
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6328
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6329
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6330
;  *(Current_Message + 11 + string_length_parameter + 3) = P62_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,19
	std z+0,R24
	.dbline 6331
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6332
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6333
;  i = 0;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	xjmp L4768
L4767:
	.dbline 6334
;  while (j < P62_ENTRIES){
	.dbline 6335
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6336
;    	  WDR();
	wdr
	.dbline 6337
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
	.dbline 6338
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
	.dbline 6339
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
	.dbline 6340
;  	  i = 0;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	xjmp L4771
L4770:
	.dbline 6341
; 	  while (i < string_length_entries){
	.dbline 6342
;  	   		WDR();
	wdr
	.dbline 6343
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+40
	ldd R31,y+41
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+40
	ldd R27,y+41
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6344
; 	   		i++;
	ldd R24,y+40
	ldd R25,y+41
	adiw R24,1
	std y+41,R25
	std y+40,R24
	.dbline 6345
; 	   		}
L4771:
	.dbline 6341
	ldd R0,y+40
	ldd R1,y+41
	cp R0,R14
	cpc R1,R15
	brlt L4770
X1207:
	.dbline 6346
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
	.dbline 6347
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6348
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6349
;  	  }
L4768:
	.dbline 6334
	movw R24,R10
	cpi R24,19
	ldi R30,0
	cpc R25,R30
	brge X1209
	xjmp L4767
X1209:
X1208:
	.dbline 6351
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6352
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6354
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6355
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
L4708:
	.dbline 0 ; func end
	adiw R28,42
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[38:19]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 40 I
	.dbsym l OID2 54 c
	.dbsym l OID1 52 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_63_73 _MESSAGE_CREATOR_PARAMETER_63_73 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+40
;           OID2 -> y+54
;           OID1 -> y+52
	.even
_MESSAGE_CREATOR_PARAMETER_63_73::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,42
	.dbline -1
	.dbline 6365
; }
; /*******************************************************************************
; // DIALNORM
; const char Parameter63_Message[] = {0x00, 0x06, 0x03, 26, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, cha, chc, NO3, UNDERSCORE, cha, chc, chm, cho, chd, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; */
; #define P63_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6367
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	.dbline 6367
	clr R10
	clr R11
	.dbline 6367
	clr R20
	clr R21
	.dbline 6368
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6369
;  char *p = "ac3_acmode";
	ldi R24,<L4780
	ldi R25,>L4780
	movw R12,R24
	.dbline 6374
;  
;  char *p_entries[P62_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6376
;  
;  p_entries[0] = "N/A";
	ldi R24,<L4781
	ldi R25,>L4781
	std y+3,R25
	std y+2,R24
	.dbline 6377
;  p_entries[1] = "1/0";
	ldi R24,<L4783
	ldi R25,>L4783
	std y+5,R25
	std y+4,R24
	.dbline 6378
;  p_entries[2] = "2/0";
	ldi R24,<L4785
	ldi R25,>L4785
	std y+7,R25
	std y+6,R24
	.dbline 6379
;  p_entries[3] = "3/0";
	ldi R24,<L4787
	ldi R25,>L4787
	std y+9,R25
	std y+8,R24
	.dbline 6380
;  p_entries[4] = "2/1";
	ldi R24,<L4789
	ldi R25,>L4789
	std y+11,R25
	std y+10,R24
	.dbline 6381
;  p_entries[5] = "3/1";
	ldi R24,<L4791
	ldi R25,>L4791
	std y+13,R25
	std y+12,R24
	.dbline 6382
;  p_entries[6] = "2/2";
	ldi R24,<L4793
	ldi R25,>L4793
	std y+15,R25
	std y+14,R24
	.dbline 6383
;  p_entries[7] = "3/2";
	ldi R24,<L4795
	ldi R25,>L4795
	std y+17,R25
	std y+16,R24
	.dbline 6385
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6386
;  *(Current_Message + 1) = OID1;
	ldd R0,y+52
	sts _Current_Message+1,R0
	.dbline 6387
;  *(Current_Message + 2) = OID2;
	ldd R0,y+54
	sts _Current_Message+2,R0
	.dbline 6388
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6389
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6390
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6391
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6392
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6393
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6394
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6395
;  i = 0;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	xjmp L4806
L4805:
	.dbline 6396
;  while (i < string_length_parameter){
	.dbline 6397
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+40
	ldd R31,y+41
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+40
	ldd R31,y+41
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6398
; 	   i++;
	ldd R24,y+40
	ldd R25,y+41
	adiw R24,1
	std y+41,R25
	std y+40,R24
	.dbline 6399
; 	   }
L4806:
	.dbline 6396
	ldd R0,y+40
	ldd R1,y+41
	cp R0,R22
	cpc R1,R23
	brlt L4805
X1210:
	.dbline 6400
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6401
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6402
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6403
;  *(Current_Message + 11 + string_length_parameter + 3) = P63_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 6404
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6405
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6406
;  i = 0;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	xjmp L4817
L4816:
	.dbline 6407
;  while (j < P63_ENTRIES){
	.dbline 6408
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6409
;    	  WDR();
	wdr
	.dbline 6410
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
	.dbline 6411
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
	.dbline 6412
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
	.dbline 6413
;  	  i = 0;
	clr R0
	clr R1
	std y+41,R1
	std y+40,R0
	xjmp L4820
L4819:
	.dbline 6414
; 	  while (i < string_length_entries){
	.dbline 6415
;  	   		WDR();
	wdr
	.dbline 6416
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+40
	ldd R31,y+41
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+40
	ldd R27,y+41
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6417
; 	   		i++;
	ldd R24,y+40
	ldd R25,y+41
	adiw R24,1
	std y+41,R25
	std y+40,R24
	.dbline 6418
; 	   		}
L4820:
	.dbline 6414
	ldd R0,y+40
	ldd R1,y+41
	cp R0,R14
	cpc R1,R15
	brlt L4819
X1211:
	.dbline 6419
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
	.dbline 6420
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6421
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6422
;  	  }
L4817:
	.dbline 6407
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X1213
	xjmp L4816
X1213:
X1212:
	.dbline 6424
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6425
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6427
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6428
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
L4779:
	.dbline 0 ; func end
	adiw R28,42
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[38:19]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 40 I
	.dbsym l OID2 54 c
	.dbsym l OID1 52 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_65_75 _MESSAGE_CREATOR_PARAMETER_65_75 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+6
;           OID2 -> y+20
;           OID1 -> y+18
	.even
_MESSAGE_CREATOR_PARAMETER_65_75::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,8
	.dbline -1
	.dbline 6492
; }
; /*******************************************************************************
; // DIALNORM
; const char Parameter64_Message[] = {0x00, 0x06, 0x04, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, cha, chc, NO3, UNDERSCORE, chd, chs, chu, chr, chm, cho, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; #define P64_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_dsurmod";
;  
;  int string_length_entries[P64_ENTRIES];
;  int value[P64_ENTRIES];
;  char *p_entries[P64_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 3;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = (lower & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 5) = (upper & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
;  *(Current_Message + 11 + string_length_parameter + 7) = (step & 0xFF00) >> 8;  
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
	.dbline 6494
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 6494
	clr R10
	clr R11
	.dbline 6494
	clr R20
	clr R21
	.dbline 6495
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6496
;  char *p = "ac3_lfeon";
	ldi R24,<L4829
	ldi R25,>L4829
	movw R12,R24
	.dbline 6501
;  
;  char *p_entries[P65_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6503
;  
;  p_entries[0] = "OFF";
	ldi R24,<L4830
	ldi R25,>L4830
	std y+3,R25
	std y+2,R24
	.dbline 6504
;  p_entries[1] = "ON";
	ldi R24,<L4832
	ldi R25,>L4832
	std y+5,R25
	std y+4,R24
	.dbline 6506
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6507
;  *(Current_Message + 1) = OID1;
	ldd R0,y+18
	sts _Current_Message+1,R0
	.dbline 6508
;  *(Current_Message + 2) = OID2;
	ldd R0,y+20
	sts _Current_Message+2,R0
	.dbline 6509
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6510
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6511
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6512
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6513
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6514
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6515
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6516
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L4843
L4842:
	.dbline 6517
;  while (i < string_length_parameter){
	.dbline 6518
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+6
	ldd R31,y+7
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+6
	ldd R31,y+7
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6519
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 6520
; 	   }
L4843:
	.dbline 6517
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R22
	cpc R1,R23
	brlt L4842
X1214:
	.dbline 6521
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6522
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6523
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6524
;  *(Current_Message + 11 + string_length_parameter + 3) = P65_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6525
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6526
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6527
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L4854
L4853:
	.dbline 6528
;  while (j < P65_ENTRIES){
	.dbline 6529
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6530
;    	  WDR();
	wdr
	.dbline 6531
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
	.dbline 6532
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
	.dbline 6533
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
	.dbline 6534
;  	  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L4857
L4856:
	.dbline 6535
; 	  while (i < string_length_entries){
	.dbline 6536
;  	   		WDR();
	wdr
	.dbline 6537
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+6
	ldd R31,y+7
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+6
	ldd R27,y+7
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6538
; 	   		i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 6539
; 	   		}
L4857:
	.dbline 6535
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R14
	cpc R1,R15
	brlt L4856
X1215:
	.dbline 6540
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
	.dbline 6541
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6542
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6543
;  	  }
L4854:
	.dbline 6528
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X1217
	xjmp L4853
X1217:
X1216:
	.dbline 6545
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6546
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6548
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6549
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
L4828:
	.dbline 0 ; func end
	adiw R28,8
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[4:2]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 6 I
	.dbsym l OID2 20 c
	.dbsym l OID1 18 c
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
	.dbline 6558
; }
; /********************************************************************************							
; // DIALNORM
; const char Parameter66_Message[] = {0x00, 0x06, 0x06, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chm, chi, chx, chl, che, chv, che, chl, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; #define P66_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6560
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6560
	.dbline 6560
	.dbline 6561
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6562
;  char *p = "ac3_mixlevel";
	ldi R24,<L4866
	ldi R25,>L4866
	movw R14,R24
	.dbline 6569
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
	.dbline 6571
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6572
;  upper = 31;
	ldi R24,31
	ldi R25,0
	movw R10,R24
	.dbline 6573
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6575
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6576
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6577
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6578
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6579
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6580
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6581
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6582
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6583
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6584
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6585
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4877
L4876:
	.dbline 6586
;  while (i < string_length_parameter){
	.dbline 6587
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
	.dbline 6588
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6589
; 	   }
L4877:
	.dbline 6586
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4876
X1218:
	.dbline 6590
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6591
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6592
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6593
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
	.dbline 6594
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6595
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
	.dbline 6596
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6597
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
	.dbline 6598
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6600
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6602
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6603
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
L4865:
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
	.dbline 6612
; }
; /*******************************************************************************						
; // DIALNORM
; const char Parameter67_Message[] = {0x00, 0x06, 0x07, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chr, cho, cho, chm, cht, chy, chp, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; #define P67_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6614
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6614
	.dbline 6614
	.dbline 6615
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6616
;  char *p = "ac3_roomtype";
	ldi R24,<L4902
	ldi R25,>L4902
	movw R14,R24
	.dbline 6623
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
	.dbline 6625
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6626
;  upper = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6627
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6629
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6630
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6631
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6632
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6633
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6634
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6635
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6636
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6637
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6638
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6639
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4913
L4912:
	.dbline 6640
;  while (i < string_length_parameter){
	.dbline 6641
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
	.dbline 6642
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6643
; 	   }
L4913:
	.dbline 6640
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4912
X1219:
	.dbline 6644
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6645
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6646
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6647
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
	.dbline 6648
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6649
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
	.dbline 6650
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6651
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
	.dbline 6652
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6654
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6656
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6657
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
L4901:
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
	.dbline 6666
; }
; /*********************************************************************************							
; // DIALNORM
; const char Parameter611_Message[] = {0x00, 0x06, 0x11, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
; #define P611_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_611_711(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6668
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6668
	.dbline 6668
	.dbline 6669
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6670
;  char *p = "ac3_dialnorm";
	ldi R24,<L4938
	ldi R25,>L4938
	movw R14,R24
	.dbline 6677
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
	.dbline 6679
;  
;  lower = 1;
	ldi R24,1
	ldi R25,0
	movw R12,R24
	.dbline 6680
;  upper = 31;
	ldi R24,31
	movw R10,R24
	.dbline 6681
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6683
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6684
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6685
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6686
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6687
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6688
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6689
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6690
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6691
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6692
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6693
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L4949
L4948:
	.dbline 6694
;  while (i < string_length_parameter){
	.dbline 6695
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
	.dbline 6696
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6697
; 	   }
L4949:
	.dbline 6694
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L4948
X1220:
	.dbline 6698
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6699
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6700
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6701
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
	.dbline 6702
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6703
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
	.dbline 6704
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6705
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
	.dbline 6706
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6708
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6710
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6711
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
L4937:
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
	.dbline 6724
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
	.dbline 6726
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 6726
	clr R10
	clr R11
	.dbline 6726
	clr R20
	clr R21
	.dbline 6727
;  char version_number = 0;
	clr R14
	.dbline 6728
;  char *p = "ac3_clev";
	ldi R24,<L4974
	ldi R25,>L4974
	movw R12,R24
	.dbline 6733
;  
;  char *p_entries[P612_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6735
;  
;  p_entries[0] = "-3.0 dB";
	ldi R24,<L4975
	ldi R25,>L4975
	std y+3,R25
	std y+2,R24
	.dbline 6736
;  p_entries[1] = "-4.5 dB";
	ldi R24,<L4977
	ldi R25,>L4977
	std y+5,R25
	std y+4,R24
	.dbline 6737
;  p_entries[2] = "-6.0 dB";
	ldi R24,<L4979
	ldi R25,>L4979
	std y+7,R25
	std y+6,R24
	.dbline 6738
;  p_entries[3] = "Reserved";
	ldi R24,<L4981
	ldi R25,>L4981
	std y+9,R25
	std y+8,R24
	.dbline 6740
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6741
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 6742
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 6743
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6744
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6745
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6746
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6747
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6748
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6749
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6750
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L4992
L4991:
	.dbline 6751
;  while (i < string_length_parameter){
	.dbline 6752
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
	.dbline 6753
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6754
; 	   }
L4992:
	.dbline 6751
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L4991
X1221:
	.dbline 6755
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6756
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6757
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6758
;  *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 6759
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6760
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6761
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5003
L5002:
	.dbline 6762
;  while (j < P612_ENTRIES){
	.dbline 6763
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6764
;    	  WDR();
	wdr
	.dbline 6765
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
	.dbline 6766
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
	.dbline 6767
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
	.dbline 6768
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5006
L5005:
	.dbline 6769
; 	  while (i < string_length_entries){
	.dbline 6770
;  	   		WDR();
	wdr
	.dbline 6771
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+10
	ldd R27,y+11
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6772
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6773
; 	   		}
L5006:
	.dbline 6769
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L5005
X1222:
	.dbline 6774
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
	.dbline 6775
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6776
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6777
;  	  }
L5003:
	.dbline 6762
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1224
	xjmp L5002
X1224:
X1223:
	.dbline 6779
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6780
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6782
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6783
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
L4973:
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
	.dbline 6796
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
	.dbline 6798
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 6798
	clr R10
	clr R11
	.dbline 6798
	clr R20
	clr R21
	.dbline 6799
;  char version_number = 0;
	clr R14
	.dbline 6800
;  char *p = "ac3_slev";
	ldi R24,<L5015
	ldi R25,>L5015
	movw R12,R24
	.dbline 6805
;  
;  char *p_entries[P613_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6807
;  
;  p_entries[0] = "-3.0 dB";
	ldi R24,<L4975
	ldi R25,>L4975
	std y+3,R25
	std y+2,R24
	.dbline 6808
;  p_entries[1] = "-6.0 dB";
	ldi R24,<L4979
	ldi R25,>L4979
	std y+5,R25
	std y+4,R24
	.dbline 6809
;  p_entries[2] = "0 dB";
	ldi R24,<L5018
	ldi R25,>L5018
	std y+7,R25
	std y+6,R24
	.dbline 6810
;  p_entries[3] = "Reserved";
	ldi R24,<L4981
	ldi R25,>L4981
	std y+9,R25
	std y+8,R24
	.dbline 6812
; 
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6813
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 6814
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 6815
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6816
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6817
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6818
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6819
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6820
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6821
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6822
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5030
L5029:
	.dbline 6823
;  while (i < string_length_parameter){
	.dbline 6824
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
	.dbline 6825
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6826
; 	   }
L5030:
	.dbline 6823
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L5029
X1225:
	.dbline 6827
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6828
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6829
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6830
;  *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 6831
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6832
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6833
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5041
L5040:
	.dbline 6834
;  while (j < P613_ENTRIES){
	.dbline 6835
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6836
;    	  WDR();
	wdr
	.dbline 6837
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
	.dbline 6838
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
	.dbline 6839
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
	.dbline 6840
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5044
L5043:
	.dbline 6841
; 	  while (i < string_length_entries){
	.dbline 6842
;  	   		WDR();
	wdr
	.dbline 6843
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+10
	ldd R27,y+11
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6844
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 6845
; 	   		}
L5044:
	.dbline 6841
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L5043
X1226:
	.dbline 6846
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
	.dbline 6847
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6848
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6849
;  	  }
L5041:
	.dbline 6834
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1228
	xjmp L5040
X1228:
X1227:
	.dbline 6851
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6852
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6854
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6855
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
L5014:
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
	.dbline 6866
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
	.dbline 6868
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 6868
	.dbline 6868
	.dbline 6869
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 6870
;  char *p = "ac3_copyrightb";
	ldi R24,<L5053
	ldi R25,>L5053
	movw R14,R24
	.dbline 6877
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
	.dbline 6879
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 6880
;  upper = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6881
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6883
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6884
;  *(Current_Message + 1) = OID1;
	ldd R0,y+27
	sts _Current_Message+1,R0
	.dbline 6885
;  *(Current_Message + 2) = OID2;
	ldd R0,y+29
	sts _Current_Message+2,R0
	.dbline 6886
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 6887
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6888
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6889
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6890
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6891
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6892
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6893
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L5064
L5063:
	.dbline 6894
;  while (i < string_length_parameter){
	.dbline 6895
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
	.dbline 6896
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 6897
; 	   }
L5064:
	.dbline 6894
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L5063
X1229:
	.dbline 6898
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6899
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6900
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6901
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
	.dbline 6902
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6903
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
	.dbline 6904
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6905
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
	.dbline 6906
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6908
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6910
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6911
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
L5052:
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
	.dbline 6921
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
	.dbline 6923
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6923
	.dbline 6923
	.dbline 6924
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6925
;  char *p = "Line";
	ldi R24,<L5089
	ldi R25,>L5089
	movw R10,R24
	.dbline 6932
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
	.dbline 6938
;  
; // lower = 0;
; // upper = 15;
; // step = 1;
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6939
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 6940
;  *(Current_Message + 2) = OID2;
	ldd R0,y+12
	sts _Current_Message+2,R0
	.dbline 6941
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6942
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6943
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6944
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6945
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6946
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 6947
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6948
;  i = 0;
	clr R22
	clr R23
	xjmp L5100
L5099:
	.dbline 6949
;  while (i < string_length_parameter){
	.dbline 6950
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
	.dbline 6951
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6952
; 	   }
L5100:
	.dbline 6949
	cp R22,R20
	cpc R23,R21
	brlt L5099
X1230:
	.dbline 6953
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6954
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6955
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6957
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6959
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6960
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
L5088:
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
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+6
;           OID2 -> y+20
;           OID1 -> y+18
	.even
_MESSAGE_CREATOR_PARAMETER_616_716::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,8
	.dbline -1
	.dbline 6971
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
	.dbline 6973
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 6973
	clr R10
	clr R11
	.dbline 6973
	clr R20
	clr R21
	.dbline 6974
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6975
;  char *p = "Extended Bitstream";
	ldi R24,<L5113
	ldi R25,>L5113
	movw R12,R24
	.dbline 6980
;  
;  char *p_entries[P616_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6982
;  
;  p_entries[0] = "OFF";
	ldi R24,<L4830
	ldi R25,>L4830
	std y+3,R25
	std y+2,R24
	.dbline 6983
;  p_entries[1] = "ON";
	ldi R24,<L4832
	ldi R25,>L4832
	std y+5,R25
	std y+4,R24
	.dbline 6985
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6986
;  *(Current_Message + 1) = OID1;
	ldd R0,y+18
	sts _Current_Message+1,R0
	.dbline 6987
;  *(Current_Message + 2) = OID2;
	ldd R0,y+20
	sts _Current_Message+2,R0
	.dbline 6988
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6989
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6990
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6991
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6992
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6993
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 6994
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6995
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L5125
L5124:
	.dbline 6996
;  while (i < string_length_parameter){
	.dbline 6997
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+6
	ldd R31,y+7
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+6
	ldd R31,y+7
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6998
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 6999
; 	   }
L5125:
	.dbline 6996
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R22
	cpc R1,R23
	brlt L5124
X1231:
	.dbline 7000
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7001
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7002
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7003
;  *(Current_Message + 11 + string_length_parameter + 3) = P616_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7004
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 7005
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 7006
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L5136
L5135:
	.dbline 7007
;  while (j < P616_ENTRIES){
	.dbline 7008
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 7009
;    	  WDR();
	wdr
	.dbline 7010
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
	.dbline 7011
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
	.dbline 7012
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
	.dbline 7013
;  	  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L5139
L5138:
	.dbline 7014
; 	  while (i < string_length_entries){
	.dbline 7015
;  	   		WDR();
	wdr
	.dbline 7016
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+6
	ldd R31,y+7
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+6
	ldd R27,y+7
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 7017
; 	   		i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 7018
; 	   		}
L5139:
	.dbline 7014
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R14
	cpc R1,R15
	brlt L5138
X1232:
	.dbline 7019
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
	.dbline 7020
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 7021
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 7022
;  	  }
L5136:
	.dbline 7007
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X1234
	xjmp L5135
X1234:
X1233:
	.dbline 7024
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 7025
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 7027
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7028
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
L5112:
	.dbline 0 ; func end
	adiw R28,8
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[4:2]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 6 I
	.dbsym l OID2 20 c
	.dbsym l OID1 18 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_617_717 _MESSAGE_CREATOR_PARAMETER_617_717 fV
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
_MESSAGE_CREATOR_PARAMETER_617_717::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 7037
; }
; /******************************************************************************
; // Surround Downmix
; const char Parameter617_Message[] = {0x00, 0x06, 0x17, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chP, chr, che, chf, che, chr, chr, che, chd, SPACE, chd, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};*/
; #define P617_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7039
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 7039
	clr R10
	clr R11
	.dbline 7039
	clr R20
	clr R21
	.dbline 7040
;  char version_number = 0;
	clr R14
	.dbline 7041
;  char *p = "Preferred Downmix";
	ldi R24,<L5148
	ldi R25,>L5148
	movw R12,R24
	.dbline 7046
;  
;  char *p_entries[P617_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 7048
;  
;  p_entries[0] = "Not Indicated";
	ldi R24,<L5149
	ldi R25,>L5149
	std y+3,R25
	std y+2,R24
	.dbline 7049
;  p_entries[1] = "Lt/Rt Downmix";
	ldi R24,<L5151
	ldi R25,>L5151
	std y+5,R25
	std y+4,R24
	.dbline 7050
;  p_entries[2] = "Lo/Ro Downmix";
	ldi R24,<L5153
	ldi R25,>L5153
	std y+7,R25
	std y+6,R24
	.dbline 7051
;  p_entries[3] = "Reserved";
	ldi R24,<L4981
	ldi R25,>L4981
	std y+9,R25
	std y+8,R24
	.dbline 7053
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7054
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 7055
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 7056
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 7057
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7058
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7059
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7060
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7061
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 7062
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7063
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5165
L5164:
	.dbline 7064
;  while (i < string_length_parameter){
	.dbline 7065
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
	.dbline 7066
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 7067
; 	   }
L5165:
	.dbline 7064
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L5164
X1235:
	.dbline 7068
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7069
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7070
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7071
;  *(Current_Message + 11 + string_length_parameter + 3) = P617_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 7072
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 7073
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 7074
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5176
L5175:
	.dbline 7075
;  while (j < P617_ENTRIES){
	.dbline 7076
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 7077
;    	  WDR();
	wdr
	.dbline 7078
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
	.dbline 7079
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
	.dbline 7080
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
	.dbline 7081
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L5179
L5178:
	.dbline 7082
; 	  while (i < string_length_entries){
	.dbline 7083
;  	   		WDR();
	wdr
	.dbline 7084
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+10
	ldd R31,y+11
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+10
	ldd R27,y+11
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 7085
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 7086
; 	   		}
L5179:
	.dbline 7082
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L5178
X1236:
	.dbline 7087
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
	.dbline 7088
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 7089
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 7090
;  	  }
L5176:
	.dbline 7075
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X1238
	xjmp L5175
X1238:
X1237:
	.dbline 7092
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 7093
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 7095
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7096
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
L5147:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_618_718 _MESSAGE_CREATOR_PARAMETER_618_718 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+18
;           OID2 -> y+32
;           OID1 -> y+30
	.even
_MESSAGE_CREATOR_PARAMETER_618_718::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 7107
; }
; /******************************************************************************						
; 							
; 							
; // DIALNORM
; const char Parameter618_Message[] = {0x00, 0x06, 0x18, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cht, F_SLASH, chR, cht, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
; #define P618_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7109
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 7109
	clr R10
	clr R11
	.dbline 7109
	clr R20
	clr R21
	.dbline 7110
;  char version_number = 0;
	clr R14
	.dbline 7111
;  char *p = "Lt/Rt Center Downmix Level";
	ldi R24,<L5188
	ldi R25,>L5188
	movw R12,R24
	.dbline 7116
;  
;  char *p_entries[P618_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 7118
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L5189
	ldi R25,>L5189
	std y+3,R25
	std y+2,R24
	.dbline 7119
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L5191
	ldi R25,>L5191
	std y+5,R25
	std y+4,R24
	.dbline 7120
;  p_entries[2] = "0.0 dB";
	ldi R24,<L5193
	ldi R25,>L5193
	std y+7,R25
	std y+6,R24
	.dbline 7121
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L5195
	ldi R25,>L5195
	std y+9,R25
	std y+8,R24
	.dbline 7122
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L4975
	ldi R25,>L4975
	std y+11,R25
	std y+10,R24
	.dbline 7123
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L4977
	ldi R25,>L4977
	std y+13,R25
	std y+12,R24
	.dbline 7124
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L4979
	ldi R25,>L4979
	std y+15,R25
	std y+14,R24
	.dbline 7125
;  p_entries[7] = "-inf dB";
	ldi R24,<L5200
	ldi R25,>L5200
	std y+17,R25
	std y+16,R24
	.dbline 7127
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7128
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 7129
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 7130
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 7131
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7132
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7133
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7134
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7135
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 7136
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7137
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5211
L5210:
	.dbline 7138
;  while (i < string_length_parameter){
	.dbline 7139
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+18
	ldd R31,y+19
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7140
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7141
; 	   }
L5211:
	.dbline 7138
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L5210
X1239:
	.dbline 7142
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7143
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7144
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7145
;  *(Current_Message + 11 + string_length_parameter + 3) = P618_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 7146
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 7147
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 7148
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5222
L5221:
	.dbline 7149
;  while (j < P618_ENTRIES){
	.dbline 7150
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 7151
;    	  WDR();
	wdr
	.dbline 7152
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
	.dbline 7153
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
	.dbline 7154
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
	.dbline 7155
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5225
L5224:
	.dbline 7156
; 	  while (i < string_length_entries){
	.dbline 7157
;  	   		WDR();
	wdr
	.dbline 7158
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+18
	ldd R27,y+19
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 7159
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7160
; 	   		}
L5225:
	.dbline 7156
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L5224
X1240:
	.dbline 7161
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
	.dbline 7162
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 7163
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 7164
;  	  }
L5222:
	.dbline 7149
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X1242
	xjmp L5221
X1242:
X1241:
	.dbline 7166
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 7167
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 7169
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7170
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
L5187:
	.dbline 0 ; func end
	adiw R28,20
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[16:8]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 18 I
	.dbsym l OID2 32 c
	.dbsym l OID1 30 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_619_719 _MESSAGE_CREATOR_PARAMETER_619_719 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+18
;           OID2 -> y+32
;           OID1 -> y+30
	.even
_MESSAGE_CREATOR_PARAMETER_619_719::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 7184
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
; #define P619_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7186
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 7186
	clr R10
	clr R11
	.dbline 7186
	clr R20
	clr R21
	.dbline 7187
;  char version_number = 0;
	clr R14
	.dbline 7188
;  char *p = "Lt/Rt Surround Downmix Level";
	ldi R24,<L5234
	ldi R25,>L5234
	movw R12,R24
	.dbline 7193
;  
;  char *p_entries[P619_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 7195
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L5189
	ldi R25,>L5189
	std y+3,R25
	std y+2,R24
	.dbline 7196
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L5191
	ldi R25,>L5191
	std y+5,R25
	std y+4,R24
	.dbline 7197
;  p_entries[2] = "0.0 dB";
	ldi R24,<L5193
	ldi R25,>L5193
	std y+7,R25
	std y+6,R24
	.dbline 7198
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L5195
	ldi R25,>L5195
	std y+9,R25
	std y+8,R24
	.dbline 7199
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L4975
	ldi R25,>L4975
	std y+11,R25
	std y+10,R24
	.dbline 7200
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L4977
	ldi R25,>L4977
	std y+13,R25
	std y+12,R24
	.dbline 7201
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L4979
	ldi R25,>L4979
	std y+15,R25
	std y+14,R24
	.dbline 7202
;  p_entries[7] = "-inf dB";
	ldi R24,<L5200
	ldi R25,>L5200
	std y+17,R25
	std y+16,R24
	.dbline 7204
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7205
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 7206
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 7207
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 7208
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7209
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7210
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7211
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7212
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 7213
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7214
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5252
L5251:
	.dbline 7215
;  while (i < string_length_parameter){
	.dbline 7216
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+18
	ldd R31,y+19
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7217
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7218
; 	   }
L5252:
	.dbline 7215
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L5251
X1243:
	.dbline 7219
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7220
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7221
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7222
;  *(Current_Message + 11 + string_length_parameter + 3) = P619_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 7223
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 7224
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 7225
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5263
L5262:
	.dbline 7226
;  while (j < P619_ENTRIES){
	.dbline 7227
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 7228
;    	  WDR();
	wdr
	.dbline 7229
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
	.dbline 7230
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
	.dbline 7231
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
	.dbline 7232
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5266
L5265:
	.dbline 7233
; 	  while (i < string_length_entries){
	.dbline 7234
;  	   		WDR();
	wdr
	.dbline 7235
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+18
	ldd R27,y+19
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 7236
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7237
; 	   		}
L5266:
	.dbline 7233
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L5265
X1244:
	.dbline 7238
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
	.dbline 7239
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 7240
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 7241
;  	  }
L5263:
	.dbline 7226
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X1246
	xjmp L5262
X1246:
X1245:
	.dbline 7243
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 7244
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 7246
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7247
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
L5233:
	.dbline 0 ; func end
	adiw R28,20
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[16:8]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 18 I
	.dbsym l OID2 32 c
	.dbsym l OID1 30 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61A_71A _MESSAGE_CREATOR_PARAMETER_61A_71A fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+18
;           OID2 -> y+32
;           OID1 -> y+30
	.even
_MESSAGE_CREATOR_PARAMETER_61A_71A::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 7258
; }
; 							
; /******************************************************************************						
; 							
; // DIALNORM
; const char Parameter61A_Message[] = {0x00, 0x06, 0x1A, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cho, F_SLASH, chR, cho, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};*/
; #define P61A_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7260
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 7260
	clr R10
	clr R11
	.dbline 7260
	clr R20
	clr R21
	.dbline 7261
;  char version_number = 0;
	clr R14
	.dbline 7262
;  char *p = "Lo/Ro Center Downmix Level";
	ldi R24,<L5275
	ldi R25,>L5275
	movw R12,R24
	.dbline 7267
;  
;  char *p_entries[P61A_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 7269
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L5189
	ldi R25,>L5189
	std y+3,R25
	std y+2,R24
	.dbline 7270
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L5191
	ldi R25,>L5191
	std y+5,R25
	std y+4,R24
	.dbline 7271
;  p_entries[2] = "0.0 dB";
	ldi R24,<L5193
	ldi R25,>L5193
	std y+7,R25
	std y+6,R24
	.dbline 7272
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L5195
	ldi R25,>L5195
	std y+9,R25
	std y+8,R24
	.dbline 7273
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L4975
	ldi R25,>L4975
	std y+11,R25
	std y+10,R24
	.dbline 7274
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L4977
	ldi R25,>L4977
	std y+13,R25
	std y+12,R24
	.dbline 7275
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L4979
	ldi R25,>L4979
	std y+15,R25
	std y+14,R24
	.dbline 7276
;  p_entries[7] = "-inf dB";
	ldi R24,<L5200
	ldi R25,>L5200
	std y+17,R25
	std y+16,R24
	.dbline 7278
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7279
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 7280
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 7281
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 7282
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7283
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7284
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7285
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7286
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 7287
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7288
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5293
L5292:
	.dbline 7289
;  while (i < string_length_parameter){
	.dbline 7290
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+18
	ldd R31,y+19
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7291
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7292
; 	   }
L5293:
	.dbline 7289
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L5292
X1247:
	.dbline 7293
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7294
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7295
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7296
;  *(Current_Message + 11 + string_length_parameter + 3) = P61A_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 7297
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 7298
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 7299
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5304
L5303:
	.dbline 7300
;  while (j < P61A_ENTRIES){
	.dbline 7301
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 7302
;    	  WDR();
	wdr
	.dbline 7303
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
	.dbline 7304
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
	.dbline 7305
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
	.dbline 7306
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5307
L5306:
	.dbline 7307
; 	  while (i < string_length_entries){
	.dbline 7308
;  	   		WDR();
	wdr
	.dbline 7309
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+18
	ldd R27,y+19
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 7310
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7311
; 	   		}
L5307:
	.dbline 7307
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L5306
X1248:
	.dbline 7312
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
	.dbline 7313
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 7314
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 7315
;  	  }
L5304:
	.dbline 7300
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X1250
	xjmp L5303
X1250:
X1249:
	.dbline 7317
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 7318
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 7320
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7321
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
L5274:
	.dbline 0 ; func end
	adiw R28,20
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[16:8]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 18 I
	.dbsym l OID2 32 c
	.dbsym l OID1 30 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61B_71B _MESSAGE_CREATOR_PARAMETER_61B_71B fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+18
;           OID2 -> y+32
;           OID1 -> y+30
	.even
_MESSAGE_CREATOR_PARAMETER_61B_71B::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 7335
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
; #define P61B_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2)
; {
	.dbline 7337
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 7337
	clr R10
	clr R11
	.dbline 7337
	clr R20
	clr R21
	.dbline 7338
;  char version_number = 0;
	clr R14
	.dbline 7339
;  char *p = "Lo/Ro Surround Downmix Level";
	ldi R24,<L5316
	ldi R25,>L5316
	movw R12,R24
	.dbline 7344
;  
;  char *p_entries[P61B_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 7346
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L5189
	ldi R25,>L5189
	std y+3,R25
	std y+2,R24
	.dbline 7347
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L5191
	ldi R25,>L5191
	std y+5,R25
	std y+4,R24
	.dbline 7348
;  p_entries[2] = "0.0 dB";
	ldi R24,<L5193
	ldi R25,>L5193
	std y+7,R25
	std y+6,R24
	.dbline 7349
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L5195
	ldi R25,>L5195
	std y+9,R25
	std y+8,R24
	.dbline 7350
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L4975
	ldi R25,>L4975
	std y+11,R25
	std y+10,R24
	.dbline 7351
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L4977
	ldi R25,>L4977
	std y+13,R25
	std y+12,R24
	.dbline 7352
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L4979
	ldi R25,>L4979
	std y+15,R25
	std y+14,R24
	.dbline 7353
;  p_entries[7] = "-inf dB";
	ldi R24,<L5200
	ldi R25,>L5200
	std y+17,R25
	std y+16,R24
	.dbline 7355
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7356
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 7357
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 7358
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 7359
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 7360
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 7361
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7362
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7363
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 7364
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7365
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5334
L5333:
	.dbline 7366
;  while (i < string_length_parameter){
	.dbline 7367
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+18
	ldd R31,y+19
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7368
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7369
; 	   }
L5334:
	.dbline 7366
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L5333
X1251:
	.dbline 7370
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7371
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 7372
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7373
;  *(Current_Message + 11 + string_length_parameter + 3) = P61B_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 7374
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 7375
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 7376
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5345
L5344:
	.dbline 7377
;  while (j < P61B_ENTRIES){
	.dbline 7378
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 7379
;    	  WDR();
	wdr
	.dbline 7380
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
	.dbline 7381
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
	.dbline 7382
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
	.dbline 7383
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L5348
L5347:
	.dbline 7384
; 	  while (i < string_length_entries){
	.dbline 7385
;  	   		WDR();
	wdr
	.dbline 7386
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+18
	ldd R27,y+19
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 7387
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 7388
; 	   		}
L5348:
	.dbline 7384
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L5347
X1252:
	.dbline 7389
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
	.dbline 7390
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 7391
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 7392
;  	  }
L5345:
	.dbline 7377
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X1254
	xjmp L5344
X1254:
X1253:
	.dbline 7394
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 7395
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 7397
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7398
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
L5315:
	.dbline 0 ; func end
	adiw R28,20
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[16:8]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 18 I
	.dbsym l OID2 32 c
	.dbsym l OID1 30 c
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
	.dbline 7404
; }
; 							
; /******************************************************************************					
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME1(void)
; {
	.dbline 7405
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7406
;  char *p = "Card Info";
	ldi R24,<L5357
	ldi R25,>L5357
	movw R10,R24
	.dbline 7408
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7410
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7411
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7412
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 7413
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5362
L5361:
	.dbline 7415
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7416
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
	.dbline 7417
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7418
; 	   }
L5362:
	.dbline 7415
	cp R22,R20
	cpc R23,R21
	brlt L5361
X1255:
	.dbline 7419
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7421
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7422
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
L5356:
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
	.dbline 7428
;  
; }
; /******************************************************************************						
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 7429
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7430
;  char *p = "Input Signal";
	ldi R24,<L5369
	ldi R25,>L5369
	movw R10,R24
	.dbline 7432
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7434
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7435
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7436
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 7437
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5374
L5373:
	.dbline 7439
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7440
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
	.dbline 7441
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7442
; 	   }
L5374:
	.dbline 7439
	cp R22,R20
	cpc R23,R21
	brlt L5373
X1256:
	.dbline 7443
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7445
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7446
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
L5368:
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
	.dbline 7452
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 7453
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7454
;  char *p = "Metadata";
	ldi R24,<L5381
	ldi R25,>L5381
	movw R10,R24
	.dbline 7456
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7458
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7459
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7460
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 7461
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5386
L5385:
	.dbline 7463
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7464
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
	.dbline 7465
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7466
; 	   }
L5386:
	.dbline 7463
	cp R22,R20
	cpc R23,R21
	brlt L5385
X1257:
	.dbline 7467
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7469
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7470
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
L5380:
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
	.dbline 7475
; }
; /******************************************************************************
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 7476
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7477
;  char *p = "Status";
	ldi R24,<L5393
	ldi R25,>L5393
	movw R10,R24
	.dbline 7479
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7481
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7482
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 7483
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 7484
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5398
L5397:
	.dbline 7486
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7487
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
	.dbline 7488
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7489
; 	   }
L5398:
	.dbline 7486
	cp R22,R20
	cpc R23,R21
	brlt L5397
X1258:
	.dbline 7490
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7492
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7493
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
L5392:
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
	.dbline 7498
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 7499
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 7500
;  char *p = "Control";
	ldi R24,<L5405
	ldi R25,>L5405
	movw R10,R24
	.dbline 7502
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 7504
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7505
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 7506
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 7507
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L5410
L5409:
	.dbline 7509
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 7510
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
	.dbline 7511
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7512
; 	   }
L5410:
	.dbline 7509
	cp R22,R20
	cpc R23,R21
	brlt L5409
X1259:
	.dbline 7513
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7515
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7516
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
L5404:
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
	.dbline 7524
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P41_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_41(void)
; {
	.dbline 7526
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 7526
	.dbline 7526
	.dbline 7527
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 7528
;  char *p = "Raw Data 1";
	ldi R24,<L5417
	ldi R25,>L5417
	movw R10,R24
	.dbline 7535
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
	.dbline 7537
;  
;  lower = 0;
	.dbline 7538
;  upper = 15;
	.dbline 7539
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 7541
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7542
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 7543
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 7544
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 7545
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 7546
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 7547
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7548
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7549
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 7550
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7551
;  i = 0;
	clr R22
	clr R23
	xjmp L5428
L5427:
	.dbline 7552
;  while (i < string_length_parameter){
	.dbline 7553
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
	.dbline 7554
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7555
; 	   }
L5428:
	.dbline 7552
	cp R22,R20
	cpc R23,R21
	brlt L5427
X1260:
	.dbline 7556
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7557
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7558
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7560
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 7562
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7563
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
L5416:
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
	.dbline 7571
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P42_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_42(void)
; {
	.dbline 7573
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 7573
	.dbline 7573
	.dbline 7574
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 7575
;  char *p = "Raw Data 2";
	ldi R24,<L5441
	ldi R25,>L5441
	movw R10,R24
	.dbline 7582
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
	.dbline 7584
;  
;  lower = 0;
	.dbline 7585
;  upper = 15;
	.dbline 7586
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 7588
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7589
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 7590
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 7591
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 7592
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 7593
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 7594
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7595
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7596
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 7597
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7598
;  i = 0;
	clr R22
	clr R23
	xjmp L5452
L5451:
	.dbline 7599
;  while (i < string_length_parameter){
	.dbline 7600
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
	.dbline 7601
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7602
; 	   }
L5452:
	.dbline 7599
	cp R22,R20
	cpc R23,R21
	brlt L5451
X1261:
	.dbline 7603
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7604
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7605
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7607
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 7609
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7610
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
L5440:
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
	.dbline 7615
; }
; /******************************************************************************/
; #define P43_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_43(void)
; {
	.dbline 7617
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 7617
	.dbline 7617
	.dbline 7618
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 7619
;  char *p = "Raw Data 3";
	ldi R24,<L5465
	ldi R25,>L5465
	movw R10,R24
	.dbline 7626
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
	.dbline 7628
;  
;  lower = 0;
	.dbline 7629
;  upper = 15;
	.dbline 7630
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 7632
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 7633
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 7634
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 7635
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 7636
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 7637
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 7638
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 7639
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 7640
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 7641
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 7642
;  i = 0;
	clr R22
	clr R23
	xjmp L5476
L5475:
	.dbline 7643
;  while (i < string_length_parameter){
	.dbline 7644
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
	.dbline 7645
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 7646
; 	   }
L5476:
	.dbline 7643
	cp R22,R20
	cpc R23,R21
	brlt L5475
X1262:
	.dbline 7647
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 7648
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7649
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 7651
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 7653
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 7654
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
L5464:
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5465:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5441:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5417:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5405:
	.blkb 8
	.area idata
	.byte 'C,'o,'n,'t,'r,'o,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5393:
	.blkb 7
	.area idata
	.byte 'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5381:
	.blkb 9
	.area idata
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5369:
	.blkb 13
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5357:
	.blkb 10
	.area idata
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5316:
	.blkb 29
	.area idata
	.byte 'L,'o,47,'R,'o,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'D
	.byte 'o,'w,'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5275:
	.blkb 27
	.area idata
	.byte 'L,'o,47,'R,'o,32,'C,'e,'n,'t,'e,'r,32,'D,'o,'w
	.byte 'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5234:
	.blkb 29
	.area idata
	.byte 'L,'t,47,'R,'t,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'D
	.byte 'o,'w,'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5200:
	.blkb 8
	.area idata
	.byte 45,'i,'n,'f,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5195:
	.blkb 8
	.area idata
	.byte 45,49,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5193:
	.blkb 7
	.area idata
	.byte 48,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5191:
	.blkb 8
	.area idata
	.byte 43,49,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5189:
	.blkb 8
	.area idata
	.byte 43,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5188:
	.blkb 27
	.area idata
	.byte 'L,'t,47,'R,'t,32,'C,'e,'n,'t,'e,'r,32,'D,'o,'w
	.byte 'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5153:
	.blkb 14
	.area idata
	.byte 'L,'o,47,'R,'o,32,'D,'o,'w,'n,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5151:
	.blkb 14
	.area idata
	.byte 'L,'t,47,'R,'t,32,'D,'o,'w,'n,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5149:
	.blkb 14
	.area idata
	.byte 'N,'o,'t,32,'I,'n,'d,'i,'c,'a,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5148:
	.blkb 18
	.area idata
	.byte 'P,'r,'e,'f,'e,'r,'r,'e,'d,32,'D,'o,'w,'n,'m,'i
	.byte 'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5113:
	.blkb 19
	.area idata
	.byte 'E,'x,'t,'e,'n,'d,'e,'d,32,'B,'i,'t,'s,'t,'r,'e
	.byte 'a,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5089:
	.blkb 5
	.area idata
	.byte 'L,'i,'n,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5053:
	.blkb 15
	.area idata
	.byte 'a,'c,51,95,'c,'o,'p,'y,'r,'i,'g,'h,'t,'b,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5018:
	.blkb 5
	.area idata
	.byte 48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L5015:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'s,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4981:
	.blkb 9
	.area idata
	.byte 'R,'e,'s,'e,'r,'v,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4979:
	.blkb 8
	.area idata
	.byte 45,54,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4977:
	.blkb 8
	.area idata
	.byte 45,52,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4975:
	.blkb 8
	.area idata
	.byte 45,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4974:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'c,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4938:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'d,'i,'a,'l,'n,'o,'r,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4902:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'r,'o,'o,'m,'t,'y,'p,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4866:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'m,'i,'x,'l,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4832:
	.blkb 3
	.area idata
	.byte 'O,'N,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4830:
	.blkb 4
	.area idata
	.byte 'O,'F,'F,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4829:
	.blkb 10
	.area idata
	.byte 'a,'c,51,95,'l,'f,'e,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4795:
	.blkb 4
	.area idata
	.byte 51,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4793:
	.blkb 4
	.area idata
	.byte 50,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4791:
	.blkb 4
	.area idata
	.byte 51,47,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4789:
	.blkb 4
	.area idata
	.byte 50,47,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4787:
	.blkb 4
	.area idata
	.byte 51,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4785:
	.blkb 4
	.area idata
	.byte 50,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4783:
	.blkb 4
	.area idata
	.byte 49,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4781:
	.blkb 4
	.area idata
	.byte 'N,47,'A,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4780:
	.blkb 11
	.area idata
	.byte 'a,'c,51,95,'a,'c,'m,'o,'d,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4746:
	.blkb 9
	.area idata
	.byte 54,52,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4744:
	.blkb 9
	.area idata
	.byte 53,55,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4742:
	.blkb 9
	.area idata
	.byte 53,49,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4740:
	.blkb 9
	.area idata
	.byte 52,52,56,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4738:
	.blkb 9
	.area idata
	.byte 51,56,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4736:
	.blkb 9
	.area idata
	.byte 51,50,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4734:
	.blkb 9
	.area idata
	.byte 50,53,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4732:
	.blkb 9
	.area idata
	.byte 50,50,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4730:
	.blkb 9
	.area idata
	.byte 49,57,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4728:
	.blkb 9
	.area idata
	.byte 49,54,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4726:
	.blkb 9
	.area idata
	.byte 49,50,56,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4724:
	.blkb 9
	.area idata
	.byte 49,49,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4722:
	.blkb 8
	.area idata
	.byte 57,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4720:
	.blkb 8
	.area idata
	.byte 56,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4718:
	.blkb 8
	.area idata
	.byte 54,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4716:
	.blkb 8
	.area idata
	.byte 53,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4714:
	.blkb 8
	.area idata
	.byte 52,56,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4712:
	.blkb 8
	.area idata
	.byte 52,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4710:
	.blkb 8
	.area idata
	.byte 51,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4709:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'d,'a,'t,'a,'r,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4642:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4597:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4574:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4551:
	.blkb 8
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4528:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4505:
	.blkb 9
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4469:
	.blkb 14
	.area idata
	.byte 'O,'r,'i,'g,'i,'n,'a,'t,'o,'r,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4433:
	.blkb 12
	.area idata
	.byte 'R,'e,'v,'i,'s,'i,'o,'n,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4396:
	.blkb 3
	.area idata
	.byte 51,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4394:
	.blkb 6
	.area idata
	.byte 50,57,46,57,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4393:
	.blkb 11
	.area idata
	.byte 'F,'r,'a,'m,'e,32,'R,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4356:
	.blkb 11
	.area idata
	.byte 55,46,49,32,'S,'c,'r,'e,'e,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4351:
	.blkb 4
	.area idata
	.byte 55,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4346:
	.blkb 4
	.area idata
	.byte 52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4341:
	.blkb 6
	.area idata
	.byte 50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4336:
	.blkb 4
	.area idata
	.byte 50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4331:
	.blkb 2
	.area idata
	.byte 52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4326:
	.blkb 4
	.area idata
	.byte 53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4321:
	.blkb 6
	.area idata
	.byte 50,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4316:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4311:
	.blkb 4
	.area idata
	.byte 51,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4306:
	.blkb 6
	.area idata
	.byte 52,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4301:
	.blkb 4
	.area idata
	.byte 52,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4296:
	.blkb 4
	.area idata
	.byte 53,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4291:
	.blkb 4
	.area idata
	.byte 56,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4286:
	.blkb 6
	.area idata
	.byte 50,43,53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4281:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4276:
	.blkb 8
	.area idata
	.byte 51,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4271:
	.blkb 4
	.area idata
	.byte 52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4266:
	.blkb 6
	.area idata
	.byte 52,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4261:
	.blkb 8
	.area idata
	.byte 52,43,50,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4256:
	.blkb 6
	.area idata
	.byte 52,43,50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4251:
	.blkb 4
	.area idata
	.byte 52,43,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4246:
	.blkb 8
	.area idata
	.byte 53,46,49,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4244:
	.blkb 6
	.area idata
	.byte 53,46,49,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4243:
	.blkb 14
	.area idata
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4231:
	.blkb 23
	.area idata
	.byte 'E,'E,'P,'P,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4208:
	.blkb 15
	.area idata
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4172:
	.blkb 17
	.area idata
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4135:
	.blkb 9
	.area idata
	.byte 'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4133:
	.blkb 13
	.area idata
	.byte 'N,'o,'t,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4132:
	.blkb 5
	.area idata
	.byte 'V,'A,'N,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4086:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4049:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'A,'C,51
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4044:
	.blkb 15
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4039:
	.blkb 11
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'P,'C,'M,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4037:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L4000:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3995:
	.blkb 11
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3990:
	.blkb 14
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3985:
	.blkb 15
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3980:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3975:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3970:
	.blkb 7
	.area idata
	.byte 'S,'D,32,54,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3965:
	.blkb 7
	.area idata
	.byte 'S,'D,32,53,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3963:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3962:
	.blkb 4
	.area idata
	.byte 'S,'D,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3939:
	.blkb 5
	.area idata
	.byte 'N,'a,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3927:
	.blkb 50
	.area idata
	.byte 'M,'D,45,'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'o,'r,32
	.byte 'w,47,32,'V,'A,'N,'C,32,'D,'e,'t,'e,'c,'t,'i,'o
	.byte 'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3904:
	.blkb 13
	.area idata
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3889:
	.blkb 5
	.area idata
	.byte 49,46,48,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3866:
	.blkb 8
	.area idata
	.byte 'P,'r,'o,'d,'u,'c,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3854:
	.blkb 8
	.area idata
	.byte 'M,54,50,48,53,'C,'R,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3831:
	.blkb 9
	.area idata
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3819:
	.blkb 18
	.area idata
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3796:
	.blkb 8
	.area idata
	.byte 'W,'e,'b,'s,'i,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
L3784:
	.blkb 18
	.area idata
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\tabs\Dashboard2.c
; }
; /******************************************************************************/
; 
; 							
