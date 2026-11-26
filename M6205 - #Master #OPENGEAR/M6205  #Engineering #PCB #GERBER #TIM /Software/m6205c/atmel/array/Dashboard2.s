	.module Dashboard2.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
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
	.byte 5,7
	.byte 2,2
	.byte 2,3
	.dbsym e Menu1OID_Message _Menu1OID_Message A[20:20]kc
_Menu2OID_Message::
	.byte 0,0
	.byte 2,15
	.byte 5,6
	.byte 2,16
	.byte 2,20
	.byte 2,21
	.byte 2,22
	.byte 5,2
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,4
	.byte 6,5
	.byte 6,6
	.byte 6,7
	.byte 6,8
	.byte 6,9
	.byte 5,3
	.byte 6,19
	.byte 6,20
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 5,1
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.dbsym e Menu2OID_Message _Menu2OID_Message A[70:70]kc
_ParamOIDS_Message::
	.byte 0,0
	.byte 0,31
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.byte 1,4
	.byte 5,1
	.byte 5,2
	.byte 5,3
	.byte 5,4
	.byte 5,5
	.byte 5,6
	.byte 5,7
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
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,4
	.byte 6,5
	.byte 6,6
	.byte 6,7
	.byte 6,8
	.byte 6,9
	.byte 6,17
	.byte 6,18
	.byte 6,19
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 6,20
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.byte 2,17
	.byte 2,18
	.byte 2,19
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[108:108]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e line_number_LSB _line_number_LSB c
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
	.byte 2,11
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'A,'C
	.byte 45,51
	.byte 0
	.dbsym e Response52_Message _Response52_Message A[15:15]kc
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
	.byte 6,7
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,0
	.dbsym e Response56_Message _Response56_Message A[12:12]kc
_Response57_Message::
	.byte 0,5
	.byte 7,6
	.byte 'P,'G
	.byte 'M,32
	.byte 52,0
	.dbsym e Response57_Message _Response57_Message A[10:10]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e aes_lock2 _aes_lock2 c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e psdi_format _psdi_format c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e audio2 _audio2 c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbsym e frame_tx _frame_tx c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 333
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
; void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void);
; 
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_65_75(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_68_78(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_69_79(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_613_713(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_614_714(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_616_716(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE(unsigned char OID1, unsigned char OID2);
; 
; unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
; 	
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x07, 0x02, 0x02, 0x02, 0x03};
; const char Menu2OID_Message[] = {0x00, 0x00, 0x02, 15,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
; 														5,2, 6,1, 6,2, 6,3, 6,4, 6,5, 6, 6, 6, 7, 6, 0x8, 6,0x9,
; 	  	   					  		   		 	   	    
; 	  	   					  		   		 	       5,3, 
; 													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; 
; 
; #ifndef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 31, 
; 	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 
; 							
; 							0x05, 0x01, 5, 2, 5,3, 5,4, 5,5, 5,6, 5,7, 
; 							
; 							0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 
; 							0x02, 0x0D,	0x02, 0x0F,	2, 0x16,
; 							
; 							0x02, 0x14, 0x02, 0x0E,
; 							2,    0x15, 2,    0x10,
; 							
; 							6, 1,    6, 2,    6, 3,    6, 4,    6, 5,  
; 							6, 6,    6, 7,	  6, 8,    6, 9,
; 							6, 0x11, 6, 0x12, 6, 0x13, 6, 0x15, 6, 0x16,  
; 							6, 0x17, 6, 0x18, 6, 0x19, 
; 							6, 0x1A, 6, 0x1B, 6, 0x14, 
; 							
; /*							7, 1,    7, 2,    7, 3,    7, 4,    7, 5,  
; 							7, 0x11, 7, 0x12, 7, 0x13, 7, 0x15, 7, 0x16,  
; 							7, 0x17, 7, 0x18, 7, 0x19, 7, 6,    7, 7,
; 							7, 0x1A, 7, 0x1B, 7, 0x14, 
; */														
; 							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
; 							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
; 							
; 							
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
; unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;
; 							
; 
; const char Response615_Message[] = {0x00, 0x06, 0x15, 5, chL, chI, chN, chE, NULL};
; 
; 
; /*// Center Downmix
; const char Parameter812_Message[] = {0x00, 0x08, 0x12, 41, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Surround Downmix
; const char Parameter813_Message[] = {0x00, 0x08, 0x13, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // DIALNORM
; const char Parameter911_Message[] = {0x00, 0x09, 0x11, 24, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
; const char Parameter912_Message[] = {0x00, 0x09, 0x12, 41, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Surround Downmix
; const char Parameter913_Message[] = {0x00, 0x09, 0x13, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; */			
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
; */
; char Response41_Message[128];
; char Response42_Message[128];
; char Response43_Message[128];
; char Response44_Message[128];
; char Response45_Message[128];
; char Response46_Message[128];
; //char Response47_Message[128];
; 
; 
; const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};
; 
; 
; const char Response52_Message[] = {0x00, 0x05, 0x02, 11, chD, cho, chl, chb, chy, SPACE, chA, chC, DASH, NO3, NULL,};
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
; const char Response56_Message[] = {0x00, 0x05, 0x06, 7, chD, cho, chl, chb, chy, SPACE, chE, NULL};
; 
; 
; const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};
; 
; /*const char Response61_Message[] = {0x00, 0x06, 0x01, 8,  
; 							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
; 							0x00, 0x06, 0x00, 0x07,
; 							};*/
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
; MultiFrameMessage MenuName5, Menu6OID, Response41, Response42, Response43, Response44, Response56, Response57;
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
	.dbline 334
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X16
	xjmp L5
X16:
X0:
	.dbline 334
	.dbline 335
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L7
X1:
	.dbline 335
	.dbline 336
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 337
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 338
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 340
; 	   //signal_status_change = YES;
; 	   }
	xjmp L8
L7:
	.dbline 341
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L9
X2:
	.dbline 341
	.dbline 342
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 343
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 344
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 346
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 347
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
	.dbline 347
	.dbline 348
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 349
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 350
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 351
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 352
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 353
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 354
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 355
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 356
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 357
; 	   } 
	xjmp L12
L11:
	.dbline 358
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
	.dbline 358
	.dbline 359
; 	   parameter_refresh = LINE_NUMBER;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 360
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 361
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 362
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 363
; 	   } 
	xjmp L20
L19:
	.dbline 364
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L22
X12:
	.dbline 364
	.dbline 365
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 366
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 367
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 368
; 	   }
	xjmp L23
L22:
	.dbline 431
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
	.dbline 431
	.dbline 432
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brlo L26
X15:
	.dbline 433
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L27
L26:
	.dbline 435
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L27:
	.dbline 436
; 	   }
L24:
L23:
L20:
L12:
L10:
L8:
	.dbline 437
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
	.dbline 444
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 449
;    unsigned char temp;
;    
;       
;    
;    *(Response43_Message + 0) = 0x00;
	clr R2
	sts _Response43_Message,R2
	.dbline 450
;    *(Response43_Message + 1) = 0x04;
	ldi R24,4
	sts _Response43_Message+1,R24
	.dbline 451
;    *(Response43_Message + 2) = 0x03;
	ldi R24,3
	sts _Response43_Message+2,R24
	.dbline 452
;    *(Response43_Message + 3) = 124;
	ldi R24,124
	sts _Response43_Message+3,R24
	.dbline 454
;    
;    *(Response44_Message + 0) = 0x00;
	sts _Response44_Message,R2
	.dbline 455
;    *(Response44_Message + 1) = 0x04;
	ldi R24,4
	sts _Response44_Message+1,R24
	.dbline 456
;    *(Response44_Message + 2) = 0x04;
	sts _Response44_Message+2,R24
	.dbline 457
;    *(Response44_Message + 3) = 124;
	ldi R24,124
	sts _Response44_Message+3,R24
	.dbline 459
;   
;    *(Response45_Message + 0) = 0x00;
	sts _Response45_Message,R2
	.dbline 460
;    *(Response45_Message + 1) = 0x04;
	ldi R24,4
	sts _Response45_Message+1,R24
	.dbline 461
;    *(Response45_Message + 2) = 0x05;
	ldi R24,5
	sts _Response45_Message+2,R24
	.dbline 462
;    *(Response45_Message + 3) = 124;
	ldi R24,124
	sts _Response45_Message+3,R24
	.dbline 464
;    
;    *(Response46_Message + 0) = 0x00;
	sts _Response46_Message,R2
	.dbline 465
;    *(Response46_Message + 1) = 0x04;
	ldi R24,4
	sts _Response46_Message+1,R24
	.dbline 466
;    *(Response46_Message + 2) = 0x06;
	ldi R24,6
	sts _Response46_Message+2,R24
	.dbline 467
;    *(Response46_Message + 3) = 124;
	ldi R24,124
	sts _Response46_Message+3,R24
	.dbline 476
;    
; /*   *(Response47_Message + 0) = 0x00;
;    *(Response47_Message + 1) = 0x04;
;    *(Response47_Message + 2) = 0x07;
;    *(Response47_Message + 3) = 124;
;   */
;    //*(ParamBoardRev_Message+8) = board_revision;
;    
;    *(Response41_Message + 0) = 0x00;
	sts _Response41_Message,R2
	.dbline 477
;    *(Response41_Message + 1) = 0x04;
	ldi R24,4
	sts _Response41_Message+1,R24
	.dbline 478
;    *(Response41_Message + 2) = 0x01;
	ldi R24,1
	sts _Response41_Message+2,R24
	.dbline 479
;    *(Response41_Message + 3) = 124;
	ldi R24,124
	sts _Response41_Message+3,R24
	.dbline 481
; 
;    *(Response42_Message + 0) = 0x00;
	sts _Response42_Message,R2
	.dbline 482
;    *(Response42_Message + 1) = 0x04;
	ldi R24,4
	sts _Response42_Message+1,R24
	.dbline 483
;    *(Response42_Message + 2) = 0x02;
	ldi R24,2
	sts _Response42_Message+2,R24
	.dbline 484
;    *(Response42_Message + 3) = 124;
	ldi R24,124
	sts _Response42_Message+3,R24
	.dbline 486
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 487
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 488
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
	.dbline 490
; 
;    WDR();
	wdr
	.dbline 492
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 493
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 494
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
	.dbline 496
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,70
	.dbline 497
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 498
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
	.dbline 520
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
	ldi R20,108
	.dbline 521
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 522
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
	.dbline 524
;    
;    WDR();
	wdr
	.dbline 532
;    
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;    
;    WDR();
	wdr
	.dbline 538
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 625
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
; */
;    temp = sizeof(Response41_Message);
	ldi R20,128
	.dbline 626
;    Response41.length = temp;
	mov R2,R20
	clr R3
	sts _Response41+1,R3
	sts _Response41,R2
	.dbline 627
;    Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response41
	lds R19,_Response41+1
	ldi R16,<_Response41_Message
	ldi R17,>_Response41_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response41+2+1,R11
	sts _Response41+2,R10
	.dbline 629
; 
;    temp = sizeof(Response42_Message);
	.dbline 630
;    Response42.length = temp;
	mov R2,R20
	clr R3
	sts _Response42+1,R3
	sts _Response42,R2
	.dbline 631
;    Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response42
	lds R19,_Response42+1
	ldi R16,<_Response42_Message
	ldi R17,>_Response42_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response42+2+1,R11
	sts _Response42+2,R10
	.dbline 633
; 
;    temp = sizeof(Response43_Message);
	.dbline 634
;    Response43.length = temp;
	mov R2,R20
	clr R3
	sts _Response43+1,R3
	sts _Response43,R2
	.dbline 635
;    Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response43
	lds R19,_Response43+1
	ldi R16,<_Response43_Message
	ldi R17,>_Response43_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response43+2+1,R11
	sts _Response43+2,R10
	.dbline 655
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
	.dbline 656
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 657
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
	.dbline 659
; 
;    temp = sizeof(Response52_Message);
	ldi R20,15
	.dbline 660
;    Response52.length = temp;
	mov R2,R20
	clr R3
	sts _Response52+1,R3
	sts _Response52,R2
	.dbline 661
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
	.dbline 663
; 
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 664
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 665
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
	.dbline 667
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 668
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 669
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
	.dbline 671
; 
;    temp = sizeof(Response55_Message);
	.dbline 672
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 673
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
	.dbline 675
; 
;    temp = sizeof(Response56_Message);
	ldi R20,12
	.dbline 676
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 677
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
	.dbline 679
; 
;    temp = sizeof(Response57_Message);
	ldi R20,10
	.dbline 680
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 681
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
	.dbline 686
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 687
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X51
	xjmp L62
X51:
X17:
	.dbline 687
	.dbline 688
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 689
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L64
X18:
	lds R2,_start_parameter_dump
	tst R2
	brne L64
X19:
	.dbline 689
	.dbline 691
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 692
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 694
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 695
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 696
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
	.dbline 698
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
	.dbline 701
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 702
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 703
; 	   	  }
	xjmp L63
L64:
	.dbline 704
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X52
	xjmp L67
X52:
X20:
	.dbline 704
	.dbline 705
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 706
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 708
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 709
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X53
	xjmp L69
X53:
X21:
	.dbline 709
	.dbline 710
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 712
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 713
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
	.dbline 715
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
	.dbline 716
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
	.dbline 718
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
	.dbline 720
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L78
X22:
	.dbline 720
	.dbline 721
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
	.dbline 722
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
	.dbline 723
; 			   	  	 }
	xjmp L70
L78:
	.dbline 724
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L84
X23:
	.dbline 724
	.dbline 725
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
	.dbline 726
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
	.dbline 727
; 			   	  	   }
	xjmp L70
L84:
	.dbline 728
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L90
X24:
	.dbline 728
	.dbline 729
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
	.dbline 730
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
	.dbline 731
; 			   	  	   }
	xjmp L70
L90:
	.dbline 732
; 			   	  else{
	.dbline 733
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
	.dbline 734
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
	.dbline 735
; 			   	  	   }
	.dbline 736
; 			   }
	xjmp L70
L69:
	.dbline 738
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X54
	xjmp L100
X54:
X25:
	.dbline 738
	.dbline 739
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 740
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 741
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
	.dbline 743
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
	.dbline 744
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
	.dbline 746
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
	.dbline 748
; 		 	   // value
; 		 	   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L109
X26:
	.dbline 748
	.dbline 749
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
	.dbline 750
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
	.dbline 751
; 			   	  	 }
	xjmp L101
L109:
	.dbline 752
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L115
X27:
	.dbline 752
	.dbline 753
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
	.dbline 754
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
	.dbline 755
; 			   	  	   }
	xjmp L101
L115:
	.dbline 756
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L121
X28:
	.dbline 756
	.dbline 757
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
	.dbline 758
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
	.dbline 759
; 			   	  	   }
	xjmp L101
L121:
	.dbline 760
; 			   	  else{
	.dbline 761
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
	.dbline 762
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
	.dbline 763
; 			   	  	   }
	.dbline 764
; 			   }
	xjmp L101
L100:
	.dbline 954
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
	xjmp L131
X55:
X29:
	.dbline 954
	.dbline 955
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 956
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 957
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
	.dbline 959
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
	.dbline 960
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
	.dbline 962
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
	.dbline 964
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
	.dbline 965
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
	.dbline 966
; 			   }
	xjmp L132
L131:
	.dbline 967
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X56
	xjmp L144
X56:
X30:
	.dbline 967
	.dbline 968
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 969
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 970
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
	.dbline 972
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
	.dbline 973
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
	.dbline 975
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
	.dbline 977
; 		 	   // value
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L153
X31:
	.dbline 977
	.dbline 978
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
	.dbline 979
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
	.dbline 980
; 			   	  }
	xjmp L145
L153:
	.dbline 981
; 			   else{ 
	.dbline 982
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
	.dbline 983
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
	.dbline 984
; 			   	  }
	.dbline 985
; 			   }
	xjmp L145
L144:
	.dbline 987
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X57
	xjmp L163
X57:
X32:
	.dbline 987
	.dbline 988
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 989
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 990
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
	.dbline 992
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
	.dbline 993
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
	.dbline 995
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
	.dbline 997
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L172
X33:
	.dbline 997
	.dbline 999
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
	.dbline 1000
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
	.dbline 1006
; 				  	/* }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L164
L172:
	.dbline 1007
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X58
	xjmp L178
X58:
X34:
	.dbline 1007
	.dbline 1013
; /*			   	  if (sdi_alarm == NO){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X59
	xjmp L180
X59:
X35:
	.dbline 1013
	.dbline 1014
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L182
X36:
	.dbline 1014
	.dbline 1015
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
	.dbline 1016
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
	.dbline 1017
; 				  	 	}
	xjmp L164
L182:
	.dbline 1018
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L188
X37:
	lds R2,_lock60_5994
	tst R2
	brne L188
X38:
	.dbline 1018
	.dbline 1019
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
	.dbline 1020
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
	.dbline 1021
; 				  	 	  }
	xjmp L164
L188:
	.dbline 1022
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X60
	xjmp L164
X60:
X39:
	lds R24,_lock60_5994
	cpi R24,1
	breq X61
	xjmp L164
X61:
X40:
	.dbline 1022
	.dbline 1023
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
	.dbline 1024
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
	.dbline 1025
; 				  	 	  }
	.dbline 1026
; 			   	  	 }
	xjmp L164
L180:
	.dbline 1027
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X62
	xjmp L200
X62:
X41:
	.dbline 1027
	.dbline 1028
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L202
X42:
	lds R2,_lock60_5994
	tst R2
	brne L202
X43:
	.dbline 1028
	.dbline 1029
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
	.dbline 1030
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
	.dbline 1031
; 				  	 	}
	xjmp L164
L202:
	.dbline 1032
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X63
	xjmp L164
X63:
X44:
	lds R24,_lock60_5994
	cpi R24,1
	breq X64
	xjmp L164
X64:
X45:
	.dbline 1032
	.dbline 1033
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
	.dbline 1034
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
	.dbline 1035
; 				  	 	}
	.dbline 1036
; 			   	  	 }
	xjmp L164
L200:
	.dbline 1037
; 				  else{
	.dbline 1038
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
	.dbline 1039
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
	.dbline 1040
; 				  	 }	
	.dbline 1042
; 				  //}
; 				  }
	xjmp L164
L178:
	.dbline 1043
; 			   else{
	.dbline 1045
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
	.dbline 1046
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
	.dbline 1052
; 				 /* 	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 1053
; 			   }
	xjmp L164
L163:
	.dbline 1054
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X65
	xjmp L222
X65:
X46:
	.dbline 1054
	.dbline 1055
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1056
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1057
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1058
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
	.dbline 1060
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
	.dbline 1061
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
	.dbline 1063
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
	.dbline 1065
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L231
X47:
	.dbline 1065
	.dbline 1066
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
	.dbline 1067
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
	.dbline 1068
; 			   	 	}
	xjmp L232
L231:
	.dbline 1069
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L237
X48:
	.dbline 1069
	.dbline 1070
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
	.dbline 1071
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
	.dbline 1072
; 			   	 	}
	xjmp L238
L237:
	.dbline 1073
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L243
X49:
	.dbline 1073
	.dbline 1074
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
	.dbline 1075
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
	.dbline 1076
; 			   	 	}
	xjmp L244
L243:
	.dbline 1077
; 				 else{
	.dbline 1078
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
	.dbline 1079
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
	.dbline 1080
; 			   	 	}
L244:
L238:
L232:
	.dbline 1081
; 			     }
L222:
L164:
L145:
L132:
L101:
L70:
	.dbline 1083
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1084
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1086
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
	.dbline 1088
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1089
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1092
; 	   
; 	   		
; 			}
	xjmp L63
L67:
	.dbline 1093
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L63
X50:
	.dbline 1093
	.dbline 1094
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1096
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1097
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1099
; 	   
; 			}
	.dbline 1101
; 	   
; 	}
	xjmp L63
L62:
	.dbline 1102
;  else{
	.dbline 1103
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1104
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1105
; 	 }
L63:
	.dbline -2
L61:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L2437:
	.word `L2428
	.word `L256
	.word `L259
	.word `L266
	.word `L274
	.word `L256
	.word `L626
	.word `L2201
	.word `L256
	.word `L2424
	.word `L2426
	.word `L256
	.word `L256
	.word `L2330
	.word `L2348
	.word `L2372
	.word `L2404
	.word `L256
	.word `L256
	.word `L2430
	.word `L2432
	.word `L2434
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> R20,R21
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 1109
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1113
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1114
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X482
	xjmp L256
X482:
X66:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X483
	xjmp L256
X483:
X67:
	ldi R24,<L2437
	ldi R25,>L2437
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
	.dbline 1114
L259:
	.dbline 1116
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1117
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1118
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1119
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1122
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
	.dbline 1124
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
	.dbline 1125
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
	.dbline 1128
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L257
L266:
	.dbline 1130
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1132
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
	brne L267
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L267
X70:
	.dbline 1132
	.dbline 1133
; 		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDS_Message
	ldi R19,>_ParamOIDS_Message
	ldi R24,<_ParamOIDS
	ldi R25,>_ParamOIDS
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	sts _frame_count,R16
	.dbline 1134
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1135
; 			}
	xjmp L257
L267:
	.dbline 1136
; 		 else{
	.dbline 1138
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1139
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1141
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
	.dbline 1142
; 		 	 }
	.dbline 1143
; 		 break;
	xjmp L257
L274:
	.dbline 1145
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1146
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
	breq X484
	xjmp L275
X484:
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L275
X72:
	.dbline 1146
	.dbline 1147
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L281
X73:
	.dbline 1147
	.dbline 1148
; 			   MESSAGE_CREATOR_PARAMETER_22();
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 1149
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1150
; 			   }
L281:
	.dbline 1152
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1153
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1154
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X485
	xjmp L257
X485:
X74:
	.dbline 1155
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1156
; 		 	}
	xjmp L257
L275:
	.dbline 1157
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
	breq X486
	xjmp L285
X486:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L285
X76:
	.dbline 1157
	.dbline 1158
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L291
X77:
	.dbline 1158
	.dbline 1159
; 			   MESSAGE_CREATOR_PARAMETER_23();
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 1160
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1161
; 			   }
L291:
	.dbline 1163
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1164
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1165
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X487
	xjmp L257
X487:
X78:
	.dbline 1166
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1167
; 		 	}
	xjmp L257
L285:
	.dbline 1168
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
	breq X488
	xjmp L295
X488:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L295
X80:
	.dbline 1168
	.dbline 1169
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L301
X81:
	.dbline 1169
	.dbline 1170
; 			   MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 1171
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1172
; 			   }
L301:
	.dbline 1174
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1175
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1176
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X489
	xjmp L257
X489:
X82:
	.dbline 1177
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1178
; 		 	}
	xjmp L257
L295:
	.dbline 1179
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
	breq X490
	xjmp L305
X490:
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	brne L305
X84:
	.dbline 1179
	.dbline 1180
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L311
X85:
	.dbline 1180
	.dbline 1181
; 			   MESSAGE_CREATOR_PARAMETER_210();
	xcall _MESSAGE_CREATOR_PARAMETER_210
	.dbline 1182
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1183
; 			   }
L311:
	.dbline 1185
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1186
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1187
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X491
	xjmp L257
X491:
X86:
	.dbline 1188
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1189
; 		 	}
	xjmp L257
L305:
	.dbline 1190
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
	breq X492
	xjmp L315
X492:
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L315
X88:
	.dbline 1190
	.dbline 1191
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L321
X89:
	.dbline 1191
	.dbline 1192
; 			   MESSAGE_CREATOR_PARAMETER_214();
	xcall _MESSAGE_CREATOR_PARAMETER_214
	.dbline 1193
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1194
; 			   }
L321:
	.dbline 1196
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1197
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1198
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X493
	xjmp L257
X493:
X90:
	.dbline 1199
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1200
; 		 	}
	xjmp L257
L315:
	.dbline 1202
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
	breq X494
	xjmp L325
X494:
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L325
X92:
	.dbline 1202
	.dbline 1203
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L331
X93:
	.dbline 1203
	.dbline 1204
; 			   MESSAGE_CREATOR_PARAMETER_215();
	xcall _MESSAGE_CREATOR_PARAMETER_215
	.dbline 1205
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1206
; 			   }
L331:
	.dbline 1208
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1209
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1210
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X495
	xjmp L257
X495:
X94:
	.dbline 1211
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1212
; 		 	}
	xjmp L257
L325:
	.dbline 1213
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
	breq X496
	xjmp L335
X496:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L335
X96:
	.dbline 1213
	.dbline 1214
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L341
X97:
	.dbline 1214
	.dbline 1215
; 			  	 MESSAGE_CREATOR_PARAMETER_216();
	xcall _MESSAGE_CREATOR_PARAMETER_216
	.dbline 1216
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1217
; 				 }
L341:
	.dbline 1219
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1220
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1222
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X497
	xjmp L257
X497:
X98:
	.dbline 1223
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1224
; 		 	  }
	xjmp L257
L335:
	.dbline 1226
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
	breq X498
	xjmp L345
X498:
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L345
X100:
	.dbline 1226
	.dbline 1227
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L351
X101:
	.dbline 1227
	.dbline 1228
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1229
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1230
; 				 }
L351:
	.dbline 1232
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1233
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1235
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X499
	xjmp L257
X499:
X102:
	.dbline 1236
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1237
; 		 	  }
	xjmp L257
L345:
	.dbline 1238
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
	breq X500
	xjmp L355
X500:
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L355
X104:
	.dbline 1238
	.dbline 1239
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L361
X105:
	.dbline 1239
	.dbline 1240
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(7,1);
	ldi R18,1
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1241
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1242
; 				 }
L361:
	.dbline 1244
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1245
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1247
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X501
	xjmp L257
X501:
X106:
	.dbline 1248
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1249
; 		 	  }
	xjmp L257
L355:
	.dbline 1250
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
	breq X502
	xjmp L365
X502:
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L365
X108:
	.dbline 1250
	.dbline 1251
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L371
X109:
	.dbline 1251
	.dbline 1252
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1253
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1254
; 				 }
L371:
	.dbline 1256
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1257
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1259
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X503
	xjmp L257
X503:
X110:
	.dbline 1260
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1261
; 		 	}
	xjmp L257
L365:
	.dbline 1262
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
	breq X504
	xjmp L375
X504:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L375
X112:
	.dbline 1262
	.dbline 1263
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L381
X113:
	.dbline 1263
	.dbline 1264
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1265
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1266
; 				 }
L381:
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
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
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
	breq X505
	xjmp L257
X505:
X114:
	.dbline 1272
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1273
; 		 	}
	xjmp L257
L375:
	.dbline 1274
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
	breq X506
	xjmp L385
X506:
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L385
X116:
	.dbline 1274
	.dbline 1275
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L391
X117:
	.dbline 1275
	.dbline 1276
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1277
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1278
; 				 }
L391:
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
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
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
	breq X507
	xjmp L257
X507:
X118:
	.dbline 1284
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1285
; 		 	}
	xjmp L257
L385:
	.dbline 1286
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
	breq X508
	xjmp L395
X508:
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L395
X120:
	.dbline 1286
	.dbline 1287
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L401
X121:
	.dbline 1287
	.dbline 1288
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1289
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1290
; 				 }
L401:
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
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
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
	breq X509
	xjmp L257
X509:
X122:
	.dbline 1296
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1297
; 		 	}
	xjmp L257
L395:
	.dbline 1298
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
	breq X510
	xjmp L405
X510:
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L405
X124:
	.dbline 1298
	.dbline 1299
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L411
X125:
	.dbline 1299
	.dbline 1300
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1301
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1302
; 				 }
L411:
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
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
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
	breq X511
	xjmp L257
X511:
X126:
	.dbline 1308
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1309
; 		 	}
	xjmp L257
L405:
	.dbline 1310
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
	breq X512
	xjmp L415
X512:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L415
X128:
	.dbline 1310
	.dbline 1311
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L421
X129:
	.dbline 1311
	.dbline 1312
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1313
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1314
; 				 }
L421:
	.dbline 1316
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1317
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1319
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X513
	xjmp L257
X513:
X130:
	.dbline 1320
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1321
; 		 	}
	xjmp L257
L415:
	.dbline 1322
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x8)){ 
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
	breq X514
	xjmp L425
X514:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L425
X132:
	.dbline 1322
	.dbline 1323
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L431
X133:
	.dbline 1323
	.dbline 1324
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,0x8);
	ldi R18,8
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1325
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1326
; 				 }
L431:
	.dbline 1328
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1329
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1331
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X515
	xjmp L257
X515:
X134:
	.dbline 1332
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1333
; 		 	}
	xjmp L257
L425:
	.dbline 1334
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x9)){ 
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
	breq X516
	xjmp L435
X516:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L435
X136:
	.dbline 1334
	.dbline 1335
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L441
X137:
	.dbline 1335
	.dbline 1336
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,0x9);
	ldi R18,9
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1337
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1338
; 				 }
L441:
	.dbline 1340
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1341
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1343
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X517
	xjmp L257
X517:
X138:
	.dbline 1344
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1345
; 		 	}
	xjmp L257
L435:
	.dbline 1563
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(6,0x13);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_613_713(7,0x13);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(6,0x14);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_614_714(7,0x14);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(7,0x15);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(6,0x16);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_616_716(7,0x16);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(6,0x17);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_617_717(7,0x17);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(6,0x18);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_618_718(7,0x18);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(6,0x19);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_619_719(7,0x19);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(6,0x1A);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61A_71A(7,0x1A);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(6,0x1B);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_61B_71B(7,0x1B);
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	}
; 		*/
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
	breq X518
	xjmp L445
X518:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L445
X140:
	.dbline 1563
	.dbline 1564
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L451
X141:
	.dbline 1564
	.dbline 1565
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 1566
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1567
; 			   }
L451:
	.dbline 1569
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1570
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1571
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X519
	xjmp L257
X519:
X142:
	.dbline 1572
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1573
; 		 	}
	xjmp L257
L445:
	.dbline 1574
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
	breq X520
	xjmp L455
X520:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L455
X144:
	.dbline 1574
	.dbline 1575
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L461
X145:
	.dbline 1575
	.dbline 1576
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 1577
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1578
; 			   }
L461:
	.dbline 1580
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1581
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1582
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X521
	xjmp L257
X521:
X146:
	.dbline 1583
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1584
; 		 	}
	xjmp L257
L455:
	.dbline 1585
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
	breq X522
	xjmp L465
X522:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L465
X148:
	.dbline 1585
	.dbline 1586
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L471
X149:
	.dbline 1586
	.dbline 1587
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 1588
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1589
; 			   }
L471:
	.dbline 1591
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1592
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1593
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X523
	xjmp L257
X523:
X150:
	.dbline 1594
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1595
; 		 	}
	xjmp L257
L465:
	.dbline 1596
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
	breq X524
	xjmp L475
X524:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L475
X152:
	.dbline 1596
	.dbline 1597
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L481
X153:
	.dbline 1597
	.dbline 1598
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 1599
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1600
; 			   }
L481:
	.dbline 1602
; 			   
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1603
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1604
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X525
	xjmp L257
X525:
X154:
	.dbline 1605
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1606
; 		 	}
	xjmp L257
L475:
	.dbline 1607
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
	breq X526
	xjmp L485
X526:
X155:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L485
X156:
	.dbline 1607
	.dbline 1608
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L491
X157:
	.dbline 1608
	.dbline 1609
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 1610
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1611
; 			   }
L491:
	.dbline 1613
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1614
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1615
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X527
	xjmp L257
X527:
X158:
	.dbline 1616
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1617
; 		 	}
	xjmp L257
L485:
	.dbline 1618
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
	breq X528
	xjmp L495
X528:
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L495
X160:
	.dbline 1618
	.dbline 1619
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L501
X161:
	.dbline 1619
	.dbline 1620
; 			   MESSAGE_CREATOR_PARAMETER_2D();
	xcall _MESSAGE_CREATOR_PARAMETER_2D
	.dbline 1621
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1622
; 			   }
L501:
	.dbline 1624
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1625
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1626
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X529
	xjmp L257
X529:
X162:
	.dbline 1627
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1628
; 		 	}
	xjmp L257
L495:
	.dbline 1629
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
	breq X530
	xjmp L505
X530:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L505
X164:
	.dbline 1629
	.dbline 1630
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L511
X165:
	.dbline 1630
	.dbline 1631
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 1632
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1633
; 			   }
L511:
	.dbline 1635
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1636
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1637
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X531
	xjmp L257
X531:
X166:
	.dbline 1638
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1639
; 		 	}
	xjmp L257
L505:
	.dbline 1687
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
; 	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X532
	xjmp L515
X532:
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L515
X168:
	.dbline 1687
	.dbline 1688
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L521
X169:
	.dbline 1688
	.dbline 1689
; 			   MESSAGE_CREATOR_PARAMETER_41();
	xcall _MESSAGE_CREATOR_PARAMETER_41
	.dbline 1690
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1691
; 			   }
L521:
	.dbline 1693
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1694
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1695
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X533
	xjmp L257
X533:
X170:
	.dbline 1696
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1697
; 		 	}
	xjmp L257
L515:
	.dbline 1698
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X534
	xjmp L525
X534:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L525
X172:
	.dbline 1698
	.dbline 1699
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L531
X173:
	.dbline 1699
	.dbline 1700
; 			   MESSAGE_CREATOR_PARAMETER_42();
	xcall _MESSAGE_CREATOR_PARAMETER_42
	.dbline 1701
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1702
; 			   }
L531:
	.dbline 1704
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1705
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1706
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X535
	xjmp L257
X535:
X174:
	.dbline 1707
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1708
; 		 	}
	xjmp L257
L525:
	.dbline 1709
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X536
	xjmp L535
X536:
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L535
X176:
	.dbline 1709
	.dbline 1710
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L541
X177:
	.dbline 1710
	.dbline 1711
; 			   MESSAGE_CREATOR_PARAMETER_43();
	xcall _MESSAGE_CREATOR_PARAMETER_43
	.dbline 1712
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1713
; 			   }
L541:
	.dbline 1715
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1716
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1717
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X537
	xjmp L257
X537:
X178:
	.dbline 1718
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1719
; 		 	}
	xjmp L257
L535:
	.dbline 1738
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
	breq X538
	xjmp L545
X538:
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L545
X180:
	.dbline 1738
	.dbline 1739
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L551
X181:
	.dbline 1739
	.dbline 1740
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 1741
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1742
; 			   }
L551:
	.dbline 1744
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1745
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1746
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X539
	xjmp L257
X539:
X182:
	.dbline 1747
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1748
; 		 	}
	xjmp L257
L545:
	.dbline 1749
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
	breq X540
	xjmp L555
X540:
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L555
X184:
	.dbline 1749
	.dbline 1750
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L561
X185:
	.dbline 1750
	.dbline 1751
; 			  	 MESSAGE_CREATOR_PARAMETER_51();
	xcall _MESSAGE_CREATOR_PARAMETER_51
	.dbline 1752
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1753
; 				 }
L561:
	.dbline 1755
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1756
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1758
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X541
	xjmp L257
X541:
X186:
	.dbline 1759
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1760
; 		 	  }
	xjmp L257
L555:
	.dbline 1761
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
	breq X542
	xjmp L565
X542:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L565
X188:
	.dbline 1761
	.dbline 1762
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L571
X189:
	.dbline 1762
	.dbline 1763
; 			  	 MESSAGE_CREATOR_PARAMETER_52();
	xcall _MESSAGE_CREATOR_PARAMETER_52
	.dbline 1764
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1765
; 				 }
L571:
	.dbline 1767
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1768
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1770
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X543
	xjmp L257
X543:
X190:
	.dbline 1771
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1772
; 		 	  }
	xjmp L257
L565:
	.dbline 1773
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
	breq X544
	xjmp L575
X544:
X191:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L575
X192:
	.dbline 1773
	.dbline 1774
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L581
X193:
	.dbline 1774
	.dbline 1775
; 			  	 MESSAGE_CREATOR_PARAMETER_53();
	xcall _MESSAGE_CREATOR_PARAMETER_53
	.dbline 1776
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1777
; 				 }
L581:
	.dbline 1779
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1780
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1782
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X545
	xjmp L257
X545:
X194:
	.dbline 1783
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1784
; 		 	 }
	xjmp L257
L575:
	.dbline 1785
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
	breq X546
	xjmp L585
X546:
X195:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L585
X196:
	.dbline 1785
	.dbline 1786
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L591
X197:
	.dbline 1786
	.dbline 1787
; 			  	 MESSAGE_CREATOR_PARAMETER_54();
	xcall _MESSAGE_CREATOR_PARAMETER_54
	.dbline 1788
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1789
; 				 }
L591:
	.dbline 1791
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1792
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1794
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X547
	xjmp L257
X547:
X198:
	.dbline 1795
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1796
; 		 	}
	xjmp L257
L585:
	.dbline 1797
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
	breq X548
	xjmp L595
X548:
X199:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L595
X200:
	.dbline 1797
	.dbline 1798
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L601
X201:
	.dbline 1798
	.dbline 1799
; 			  	 MESSAGE_CREATOR_PARAMETER_55();
	xcall _MESSAGE_CREATOR_PARAMETER_55
	.dbline 1800
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1801
; 				 }
L601:
	.dbline 1803
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1804
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1806
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X549
	xjmp L257
X549:
X202:
	.dbline 1807
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1808
; 		 	}
	xjmp L257
L595:
	.dbline 1809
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
	breq X550
	xjmp L605
X550:
X203:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L605
X204:
	.dbline 1809
	.dbline 1810
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L611
X205:
	.dbline 1810
	.dbline 1811
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 1812
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1813
; 				 }
L611:
	.dbline 1815
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1816
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1818
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X551
	xjmp L257
X551:
X206:
	.dbline 1819
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1820
; 		 	}
	xjmp L257
L605:
	.dbline 1821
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
	breq X552
	xjmp L615
X552:
X207:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L615
X208:
	.dbline 1821
	.dbline 1822
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L621
X209:
	.dbline 1822
	.dbline 1823
; 			  	 MESSAGE_CREATOR_PARAMETER_57();
	xcall _MESSAGE_CREATOR_PARAMETER_57
	.dbline 1824
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1825
; 				 }
L621:
	.dbline 1827
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1828
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1830
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X553
	xjmp L257
X553:
X210:
	.dbline 1831
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1832
; 		 	}
	xjmp L257
L615:
	.dbline 1834
;   
; 		 else{
	.dbline 1836
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1837
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1839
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
	.dbline 1840
; 		 	 }
	.dbline 1841
; 		 break;
	xjmp L257
L626:
	.dbline 1843
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1844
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
	breq X554
	xjmp L627
X554:
X211:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X555
	xjmp L627
X555:
X212:
	.dbline 1844
	.dbline 1845
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1846
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1847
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
	.dbline 1849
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
	.dbline 1850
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
	.dbline 1852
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
	.dbline 1854
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L644
X213:
	.dbline 1854
	.dbline 1855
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
	.dbline 1856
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
	.dbline 1857
; 			   	  }
	xjmp L257
L644:
	.dbline 1858
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L650
X214:
	.dbline 1858
	.dbline 1859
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
	.dbline 1860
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
	.dbline 1861
; 			   		}
	xjmp L257
L650:
	.dbline 1862
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L656
X215:
	.dbline 1862
	.dbline 1863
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
	.dbline 1864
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
	.dbline 1865
; 			   		}
	xjmp L257
L656:
	.dbline 1866
; 			   else{
	.dbline 1867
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
	.dbline 1868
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
	.dbline 1869
; 			   		}
	.dbline 1870
; 			}
	xjmp L257
L627:
	.dbline 1871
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
	breq X556
	xjmp L666
X556:
X216:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X557
	xjmp L666
X557:
X217:
	.dbline 1871
	.dbline 1872
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1873
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1874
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
	.dbline 1876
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
	.dbline 1877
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
	.dbline 1879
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
	.dbline 1881
; 		 	// value
; 		 	if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L683
X218:
	.dbline 1881
	.dbline 1882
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
	.dbline 1883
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
	.dbline 1884
; 			   	  }
	xjmp L257
L683:
	.dbline 1885
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L689
X219:
	.dbline 1885
	.dbline 1886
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
	.dbline 1887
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
	.dbline 1888
; 			   		}
	xjmp L257
L689:
	.dbline 1889
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L695
X220:
	.dbline 1889
	.dbline 1890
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
	.dbline 1891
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
	.dbline 1892
; 			   		}
	xjmp L257
L695:
	.dbline 1893
; 			   else{
	.dbline 1894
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
	.dbline 1895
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
	.dbline 1896
; 			   		}
	.dbline 1897
; 			}
	xjmp L257
L666:
	.dbline 1898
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
	breq X558
	xjmp L705
X558:
X221:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X559
	xjmp L705
X559:
X222:
	.dbline 1898
	.dbline 1899
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1900
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1901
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
	.dbline 1903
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
	.dbline 1904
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
	.dbline 1906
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
	.dbline 1908
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L722
X223:
	.dbline 1908
	.dbline 1909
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
	.dbline 1910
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
	.dbline 1911
; 			   }
	xjmp L257
L722:
	.dbline 1912
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L728
X224:
	.dbline 1912
	.dbline 1913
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
	.dbline 1914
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
	.dbline 1915
; 			   }
	xjmp L257
L728:
	.dbline 1916
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L734
X225:
	.dbline 1916
	.dbline 1917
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
	.dbline 1918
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
	.dbline 1919
; 			   }
	xjmp L257
L734:
	.dbline 1920
; 			else{
	.dbline 1921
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
	.dbline 1922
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
	.dbline 1923
; 			   }
	.dbline 1928
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L257
L705:
	.dbline 1929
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
	breq X560
	xjmp L744
X560:
X226:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X561
	xjmp L744
X561:
X227:
	.dbline 1929
	.dbline 1930
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1931
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1932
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
	.dbline 1934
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
	.dbline 1935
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
	.dbline 1937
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
	.dbline 1939
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L761
X228:
	.dbline 1939
	.dbline 1940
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
	.dbline 1941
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
	.dbline 1942
; 			   }
	xjmp L257
L761:
	.dbline 1943
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L767
X229:
	.dbline 1943
	.dbline 1944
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
	.dbline 1945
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
	.dbline 1946
; 			   }
	xjmp L257
L767:
	.dbline 1947
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L773
X230:
	.dbline 1947
	.dbline 1948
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
	.dbline 1949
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
	.dbline 1950
; 			   }
	xjmp L257
L773:
	.dbline 1951
; 			else{
	.dbline 1952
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
	.dbline 1953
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
	.dbline 1954
; 			   }
	.dbline 1955
; 			}
	xjmp L257
L744:
	.dbline 1957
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
	breq X562
	xjmp L783
X562:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X563
	xjmp L783
X563:
X232:
	.dbline 1957
	.dbline 1958
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1959
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1960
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
	.dbline 1962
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
	.dbline 1963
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
	.dbline 1965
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
	.dbline 1967
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L800
X233:
	.dbline 1967
	.dbline 1969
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
	.dbline 1970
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
	.dbline 1976
; 				  /*	 }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L257
L800:
	.dbline 1977
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X564
	xjmp L806
X564:
X234:
	.dbline 1977
	.dbline 1979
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
	.dbline 1980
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
	.dbline 1983
; 				 /* 	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X565
	xjmp L812
X565:
X235:
	.dbline 1983
	.dbline 1984
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L814
X236:
	.dbline 1984
	.dbline 1985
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
	.dbline 1986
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
	.dbline 1987
; 				  	 	}
	xjmp L257
L814:
	.dbline 1988
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L820
X237:
	lds R2,_lock60_5994
	tst R2
	brne L820
X238:
	.dbline 1988
	.dbline 1989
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
	.dbline 1990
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
	.dbline 1991
; 				  	 	  }
	xjmp L257
L820:
	.dbline 1992
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X566
	xjmp L257
X566:
X239:
	lds R24,_lock60_5994
	cpi R24,1
	breq X567
	xjmp L257
X567:
X240:
	.dbline 1992
	.dbline 1993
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
	.dbline 1994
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
	.dbline 1995
; 				  	 	  }
	.dbline 1996
; 			   	  	 }
	xjmp L257
L812:
	.dbline 1997
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X568
	xjmp L832
X568:
X241:
	.dbline 1997
	.dbline 1998
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L834
X242:
	lds R2,_lock60_5994
	tst R2
	brne L834
X243:
	.dbline 1998
	.dbline 1999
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
	.dbline 2000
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
	.dbline 2001
; 				  	 	}
	xjmp L257
L834:
	.dbline 2002
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X569
	xjmp L257
X569:
X244:
	lds R24,_lock60_5994
	cpi R24,1
	breq X570
	xjmp L257
X570:
X245:
	.dbline 2002
	.dbline 2003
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
	.dbline 2004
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
	.dbline 2005
; 				  	 	}
	.dbline 2006
; 			   	  	 }
	xjmp L257
L832:
	.dbline 2007
; 				  else{
	.dbline 2008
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
	.dbline 2009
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
	.dbline 2010
; 				  	 }	
	.dbline 2012
; 				  //}
; 				  }
	xjmp L257
L806:
	.dbline 2013
; 			   else{
	.dbline 2015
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
	.dbline 2016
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
	.dbline 2022
; 				  /*	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 2023
; 			   }
	xjmp L257
L783:
	.dbline 2025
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
	breq X571
	xjmp L854
X571:
X246:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X572
	xjmp L854
X572:
X247:
	.dbline 2025
	.dbline 2026
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2027
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2028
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
	.dbline 2030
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
	.dbline 2031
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
	.dbline 2033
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
	.dbline 2035
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L871
X248:
	.dbline 2035
	.dbline 2036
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
	.dbline 2037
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
	.dbline 2038
; 			   }
	xjmp L257
L871:
	.dbline 2039
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L877
X249:
	.dbline 2039
	.dbline 2040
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
	.dbline 2041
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
	.dbline 2042
; 			   }
	xjmp L257
L877:
	.dbline 2043
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L883
X250:
	.dbline 2043
	.dbline 2044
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
	.dbline 2045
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
	.dbline 2046
; 			   }
	xjmp L257
L883:
	.dbline 2047
; 			else{
	.dbline 2048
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
	.dbline 2049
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
	.dbline 2050
; 			   }
	.dbline 2051
; 			}
	xjmp L257
L854:
	.dbline 2053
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
	breq X573
	xjmp L893
X573:
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X574
	xjmp L893
X574:
X252:
	.dbline 2053
	.dbline 2054
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2055
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2056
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
	.dbline 2058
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
	.dbline 2059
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
	.dbline 2061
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
	.dbline 2063
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L910
X253:
	.dbline 2063
	.dbline 2064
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
	.dbline 2065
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
	.dbline 2066
; 			   }
	xjmp L257
L910:
	.dbline 2067
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L916
X254:
	.dbline 2067
	.dbline 2068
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
	.dbline 2069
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
	.dbline 2070
; 			   }
	xjmp L257
L916:
	.dbline 2071
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L922
X255:
	.dbline 2071
	.dbline 2072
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
	.dbline 2073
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
	.dbline 2074
; 			   }
	xjmp L257
L922:
	.dbline 2075
; 			else{
	.dbline 2076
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
	.dbline 2077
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
	.dbline 2078
; 			   }
	.dbline 2079
; 			}
	xjmp L257
L893:
	.dbline 2080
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
	breq X575
	xjmp L932
X575:
X256:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X576
	xjmp L932
X576:
X257:
	.dbline 2080
	.dbline 2081
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2082
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2083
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
	.dbline 2085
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
	.dbline 2086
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
	.dbline 2088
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
	.dbline 2090
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L949
X258:
	.dbline 2090
	.dbline 2091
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
	.dbline 2092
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
	.dbline 2093
; 			   }
	xjmp L257
L949:
	.dbline 2094
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L955
X259:
	.dbline 2094
	.dbline 2095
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
	.dbline 2096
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
	.dbline 2097
; 			   }
	xjmp L257
L955:
	.dbline 2098
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L961
X260:
	.dbline 2098
	.dbline 2099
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
	.dbline 2100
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
	.dbline 2101
; 			   }
	xjmp L257
L961:
	.dbline 2102
; 			else{
	.dbline 2103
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
	.dbline 2104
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
	.dbline 2105
; 			   }
	.dbline 2106
; 			}
	xjmp L257
L932:
	.dbline 2107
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
	breq X577
	xjmp L971
X577:
X261:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X578
	xjmp L971
X578:
X262:
	.dbline 2107
	.dbline 2108
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2109
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2110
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
	.dbline 2112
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
	.dbline 2113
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
	.dbline 2115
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
	.dbline 2117
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L988
X263:
	.dbline 2117
	.dbline 2118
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
	.dbline 2119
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
	.dbline 2120
; 			   }
	xjmp L257
L988:
	.dbline 2121
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L994
X264:
	.dbline 2121
	.dbline 2122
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
	.dbline 2123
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
	.dbline 2124
; 			   }
	xjmp L257
L994:
	.dbline 2125
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L1000
X265:
	.dbline 2125
	.dbline 2126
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
	.dbline 2127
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
	.dbline 2128
; 			   }
	xjmp L257
L1000:
	.dbline 2129
; 			else{
	.dbline 2130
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
	.dbline 2131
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
	.dbline 2132
; 			   }
	.dbline 2133
; 			}
	xjmp L257
L971:
	.dbline 2135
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
	breq X579
	xjmp L1010
X579:
X266:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X580
	xjmp L1010
X580:
X267:
	.dbline 2135
	.dbline 2136
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2137
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2138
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
	.dbline 2140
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
	.dbline 2141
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
	.dbline 2143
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
	.dbline 2145
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L1027
X268:
	.dbline 2145
	.dbline 2146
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
	.dbline 2147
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
	.dbline 2148
; 			   }
	xjmp L257
L1027:
	.dbline 2149
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L1033
X269:
	.dbline 2149
	.dbline 2150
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
	.dbline 2151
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
	.dbline 2152
; 			   }
	xjmp L257
L1033:
	.dbline 2153
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L1039
X270:
	.dbline 2153
	.dbline 2154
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
	.dbline 2155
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
	.dbline 2156
; 			   }
	xjmp L257
L1039:
	.dbline 2157
; 			else{
	.dbline 2158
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
	.dbline 2159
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
	.dbline 2160
; 			   }
	.dbline 2161
; 			}
	xjmp L257
L1010:
	.dbline 2162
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
	breq X581
	xjmp L1049
X581:
X271:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X582
	xjmp L1049
X582:
X272:
	.dbline 2162
	.dbline 2163
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2164
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2165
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
	.dbline 2167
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
	.dbline 2168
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
	.dbline 2170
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
	.dbline 2172
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1066
X273:
	.dbline 2172
	.dbline 2173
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
	.dbline 2174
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
	.dbline 2175
; 			   }
	xjmp L257
L1066:
	.dbline 2176
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1072
X274:
	.dbline 2176
	.dbline 2177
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
	.dbline 2178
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
	.dbline 2179
; 			   }
	xjmp L257
L1072:
	.dbline 2180
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1078
X275:
	.dbline 2180
	.dbline 2181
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
	.dbline 2182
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
	.dbline 2183
; 			   }
	xjmp L257
L1078:
	.dbline 2184
; 			else{
	.dbline 2185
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
	.dbline 2186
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
	.dbline 2187
; 			   }
	.dbline 2188
; 			}
	xjmp L257
L1049:
	.dbline 2190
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
	breq X583
	xjmp L1088
X583:
X276:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X584
	xjmp L1088
X584:
X277:
	.dbline 2190
	.dbline 2191
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2192
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2193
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
	.dbline 2195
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
	.dbline 2196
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
	.dbline 2198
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
	.dbline 2200
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1105
X278:
	.dbline 2200
	.dbline 2201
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
	.dbline 2202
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
	.dbline 2203
; 			   }
	xjmp L257
L1105:
	.dbline 2204
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1111
X279:
	.dbline 2204
	.dbline 2205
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
	.dbline 2206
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
	.dbline 2207
; 			   }
	xjmp L257
L1111:
	.dbline 2208
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1117
X280:
	.dbline 2208
	.dbline 2209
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
	.dbline 2210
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
	.dbline 2211
; 			   }
	xjmp L257
L1117:
	.dbline 2212
; 			else{
	.dbline 2213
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
	.dbline 2214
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
	.dbline 2215
; 			   }
	.dbline 2216
; 			}
	xjmp L257
L1088:
	.dbline 2217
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
	breq X585
	xjmp L1127
X585:
X281:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X586
	xjmp L1127
X586:
X282:
	.dbline 2217
	.dbline 2218
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2219
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2220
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
	.dbline 2222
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
	.dbline 2223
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
	.dbline 2225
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
	.dbline 2227
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1144
X283:
	.dbline 2227
	.dbline 2228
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
	.dbline 2229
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
	.dbline 2230
; 			   }
	xjmp L257
L1144:
	.dbline 2231
; 			else{ 
	.dbline 2232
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
	.dbline 2233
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
	.dbline 2234
; 			   }
	.dbline 2235
; 			}
	xjmp L257
L1127:
	.dbline 2237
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
	breq X587
	xjmp L1154
X587:
X284:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X588
	xjmp L1154
X588:
X285:
	.dbline 2237
	.dbline 2238
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2239
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2240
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
	.dbline 2242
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
	.dbline 2243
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
	.dbline 2245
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
	.dbline 2247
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
	.dbline 2248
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
	.dbline 2249
; 			}
	xjmp L257
L1154:
	.dbline 2250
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
	breq X589
	xjmp L1175
X589:
X286:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1175
X287:
	.dbline 2250
	.dbline 2251
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1181
X288:
	.dbline 2251
	.dbline 2252
; 			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
	.dbline 2253
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2254
; 				 }
L1181:
	.dbline 2256
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2257
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2259
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X590
	xjmp L257
X590:
X289:
	.dbline 2260
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2261
; 		 	  }
	xjmp L257
L1175:
	.dbline 2263
; #ifdef RAW_DATA	 
;     	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X591
	xjmp L1185
X591:
X290:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1185
X291:
	.dbline 2263
	.dbline 2264
; 		 	raw_data_tx = YES;
	ldi R24,1
	sts _raw_data_tx,R24
	.dbline 2265
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L1191
X292:
	.dbline 2265
	.dbline 2266
; 			   temp = sizeof(Response41_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2267
;    			   Response41.length = temp;
	sts _Response41+1,R21
	sts _Response41,R20
	.dbline 2268
;    			   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response41_Message
	ldi R17,>_Response41_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response41+2+1,R13
	sts _Response41+2,R12
	.dbline 2269
; 			   }
L1191:
	.dbline 2271
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response41, Response41_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response41_Message
	ldi R19,>_Response41_Message
	ldi R24,<_Response41
	ldi R25,>_Response41
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2272
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2274
; 			
; 			}
	xjmp L257
L1185:
	.dbline 2275
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X592
	xjmp L1194
X592:
X293:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1194
X294:
	.dbline 2275
	.dbline 2276
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L1200
X295:
	.dbline 2276
	.dbline 2277
; 			   temp = sizeof(Response42_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2278
;    			   Response42.length = temp;
	sts _Response42+1,R21
	sts _Response42,R20
	.dbline 2279
;    			   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response42_Message
	ldi R17,>_Response42_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response42+2+1,R13
	sts _Response42+2,R12
	.dbline 2280
; 			   }
L1200:
	.dbline 2282
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response42, Response42_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response42_Message
	ldi R19,>_Response42_Message
	ldi R24,<_Response42
	ldi R25,>_Response42
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2283
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2285
; 			
; 			}
	xjmp L257
L1194:
	.dbline 2286
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X593
	xjmp L1203
X593:
X296:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X594
	xjmp L1203
X594:
X297:
	.dbline 2286
	.dbline 2287
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L1209
X298:
	.dbline 2287
	.dbline 2288
; 			   temp = sizeof(Response43_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2289
;    			   Response43.length = temp;
	sts _Response43+1,R21
	sts _Response43,R20
	.dbline 2290
;    			   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response43_Message
	ldi R17,>_Response43_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response43+2+1,R13
	sts _Response43+2,R12
	.dbline 2291
; 			   }
L1209:
	.dbline 2292
; 			frame_count = MultiFrameMessageTransmission1(Response43, Response43_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response43_Message
	ldi R19,>_Response43_Message
	ldi R24,<_Response43
	ldi R25,>_Response43
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2293
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2294
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X595
	xjmp L257
X595:
X299:
	.dbline 2295
; 			   raw_data_tx = NO;
	clr R2
	sts _raw_data_tx,R2
	.dbline 2296
; 			}
	xjmp L257
L1203:
	.dbline 2334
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
	brne L1214
X300:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1214
X301:
	.dbline 2334
	.dbline 2335
; 			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response51_Message
	ldi R19,>_Response51_Message
	ldi R24,<_Response51
	ldi R25,>_Response51
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2336
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2337
; 			}
	xjmp L257
L1214:
	.dbline 2338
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
	brne L1220
X302:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1220
X303:
	.dbline 2338
	.dbline 2339
; 			frame_count = MultiFrameMessageTransmission(Response52, Response52_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response52_Message
	ldi R19,>_Response52_Message
	ldi R24,<_Response52
	ldi R25,>_Response52
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2340
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2341
; 			}
	xjmp L257
L1220:
	.dbline 2342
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
	brne L1226
X304:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1226
X305:
	.dbline 2342
	.dbline 2343
; 			frame_count = MultiFrameMessageTransmission(Response53, Response53_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response53_Message
	ldi R19,>_Response53_Message
	ldi R24,<_Response53
	ldi R25,>_Response53
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2344
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2345
; 			}
	xjmp L257
L1226:
	.dbline 2346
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
	brne L1232
X306:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1232
X307:
	.dbline 2346
	.dbline 2347
; 			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response54_Message
	ldi R19,>_Response54_Message
	ldi R24,<_Response54
	ldi R25,>_Response54
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2348
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2349
; 			}
	xjmp L257
L1232:
	.dbline 2350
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
	brne L1238
X308:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1238
X309:
	.dbline 2350
	.dbline 2351
; 			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response55_Message
	ldi R19,>_Response55_Message
	ldi R24,<_Response55
	ldi R25,>_Response55
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2352
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2353
; 			}
	xjmp L257
L1238:
	.dbline 2354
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
	brne L1244
X310:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1244
X311:
	.dbline 2354
	.dbline 2355
; 			frame_count = MultiFrameMessageTransmission(Response56, Response56_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response56_Message
	ldi R19,>_Response56_Message
	ldi R24,<_Response56
	ldi R25,>_Response56
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2356
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2357
; 			}
	xjmp L257
L1244:
	.dbline 2358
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
	brne L1250
X312:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1250
X313:
	.dbline 2358
	.dbline 2359
; 			frame_count = MultiFrameMessageTransmission(Response57, Response57_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response57_Message
	ldi R19,>_Response57_Message
	ldi R24,<_Response57
	ldi R25,>_Response57
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2360
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2361
; 			}
	xjmp L257
L1250:
	.dbline 2363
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
	breq X596
	xjmp L1256
X596:
X314:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X597
	xjmp L1256
X597:
X315:
	.dbline 2363
	.dbline 2364
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2365
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2366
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
	.dbline 2368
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
	.dbline 2369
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
	.dbline 2371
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
	.dbline 2373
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
	.dbline 2374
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
	.dbline 2375
; 			}
	xjmp L257
L1256:
	.dbline 2376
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
	breq X598
	xjmp L1277
X598:
X316:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X599
	xjmp L1277
X599:
X317:
	.dbline 2376
	.dbline 2377
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2378
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2379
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
	.dbline 2381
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
	.dbline 2382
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
	.dbline 2384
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
	.dbline 2386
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
	.dbline 2387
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
	.dbline 2388
; 			}
	xjmp L257
L1277:
	.dbline 2390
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
	breq X600
	xjmp L1298
X600:
X318:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X601
	xjmp L1298
X601:
X319:
	.dbline 2390
	.dbline 2391
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2392
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2393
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
	.dbline 2395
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
	.dbline 2396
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
	.dbline 2398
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
	.dbline 2400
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
	.dbline 2401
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
	.dbline 2402
; 			}
	xjmp L257
L1298:
	.dbline 2403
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
	breq X602
	xjmp L1319
X602:
X320:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X603
	xjmp L1319
X603:
X321:
	.dbline 2403
	.dbline 2404
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2405
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2406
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
	.dbline 2408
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
	.dbline 2409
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
	.dbline 2411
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
	.dbline 2413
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
	.dbline 2414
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
	.dbline 2415
; 			}
	xjmp L257
L1319:
	.dbline 2417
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
	breq X604
	xjmp L1340
X604:
X322:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1340
X323:
	.dbline 2417
	.dbline 2418
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1346
X324:
	.dbline 2418
	.dbline 2419
; 			   MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE
	.dbline 2420
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2421
; 			   }
L1346:
	.dbline 2423
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2424
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2425
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X605
	xjmp L257
X605:
X325:
	.dbline 2426
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2427
; 		 	}
	xjmp L257
L1340:
	.dbline 2428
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
	breq X606
	xjmp L1350
X606:
X326:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1350
X327:
	.dbline 2428
	.dbline 2429
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1356
X328:
	.dbline 2429
	.dbline 2430
; 			   MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE
	.dbline 2431
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2432
; 			   }
L1356:
	.dbline 2434
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2435
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2436
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X607
	xjmp L257
X607:
X329:
	.dbline 2437
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2438
; 		 	}
	xjmp L257
L1350:
	.dbline 2439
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
	breq X608
	xjmp L1360
X608:
X330:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1360
X331:
	.dbline 2439
	.dbline 2440
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1366
X332:
	.dbline 2440
	.dbline 2441
; 			   MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE
	.dbline 2442
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2443
; 			   }
L1366:
	.dbline 2445
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2446
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2447
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X609
	xjmp L257
X609:
X333:
	.dbline 2448
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2449
; 		 	}
	xjmp L257
L1360:
	.dbline 2450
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
	breq X610
	xjmp L1370
X610:
X334:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1370
X335:
	.dbline 2450
	.dbline 2451
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1376
X336:
	.dbline 2451
	.dbline 2452
; 			   MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE
	.dbline 2453
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2454
; 			   }
L1376:
	.dbline 2456
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2457
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2458
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X611
	xjmp L257
X611:
X337:
	.dbline 2459
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2460
; 		 	}
	xjmp L257
L1370:
	.dbline 2461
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
	breq X612
	xjmp L1380
X612:
X338:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1380
X339:
	.dbline 2461
	.dbline 2462
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1386
X340:
	.dbline 2462
	.dbline 2463
; 			   MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE
	.dbline 2464
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2465
; 			   }
L1386:
	.dbline 2467
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2468
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2469
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X613
	xjmp L257
X613:
X341:
	.dbline 2470
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2471
; 		 	}
	xjmp L257
L1380:
	.dbline 2472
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
	breq X614
	xjmp L1390
X614:
X342:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1390
X343:
	.dbline 2472
	.dbline 2473
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1396
X344:
	.dbline 2473
	.dbline 2474
; 			   MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE
	.dbline 2475
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2476
; 			   }
L1396:
	.dbline 2478
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2479
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2480
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X615
	xjmp L257
X615:
X345:
	.dbline 2481
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2482
; 		 	}
	xjmp L257
L1390:
	.dbline 2483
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
	breq X616
	xjmp L1400
X616:
X346:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1400
X347:
	.dbline 2483
	.dbline 2484
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1406
X348:
	.dbline 2484
	.dbline 2485
; 			   MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE
	.dbline 2486
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2487
; 			   }
L1406:
	.dbline 2489
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2490
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2491
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X617
	xjmp L257
X617:
X349:
	.dbline 2492
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2493
; 		 	}
	xjmp L257
L1400:
	.dbline 2494
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x8)){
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
	breq X618
	xjmp L1410
X618:
X350:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L1410
X351:
	.dbline 2494
	.dbline 2495
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1416
X352:
	.dbline 2495
	.dbline 2496
; 			   MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE(6,0x8);
	ldi R18,8
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE
	.dbline 2497
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2498
; 			   }
L1416:
	.dbline 2500
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2501
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2502
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X619
	xjmp L257
X619:
X353:
	.dbline 2503
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2504
; 		 	}
	xjmp L257
L1410:
	.dbline 2505
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x9)){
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
	breq X620
	xjmp L1420
X620:
X354:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L1420
X355:
	.dbline 2505
	.dbline 2506
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1426
X356:
	.dbline 2506
	.dbline 2507
; 			   MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE(6,0x9);
	ldi R18,9
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE
	.dbline 2508
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2509
; 			   }
L1426:
	.dbline 2511
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2512
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2513
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X621
	xjmp L257
X621:
X357:
	.dbline 2514
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2515
; 		 	}
	xjmp L257
L1420:
	.dbline 2516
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
	breq X622
	xjmp L1430
X622:
X358:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X623
	xjmp L1430
X623:
X359:
	.dbline 2516
	.dbline 2517
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2518
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2519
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
	.dbline 2521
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
	.dbline 2522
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
	.dbline 2524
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
	.dbline 2526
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
	.dbline 2527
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
	.dbline 2528
; 			}
	xjmp L257
L1430:
	.dbline 2529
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
	breq X624
	xjmp L1451
X624:
X360:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X625
	xjmp L1451
X625:
X361:
	.dbline 2529
	.dbline 2530
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2531
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2532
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
	.dbline 2534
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
	.dbline 2535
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
	.dbline 2537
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
	.dbline 2539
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
	.dbline 2540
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
	.dbline 2541
; 			}
	xjmp L257
L1451:
	.dbline 2542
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
	breq X626
	xjmp L1472
X626:
X362:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X627
	xjmp L1472
X627:
X363:
	.dbline 2542
	.dbline 2543
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2544
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2545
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
	.dbline 2547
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
	.dbline 2548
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
	.dbline 2550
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
	.dbline 2552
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
	.dbline 2553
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
	.dbline 2554
; 			}
	xjmp L257
L1472:
	.dbline 2555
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
	breq X628
	xjmp L1493
X628:
X364:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X629
	xjmp L1493
X629:
X365:
	.dbline 2555
	.dbline 2556
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2557
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2558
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
	.dbline 2560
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
	.dbline 2561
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
	.dbline 2563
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
	.dbline 2565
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
	.dbline 2566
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
	.dbline 2567
; 			}
	xjmp L257
L1493:
	.dbline 2568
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
	breq X630
	xjmp L1514
X630:
X366:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X631
	xjmp L1514
X631:
X367:
	.dbline 2568
	.dbline 2569
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2570
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2571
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
	.dbline 2573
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
	.dbline 2574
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
	.dbline 2576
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
	.dbline 2578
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
	.dbline 2579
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
	.dbline 2580
; 			}
	xjmp L257
L1514:
	.dbline 2581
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
	breq X632
	xjmp L1535
X632:
X368:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X633
	xjmp L1535
X633:
X369:
	.dbline 2581
	.dbline 2582
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2583
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2584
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
	.dbline 2586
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
	.dbline 2587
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
	.dbline 2589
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
	.dbline 2591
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
	.dbline 2592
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
	.dbline 2593
; 			}
	xjmp L257
L1535:
	.dbline 2594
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
	breq X634
	xjmp L1556
X634:
X370:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X635
	xjmp L1556
X635:
X371:
	.dbline 2594
	.dbline 2595
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2596
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2597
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
	.dbline 2599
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
	.dbline 2600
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
	.dbline 2602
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
	.dbline 2604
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
	.dbline 2605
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
	.dbline 2606
; 			}
	xjmp L257
L1556:
	.dbline 2607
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
	breq X636
	xjmp L1577
X636:
X372:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X637
	xjmp L1577
X637:
X373:
	.dbline 2607
	.dbline 2608
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2609
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2610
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
	.dbline 2612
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
	.dbline 2613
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
	.dbline 2615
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
	.dbline 2617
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
	.dbline 2618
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
	.dbline 2619
; 			}
	xjmp L257
L1577:
	.dbline 2620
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
	breq X638
	xjmp L1598
X638:
X374:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X639
	xjmp L1598
X639:
X375:
	.dbline 2620
	.dbline 2621
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2622
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2623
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
	.dbline 2625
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
	.dbline 2626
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
	.dbline 2628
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
	.dbline 2630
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
	.dbline 2631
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
	.dbline 2632
; 			}
	xjmp L257
L1598:
	.dbline 2635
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
	breq X640
	xjmp L1619
X640:
X376:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X641
	xjmp L1619
X641:
X377:
	.dbline 2635
	.dbline 2636
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2637
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2638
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
	.dbline 2640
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
	.dbline 2641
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
	.dbline 2643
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
	.dbline 2645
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
	.dbline 2646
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
	.dbline 2647
; 			}
	xjmp L257
L1619:
	.dbline 2648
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
	breq X642
	xjmp L1640
X642:
X378:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X643
	xjmp L1640
X643:
X379:
	.dbline 2648
	.dbline 2649
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2650
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2651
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
	.dbline 2653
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
	.dbline 2654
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
	.dbline 2656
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
	.dbline 2658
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
	.dbline 2659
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
	.dbline 2660
; 			}
	xjmp L257
L1640:
	.dbline 2661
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
	breq X644
	xjmp L1661
X644:
X380:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X645
	xjmp L1661
X645:
X381:
	.dbline 2661
	.dbline 2662
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2663
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2664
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
	.dbline 2666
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
	.dbline 2667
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
	.dbline 2669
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
	.dbline 2671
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
	.dbline 2672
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
	.dbline 2673
; 			}
	xjmp L257
L1661:
	.dbline 2674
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
	breq X646
	xjmp L1682
X646:
X382:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X647
	xjmp L1682
X647:
X383:
	.dbline 2674
	.dbline 2675
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2676
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2677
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
	.dbline 2679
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
	.dbline 2680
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
	.dbline 2682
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
	.dbline 2684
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
	.dbline 2685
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
	.dbline 2686
; 			}
	xjmp L257
L1682:
	.dbline 2687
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
	breq X648
	xjmp L1703
X648:
X384:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X649
	xjmp L1703
X649:
X385:
	.dbline 2687
	.dbline 2688
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2689
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2690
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
	.dbline 2692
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
	.dbline 2693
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
	.dbline 2695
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
	.dbline 2697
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
	.dbline 2698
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
	.dbline 2699
; 			}
	xjmp L257
L1703:
	.dbline 2700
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
	breq X650
	xjmp L1724
X650:
X386:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X651
	xjmp L1724
X651:
X387:
	.dbline 2700
	.dbline 2701
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2702
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2703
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
	.dbline 2705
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
	.dbline 2706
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
	.dbline 2708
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
	.dbline 2710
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
	.dbline 2711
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
	.dbline 2712
; 			}
	xjmp L257
L1724:
	.dbline 2713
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
	breq X652
	xjmp L1745
X652:
X388:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X653
	xjmp L1745
X653:
X389:
	.dbline 2713
	.dbline 2714
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2715
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2716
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
	.dbline 2718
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
	.dbline 2719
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
	.dbline 2721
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
	.dbline 2723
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
	.dbline 2724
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
	.dbline 2725
; 			}
	xjmp L257
L1745:
	.dbline 2726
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
	breq X654
	xjmp L1766
X654:
X390:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X655
	xjmp L1766
X655:
X391:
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
	.dbline 2737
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
	.dbline 2738
; 			}
	xjmp L257
L1766:
	.dbline 2739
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
	breq X656
	xjmp L1787
X656:
X392:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X657
	xjmp L1787
X657:
X393:
	.dbline 2739
	.dbline 2740
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2741
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2742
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
	.dbline 2744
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
	.dbline 2745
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
	.dbline 2747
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
	.dbline 2749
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
	.dbline 2750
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
	.dbline 2751
; 			}
	xjmp L257
L1787:
	.dbline 2752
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
	breq X658
	xjmp L1808
X658:
X394:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X659
	xjmp L1808
X659:
X395:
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
	.dbline 2763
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
	.dbline 2764
; 			}
	xjmp L257
L1808:
	.dbline 2765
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
	breq X660
	xjmp L1829
X660:
X396:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X661
	xjmp L1829
X661:
X397:
	.dbline 2765
	.dbline 2766
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2767
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2768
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
	.dbline 2770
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
	.dbline 2771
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
	.dbline 2773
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
	.dbline 2775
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
	.dbline 2776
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
	.dbline 2777
; 			}
	xjmp L257
L1829:
	.dbline 2778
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
	breq X662
	xjmp L1850
X662:
X398:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X663
	xjmp L1850
X663:
X399:
	.dbline 2778
	.dbline 2779
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2780
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2781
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
	.dbline 2783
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
	.dbline 2784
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
	.dbline 2786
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
	.dbline 2788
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
	.dbline 2789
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
	.dbline 2790
; 			}
	xjmp L257
L1850:
	.dbline 2791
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
	breq X664
	xjmp L1871
X664:
X400:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X665
	xjmp L1871
X665:
X401:
	.dbline 2791
	.dbline 2792
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2793
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2794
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
	.dbline 2796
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
	.dbline 2797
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
	.dbline 2799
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
	.dbline 2801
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
	.dbline 2802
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
	.dbline 2803
; 			}
	xjmp L257
L1871:
	.dbline 2804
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
	breq X666
	xjmp L1892
X666:
X402:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X667
	xjmp L1892
X667:
X403:
	.dbline 2804
	.dbline 2805
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2806
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2807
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
	.dbline 2809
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
	.dbline 2810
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
	.dbline 2812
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
	.dbline 2814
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
	.dbline 2815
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
	.dbline 2816
; 			}
	xjmp L257
L1892:
	.dbline 2817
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
	breq X668
	xjmp L1913
X668:
X404:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X669
	xjmp L1913
X669:
X405:
	.dbline 2817
	.dbline 2818
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2819
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2820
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
	.dbline 2822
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
	.dbline 2823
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
	.dbline 2825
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
	.dbline 2827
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
	.dbline 2828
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
	.dbline 2829
; 			}
	xjmp L257
L1913:
	.dbline 2830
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
	breq X670
	xjmp L1934
X670:
X406:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X671
	xjmp L1934
X671:
X407:
	.dbline 2830
	.dbline 2831
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2832
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2833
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
	.dbline 2835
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
	.dbline 2836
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
	.dbline 2838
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
	.dbline 2840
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
	.dbline 2841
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
	.dbline 2842
; 			}
	xjmp L257
L1934:
	.dbline 2843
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
	breq X672
	xjmp L1955
X672:
X408:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X673
	xjmp L1955
X673:
X409:
	.dbline 2843
	.dbline 2844
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2845
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2846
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
	.dbline 2848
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
	.dbline 2849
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
	.dbline 2851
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
	.dbline 2853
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
	.dbline 2854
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
	.dbline 2855
; 			}
	xjmp L257
L1955:
	.dbline 2856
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
	breq X674
	xjmp L1976
X674:
X410:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X675
	xjmp L1976
X675:
X411:
	.dbline 2856
	.dbline 2857
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2858
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2859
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
	.dbline 2861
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
	.dbline 2862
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
	.dbline 2864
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
	.dbline 2866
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
	.dbline 2867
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
	.dbline 2868
; 			}
	xjmp L257
L1976:
	.dbline 2877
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
	breq X676
	xjmp L1997
X676:
X412:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X677
	xjmp L1997
X677:
X413:
	.dbline 2877
	.dbline 2878
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2879
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2880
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
	.dbline 2882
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
	.dbline 2883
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
	.dbline 2885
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
	.dbline 2887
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
	.dbline 2888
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
	.dbline 2889
; 			}
	xjmp L257
L1997:
	.dbline 2891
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
	breq X678
	xjmp L2018
X678:
X414:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X679
	xjmp L2018
X679:
X415:
	.dbline 2891
	.dbline 2892
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2893
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2894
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
	.dbline 2896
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
	.dbline 2897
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
	.dbline 2899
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
	.dbline 2901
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
	.dbline 2902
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
	.dbline 2903
; 			}
	xjmp L257
L2018:
	.dbline 2905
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
	breq X680
	xjmp L2039
X680:
X416:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X681
	xjmp L2039
X681:
X417:
	.dbline 2905
	.dbline 2906
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2907
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2908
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
	.dbline 2910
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
	.dbline 2911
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
	.dbline 2913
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
	.dbline 2915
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
	.dbline 2916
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
	.dbline 2917
; 			}
	xjmp L257
L2039:
	.dbline 2918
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
	breq X682
	xjmp L2060
X682:
X418:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X683
	xjmp L2060
X683:
X419:
	.dbline 2918
	.dbline 2919
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2920
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2921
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
	.dbline 2923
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
	.dbline 2924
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
	.dbline 2926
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
	.dbline 2928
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
	.dbline 2929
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
	.dbline 2930
; 			}
	xjmp L257
L2060:
	.dbline 2959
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
	breq X684
	xjmp L2081
X684:
X420:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X685
	xjmp L2081
X685:
X421:
	.dbline 2959
	.dbline 2960
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2961
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2962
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
	.dbline 2964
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
	.dbline 2965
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
	.dbline 2967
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
	.dbline 2969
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
	.dbline 2970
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
	.dbline 2972
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L257
L2081:
	.dbline 2973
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
	breq X686
	xjmp L2104
X686:
X422:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X687
	xjmp L2104
X687:
X423:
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
	.dbline 2984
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
	.dbline 2986
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L257
L2104:
	.dbline 2987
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
	breq X688
	xjmp L2127
X688:
X424:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X689
	xjmp L2127
X689:
X425:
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
	.dbline 2998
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
	.dbline 3000
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L257
L2127:
	.dbline 3002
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
	breq X690
	xjmp L2150
X690:
X426:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L2150
X427:
	.dbline 3002
	.dbline 3003
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2156
X428:
	.dbline 3003
	.dbline 3004
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 3005
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3006
; 				 }
L2156:
	.dbline 3008
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3009
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3011
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X691
	xjmp L257
X691:
X429:
	.dbline 3012
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3013
; 		 	  }
	xjmp L257
L2150:
	.dbline 3015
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
	breq X692
	xjmp L2160
X692:
X430:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L2160
X431:
	.dbline 3015
	.dbline 3016
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2166
X432:
	.dbline 3016
	.dbline 3017
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 3018
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3019
; 				 }
L2166:
	.dbline 3021
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3022
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3024
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X693
	xjmp L257
X693:
X433:
	.dbline 3025
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3026
; 		 	  }
	xjmp L257
L2160:
	.dbline 3028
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
	breq X694
	xjmp L2170
X694:
X434:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2170
X435:
	.dbline 3028
	.dbline 3029
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2176
X436:
	.dbline 3029
	.dbline 3030
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 3031
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3032
; 				 }
L2176:
	.dbline 3034
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3035
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3037
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X695
	xjmp L257
X695:
X437:
	.dbline 3038
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3039
; 		 	  }
	xjmp L257
L2170:
	.dbline 3041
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
	breq X696
	xjmp L2180
X696:
X438:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L2180
X439:
	.dbline 3041
	.dbline 3042
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2186
X440:
	.dbline 3042
	.dbline 3043
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 3044
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3045
; 				 }
L2186:
	.dbline 3047
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3048
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3050
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X697
	xjmp L257
X697:
X441:
	.dbline 3051
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3052
; 		 	  }
	xjmp L257
L2180:
	.dbline 3059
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
	breq X698
	xjmp L2190
X698:
X442:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L2190
X443:
	.dbline 3059
	.dbline 3060
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2196
X444:
	.dbline 3060
	.dbline 3061
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 3062
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3063
; 				 }
L2196:
	.dbline 3065
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3066
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3068
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X699
	xjmp L257
X699:
X445:
	.dbline 3069
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3070
; 		 	  }
	xjmp L257
L2190:
	.dbline 3081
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
	.dbline 3083
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3084
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3086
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
	.dbline 3087
; 		 	 }
	.dbline 3088
; 		 break;
	xjmp L257
L2201:
	.dbline 3090
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3091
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
	breq X700
	xjmp L2202
X700:
X446:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X701
	xjmp L2202
X701:
X447:
	.dbline 3091
	.dbline 3292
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
	.dbline 3293
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3294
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
	.dbline 3296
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
	.dbline 3297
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
	.dbline 3299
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
	.dbline 3301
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
	.dbline 3302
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
	.dbline 3303
; 			}
	xjmp L257
L2202:
	.dbline 3319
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
	breq X702
	xjmp L2227
X702:
X448:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X703
	xjmp L2227
X703:
X449:
	.dbline 3319
	.dbline 3320
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3321
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3322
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
	.dbline 3324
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
	.dbline 3325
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
	.dbline 3327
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
	.dbline 3329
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
	.dbline 3330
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
	.dbline 3331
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
	.dbline 3332
; 			}
	xjmp L257
L2227:
	.dbline 3362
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
	breq X704
	xjmp L2254
X704:
X450:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X705
	xjmp L2254
X705:
X451:
	.dbline 3362
	.dbline 3363
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3364
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3365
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
	.dbline 3367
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
	.dbline 3368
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
	.dbline 3370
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
	.dbline 3372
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
	.dbline 3373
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
	.dbline 3375
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L257
L2254:
	.dbline 3376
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
	breq X706
	xjmp L2279
X706:
X452:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X707
	xjmp L2279
X707:
X453:
	.dbline 3376
	.dbline 3377
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3378
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3379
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
	.dbline 3381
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
	.dbline 3382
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
	.dbline 3384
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
	.dbline 3386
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
	.dbline 3387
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
	.dbline 3389
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L257
L2279:
	.dbline 3390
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
	breq X708
	xjmp L2304
X708:
X454:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X709
	xjmp L2304
X709:
X455:
	.dbline 3390
	.dbline 3391
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3392
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3393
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
	.dbline 3395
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
	.dbline 3396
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
	.dbline 3398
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
	.dbline 3400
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
	.dbline 3401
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
	.dbline 3403
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L257
L2304:
	.dbline 3405
; 		
; 		 else{
	.dbline 3407
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3408
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3410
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
	.dbline 3411
; 		 	 }
	.dbline 3412
; 		 break;
	xjmp L257
L2330:
	.dbline 3415
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3416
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
	brne L2331
X456:
	.dbline 3416
	.dbline 3417
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2335
X457:
	.dbline 3417
	.dbline 3418
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 3419
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3420
; 				 }
L2335:
	.dbline 3422
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3423
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3425
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X710
	xjmp L257
X710:
X458:
	.dbline 3426
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3427
; 		 	  }
	xjmp L257
L2331:
	.dbline 3428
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
	brne L2339
X459:
	.dbline 3428
	.dbline 3429
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2343
X460:
	.dbline 3429
	.dbline 3430
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 3431
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3432
; 				 }
L2343:
	.dbline 3434
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3435
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3437
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X711
	xjmp L257
X711:
X461:
	.dbline 3438
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3439
; 		 	  }
	xjmp L257
L2339:
	.dbline 3441
; 		 
; 		 else{
	.dbline 3443
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3444
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3446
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
	.dbline 3447
; 			  }
	.dbline 3448
; 		 break;
	xjmp L257
L2348:
	.dbline 3450
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3451
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 3452
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3454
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
	brne L2349
X462:
	.dbline 3454
	.dbline 3456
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
	.dbline 3458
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
	.dbline 3464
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
	.dbline 3467
; #endif
; 
; 			}
	xjmp L257
L2349:
	.dbline 3468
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
	brne L2360
X463:
	.dbline 3468
	.dbline 3470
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
	.dbline 3472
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
	.dbline 3478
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
	.dbline 3480
; #endif
; 	  		}
	xjmp L257
L2360:
	.dbline 3482
; 		 
; 		 else {
	.dbline 3484
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3485
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3487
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
	.dbline 3489
; 		 	 
; 			  }
	.dbline 3490
; 		 break;
	xjmp L257
L2372:
	.dbline 3492
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3493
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
	breq X712
	xjmp L2373
X712:
X464:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2373
X465:
	.dbline 3493
	.dbline 3494
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2379
X466:
	.dbline 3494
	.dbline 3495
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 3496
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3497
; 				 }
L2379:
	.dbline 3499
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3500
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3502
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X713
	xjmp L257
X713:
X467:
	.dbline 3503
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3504
; 		 	  }
	xjmp L257
L2373:
	.dbline 3505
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
	breq X714
	xjmp L2383
X714:
X468:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2383
X469:
	.dbline 3505
	.dbline 3506
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2389
X470:
	.dbline 3506
	.dbline 3507
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 3508
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3509
; 				 }
L2389:
	.dbline 3511
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3512
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3514
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X715
	xjmp L257
X715:
X471:
	.dbline 3515
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3516
; 		 	  }
	xjmp L257
L2383:
	.dbline 3517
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
	breq X716
	xjmp L2393
X716:
X472:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2393
X473:
	.dbline 3517
	.dbline 3518
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2399
X474:
	.dbline 3518
	.dbline 3519
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 3520
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3521
; 				 }
L2399:
	.dbline 3523
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3524
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3526
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X717
	xjmp L257
X717:
X475:
	.dbline 3527
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3528
; 		 	  }
	xjmp L257
L2393:
	.dbline 3550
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
	.dbline 3552
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3553
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3555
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
	.dbline 3557
; 		 	 
; 			  }
	.dbline 3558
; 		 break;
	xjmp L257
L2404:
	.dbline 3560
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3561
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
	brne L2405
X476:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2405
X477:
	.dbline 3561
	.dbline 3562
; 		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu0OID_Message
	ldi R19,>_Menu0OID_Message
	ldi R24,<_Menu0OID
	ldi R25,>_Menu0OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3563
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3564
; 		 	}
	xjmp L257
L2405:
	.dbline 3565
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
	brne L2411
X478:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2411
X479:
	.dbline 3565
	.dbline 3566
; 		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu1OID_Message
	ldi R19,>_Menu1OID_Message
	ldi R24,<_Menu1OID
	ldi R25,>_Menu1OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3567
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3568
; 		 	}
	xjmp L257
L2411:
	.dbline 3569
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
	brne L2417
X480:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2417
X481:
	.dbline 3569
	.dbline 3570
; 		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3571
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3572
; 		 	}
	xjmp L257
L2417:
	.dbline 3593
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
	.dbline 3595
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3596
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3598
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
	.dbline 3600
; 		 	 
; 			  } 
	.dbline 3601
; 		 break;
	xjmp L257
L2424:
	.dbline 3603
; 	case CANMSG_GET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3605
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3606
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3608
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
	.dbline 3609
; 		 break;
	xjmp L257
L2426:
	.dbline 3612
; 	
; 	case CANMSG_SET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3614
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3615
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3617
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
	.dbline 3618
; 		 break;
	xjmp L257
L2428:
	.dbline 3621
; 	
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3622
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3623
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3625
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
	.dbline 3626
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 3627
; 		 break;
	xjmp L257
L2430:
	.dbline 3629
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3631
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3632
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3634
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
	.dbline 3635
; 		 break;
	xjmp L257
L2432:
	.dbline 3637
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3639
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3640
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3642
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
	.dbline 3643
; 		 break;
	xjmp L257
L2434:
	.dbline 3645
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3647
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3648
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3650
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
	.dbline 3651
; 		 break;
	xjmp L257
L256:
	.dbline 3654
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3656
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3657
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3659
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
	.dbline 3660
; 		}
L257:
	.dbline -2
L255:
	.dbline 0 ; func end
	adiw R28,6
	xjmp pop_xgset303C
	.dbsym l i 3 i
	.dbsym r temp 20 i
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
	.dbline 3695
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
	.dbline 3696
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3697
;  char *p = "www.ward-beck.com";
	ldi R24,<L2439
	ldi R25,>L2439
	movw R10,R24
	.dbline 3699
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3701
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3702
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3703
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 3704
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2444
L2443:
	.dbline 3706
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3707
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
	.dbline 3708
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3709
; 	   }
L2444:
	.dbline 3706
	cp R22,R20
	cpc R23,R21
	brlt L2443
X718:
	.dbline 3710
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3712
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3713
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
L2438:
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
	.dbline 3722
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 3723
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3724
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3725
;  char *p = "Website";
	ldi R24,<L2451
	ldi R25,>L2451
	movw R10,R24
	.dbline 3727
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3729
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3730
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3731
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 3732
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3733
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3734
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3735
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3736
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3737
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3738
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2462
L2461:
	.dbline 3739
;  while (i < string_length){
	.dbline 3740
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
	.dbline 3741
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3742
; 	   }
L2462:
	.dbline 3739
	cp R22,R20
	cpc R23,R21
	brlt L2461
X719:
	.dbline 3743
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3744
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3745
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3746
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3748
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3749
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
L2450:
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
	.dbline 3756
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 3757
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3758
;  char *p = "Ward-Beck Systems";
	ldi R24,<L2474
	ldi R25,>L2474
	movw R10,R24
	.dbline 3760
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3762
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3763
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3764
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 3765
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2479
L2478:
	.dbline 3767
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3768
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
	.dbline 3769
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3770
; 	   }
L2479:
	.dbline 3767
	cp R22,R20
	cpc R23,R21
	brlt L2478
X720:
	.dbline 3771
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3773
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3774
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
L2473:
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
	.dbline 3784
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
	.dbline 3785
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3786
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3787
;  char *p = "Supplier";
	ldi R24,<L2486
	ldi R25,>L2486
	movw R10,R24
	.dbline 3789
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3791
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3792
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3793
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 3794
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3795
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3796
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3797
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3798
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3799
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3800
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2497
L2496:
	.dbline 3801
;  while (i < string_length){
	.dbline 3802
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
	.dbline 3803
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3804
; 	   }
L2497:
	.dbline 3801
	cp R22,R20
	cpc R23,R21
	brlt L2496
X721:
	.dbline 3805
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3806
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3807
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3808
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3810
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3811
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
L2485:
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
	.dbline 3817
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 3818
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3819
;  char *p = "M6205C";
	ldi R24,<L2509
	ldi R25,>L2509
	movw R10,R24
	.dbline 3821
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3823
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3824
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3825
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 3826
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2514
L2513:
	.dbline 3828
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3829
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
	.dbline 3830
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3831
; 	   }
L2514:
	.dbline 3828
	cp R22,R20
	cpc R23,R21
	brlt L2513
X722:
	.dbline 3832
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3834
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3835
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
L2508:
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
	.dbline 3844
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 3845
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3846
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3847
;  char *p = "Product";
	ldi R24,<L2521
	ldi R25,>L2521
	movw R10,R24
	.dbline 3849
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3851
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3852
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3853
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 3854
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3855
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3856
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3857
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3858
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3859
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3860
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2532
L2531:
	.dbline 3861
;  while (i < string_length){
	.dbline 3862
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
	.dbline 3863
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3864
; 	   }
L2532:
	.dbline 3861
	cp R22,R20
	cpc R23,R21
	brlt L2531
X723:
	.dbline 3865
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3866
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3867
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3868
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3870
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3871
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
L2520:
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
	.dbline 3877
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 3878
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3879
;  char *p = "1.00";
	ldi R24,<L2544
	ldi R25,>L2544
	movw R10,R24
	.dbline 3881
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3883
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3884
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3885
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 3886
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2549
L2548:
	.dbline 3888
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3889
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L2551
X724:
	.dbline 3890
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L2552
L2551:
	.dbline 3892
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
L2552:
	.dbline 3893
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3894
; 	   }
L2549:
	.dbline 3888
	cp R22,R20
	cpc R23,R21
	brlt L2548
X725:
	.dbline 3895
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3897
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3898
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
L2543:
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
	.dbline 3908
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
	.dbline 3909
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3910
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3911
;  char *p = "Software Rev";
	ldi R24,<L2559
	ldi R25,>L2559
	movw R10,R24
	.dbline 3913
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3915
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3916
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3917
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 3918
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3919
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3920
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3921
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3922
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3923
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3924
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2570
L2569:
	.dbline 3925
;  while (i < string_length){
	.dbline 3926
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
	.dbline 3927
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3928
; 	   }
L2570:
	.dbline 3925
	cp R22,R20
	cpc R23,R21
	brlt L2569
X726:
	.dbline 3929
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3930
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3931
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3932
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3934
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3935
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
L2558:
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
	.dbline 3947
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
	.dbline 3948
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3949
;  char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
	ldi R24,<L2582
	ldi R25,>L2582
	movw R10,R24
	.dbline 3951
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3953
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3954
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3955
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 3956
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2587
L2586:
	.dbline 3958
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3959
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
	.dbline 3960
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3961
; 	   }
L2587:
	.dbline 3958
	cp R22,R20
	cpc R23,R21
	brlt L2586
X727:
	.dbline 3962
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3964
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3965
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
L2581:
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
	.dbline 3974
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 3975
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3976
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3977
;  char *p = "Name";
	ldi R24,<L2594
	ldi R25,>L2594
	movw R10,R24
	.dbline 3979
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3981
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3982
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3983
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 3984
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3985
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3986
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3987
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3988
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3989
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3990
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2605
L2604:
	.dbline 3991
;  while (i < string_length){
	.dbline 3992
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
	.dbline 3993
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3994
; 	   }
L2605:
	.dbline 3991
	cp R22,R20
	cpc R23,R21
	brlt L2604
X728:
	.dbline 3995
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3996
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3997
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3998
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4000
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4001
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
L2593:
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
;          value -> y+20
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+38
	.even
_MESSAGE_CREATOR_PARAMETER_21::
	xcall push_xgsetF0FC
	sbiw R28,40
	.dbline -1
	.dbline 4021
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
	.dbline 4023
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	.dbline 4023
	clr R10
	clr R11
	.dbline 4023
	clr R20
	clr R21
	.dbline 4024
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4025
;  char *p = "SDI";
	ldi R24,<L2617
	ldi R25,>L2617
	movw R12,R24
	.dbline 4031
;  
;  int string_length_entries;
;  int value[P21_ENTRIES];
;  char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = strlen("SDI");
	ldi R16,<L2617
	ldi R17,>L2617
	xcall _strlen
	movw R22,R16
	.dbline 4033
;  
;  p_entries[0] = "Unlocked";
	ldi R24,<L2618
	ldi R25,>L2618
	std y+3,R25
	std y+2,R24
	.dbline 4034
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 4036
;  
;  p_entries[1] = "SD 525";
	ldi R24,<L2620
	ldi R25,>L2620
	std y+5,R25
	std y+4,R24
	.dbline 4037
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+23,R25
	std y+22,R24
	.dbline 4039
;  
;  p_entries[2] = "SD 625";
	ldi R24,<L2623
	ldi R25,>L2623
	std y+7,R25
	std y+6,R24
	.dbline 4040
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+25,R25
	std y+24,R24
	.dbline 4042
;  
;  p_entries[3] = "HD 1080i/50";
	ldi R24,<L2626
	ldi R25,>L2626
	std y+9,R25
	std y+8,R24
	.dbline 4043
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+27,R25
	std y+26,R24
	.dbline 4045
;  
;  p_entries[4] = "HD 1080i/60";
	ldi R24,<L2629
	ldi R25,>L2629
	std y+11,R25
	std y+10,R24
	.dbline 4046
;  value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	std y+29,R25
	std y+28,R24
	.dbline 4048
;  
;  p_entries[5] = "HD 1080i/59.94";
	ldi R24,<L2632
	ldi R25,>L2632
	std y+13,R25
	std y+12,R24
	.dbline 4049
;  value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	std y+31,R25
	std y+30,R24
	.dbline 4051
;  
;  p_entries[6] = "HD 720p/59.94";
	ldi R24,<L2635
	ldi R25,>L2635
	std y+15,R25
	std y+14,R24
	.dbline 4052
;  value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	std y+33,R25
	std y+32,R24
	.dbline 4054
;  
;  p_entries[7] = "HD 720p/60";
	ldi R24,<L2638
	ldi R25,>L2638
	std y+17,R25
	std y+16,R24
	.dbline 4055
;  value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	std y+35,R25
	std y+34,R24
	.dbline 4057
;  
;  p_entries[8] = "Locked";
	ldi R24,<L2641
	ldi R25,>L2641
	std y+19,R25
	std y+18,R24
	.dbline 4058
;  value[8] = 0x0800;
	ldi R24,2048
	ldi R25,8
	std y+37,R25
	std y+36,R24
	.dbline 4060
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4061
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4062
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4063
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4064
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4065
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4066
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4067
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4068
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4069
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4070
;  i = 0;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	xjmp L2653
L2652:
	.dbline 4071
;  while (i < string_length_parameter){
	.dbline 4072
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+38
	ldd R31,y+39
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+38
	ldd R31,y+39
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4073
; 	   i++;
	ldd R24,y+38
	ldd R25,y+39
	adiw R24,1
	std y+39,R25
	std y+38,R24
	.dbline 4074
; 	   }
L2653:
	.dbline 4071
	ldd R0,y+38
	ldd R1,y+39
	cp R0,R22
	cpc R1,R23
	brlt L2652
X729:
	.dbline 4075
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4076
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 4077
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4078
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 4079
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4080
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4081
;  i = 0;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	xjmp L2664
L2663:
	.dbline 4082
;  while (j < P21_ENTRIES){
	.dbline 4083
;  	  WDR();
	wdr
	.dbline 4084
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 4085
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
	adiw R24,20
	movw R26,R10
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
	.dbline 4086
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
	adiw R24,20
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 4087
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
	.dbline 4088
;  	  i = 0;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	xjmp L2667
L2666:
	.dbline 4089
; 	  while (i < string_length_entries){
	.dbline 4090
;  	   		WDR();
	wdr
	.dbline 4091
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
	ldd R30,y+38
	ldd R31,y+39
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
	ldd R26,y+38
	ldd R27,y+39
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 4092
; 	   		i++;
	ldd R24,y+38
	ldd R25,y+39
	adiw R24,1
	std y+39,R25
	std y+38,R24
	.dbline 4093
; 	   		}
L2667:
	.dbline 4089
	ldd R0,y+38
	ldd R1,y+39
	cp R0,R14
	cpc R1,R15
	brlt L2666
X730:
	.dbline 4094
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
	.dbline 4095
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4096
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4097
;  	  }
L2664:
	.dbline 4082
	movw R24,R10
	cpi R24,9
	ldi R30,0
	cpc R25,R30
	brge X732
	xjmp L2663
X732:
X731:
	.dbline 4099
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4100
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4102
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4103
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
L2616:
	.dbline 0 ; func end
	adiw R28,40
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 20 A[18:9]I
	.dbsym l p_entries 2 A[18:9]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 38 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22 _MESSAGE_CREATOR_PARAMETER_22 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+10
	.even
_MESSAGE_CREATOR_PARAMETER_22::
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 4117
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
	.dbline 4119
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 4119
	clr R10
	clr R11
	.dbline 4119
	clr R20
	clr R21
	.dbline 4120
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4121
;  char *p = "External AES Input 1";
	ldi R24,<L2676
	ldi R25,>L2676
	movw R12,R24
	.dbline 4126
;  
;  int string_length_entries;
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4128
;  
;  p_entries[0] = "Locked";
	ldi R24,<L2641
	ldi R25,>L2641
	std y+3,R25
	std y+2,R24
	.dbline 4130
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L2678
	ldi R25,>L2678
	std y+5,R25
	std y+4,R24
	.dbline 4132
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L2680
	ldi R25,>L2680
	std y+7,R25
	std y+6,R24
	.dbline 4134
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L2682
	ldi R25,>L2682
	std y+9,R25
	std y+8,R24
	.dbline 4137
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4138
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4139
;  *(Current_Message + 2) = 0x02;
	sts _Current_Message+2,R24
	.dbline 4140
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4141
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 4142
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4143
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4144
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4145
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4146
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4147
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2693
L2692:
	.dbline 4148
;  while (i < string_length_parameter){
	.dbline 4149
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
	.dbline 4150
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4151
; 	   }
L2693:
	.dbline 4148
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L2692
X733:
	.dbline 4152
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4153
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4154
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4155
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 4156
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4157
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4158
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2704
L2703:
	.dbline 4159
;  while (j < P22_ENTRIES){
	.dbline 4160
;  	  WDR();
	wdr
	.dbline 4161
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 4162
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
	.dbline 4163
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
	.dbline 4164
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
	.dbline 4165
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2707
L2706:
	.dbline 4166
; 	  while (i < string_length_entries){
	.dbline 4167
;  	   		WDR();
	wdr
	.dbline 4168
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
	.dbline 4169
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4170
; 	   		}
L2707:
	.dbline 4166
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L2706
X734:
	.dbline 4171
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
	.dbline 4172
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4173
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4174
;  	  }
L2704:
	.dbline 4159
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X736
	xjmp L2703
X736:
X735:
	.dbline 4176
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4177
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4179
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4180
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
L2675:
	.dbline 0 ; func end
	adiw R28,12
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[8:4]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 10 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_23 _MESSAGE_CREATOR_PARAMETER_23 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+10
	.even
_MESSAGE_CREATOR_PARAMETER_23::
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 4194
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
	.dbline 4196
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 4196
	clr R10
	clr R11
	.dbline 4196
	clr R20
	clr R21
	.dbline 4197
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4198
;  char *p = "External AES Input 2";
	ldi R24,<L2716
	ldi R25,>L2716
	movw R12,R24
	.dbline 4203
;  
;  int string_length_entries;
;  char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4205
;  
;  p_entries[0] = "Locked";
	ldi R24,<L2641
	ldi R25,>L2641
	std y+3,R25
	std y+2,R24
	.dbline 4207
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L2678
	ldi R25,>L2678
	std y+5,R25
	std y+4,R24
	.dbline 4209
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L2680
	ldi R25,>L2680
	std y+7,R25
	std y+6,R24
	.dbline 4211
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L2682
	ldi R25,>L2682
	std y+9,R25
	std y+8,R24
	.dbline 4213
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4214
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4215
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 4216
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4217
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4218
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4219
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4220
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4221
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4222
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4223
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2730
L2729:
	.dbline 4224
;  while (i < string_length_parameter){
	.dbline 4225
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
	.dbline 4226
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4227
; 	   }
L2730:
	.dbline 4224
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L2729
X737:
	.dbline 4228
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4229
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4230
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4231
;  *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 4232
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4233
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4234
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2741
L2740:
	.dbline 4235
;  while (j < P23_ENTRIES){
	.dbline 4236
;  	  WDR();
	wdr
	.dbline 4237
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 4238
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
	.dbline 4239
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
	.dbline 4240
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
	.dbline 4241
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2744
L2743:
	.dbline 4242
; 	  while (i < string_length_entries){
	.dbline 4243
;  	   		WDR();
	wdr
	.dbline 4244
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
	.dbline 4245
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4246
; 	   		}
L2744:
	.dbline 4242
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L2743
X738:
	.dbline 4247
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
	.dbline 4248
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4249
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4250
;  	  }
L2741:
	.dbline 4235
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X740
	xjmp L2740
X740:
X739:
	.dbline 4252
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4253
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4255
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4256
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
L2715:
	.dbline 0 ; func end
	adiw R28,12
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[8:4]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 10 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2D _MESSAGE_CREATOR_PARAMETER_2D fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+6
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+10
	.even
_MESSAGE_CREATOR_PARAMETER_2D::
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 4269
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
	.dbline 4271
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 4271
	clr R10
	clr R11
	.dbline 4271
	clr R20
	clr R21
	.dbline 4272
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4273
;  char *p = "VANC";
	ldi R24,<L2753
	ldi R25,>L2753
	movw R12,R24
	.dbline 4279
;  
;  int string_length_entries;
;  int value[P2D_ENTRIES];
;  char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4281
;  
;  p_entries[0] = "Not Detected";
	ldi R24,<L2754
	ldi R25,>L2754
	std y+3,R25
	std y+2,R24
	.dbline 4282
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+7,R25
	std y+6,R24
	.dbline 4284
;  
;  p_entries[1] = "Detected";
	ldi R24,<L2756
	ldi R25,>L2756
	std y+5,R25
	std y+4,R24
	.dbline 4285
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+9,R25
	std y+8,R24
	.dbline 4287
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4288
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4289
;  *(Current_Message + 2) = 0x0D;
	ldi R24,13
	sts _Current_Message+2,R24
	.dbline 4290
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4291
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4292
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4293
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4294
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4295
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4296
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4297
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2768
L2767:
	.dbline 4298
;  while (i < string_length_parameter){
	.dbline 4299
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
	.dbline 4300
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4301
; 	   }
L2768:
	.dbline 4298
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L2767
X741:
	.dbline 4302
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4303
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 4304
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4305
;  *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4306
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4307
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4308
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2779
L2778:
	.dbline 4309
;  while (j < P23_ENTRIES){
	.dbline 4310
;  	  WDR();
	wdr
	.dbline 4311
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 4312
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
	adiw R24,6
	movw R26,R10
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
	.dbline 4313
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
	adiw R24,6
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 4314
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
	.dbline 4315
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2782
L2781:
	.dbline 4316
; 	  while (i < string_length_entries){
	.dbline 4317
;  	   		WDR();
	wdr
	.dbline 4318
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
	.dbline 4319
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4320
; 	   		}
L2782:
	.dbline 4316
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L2781
X742:
	.dbline 4321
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
	.dbline 4322
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4323
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4324
;  	  }
L2779:
	.dbline 4309
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X744
	xjmp L2778
X744:
X743:
	.dbline 4326
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4327
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4329
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4330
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
L2752:
	.dbline 0 ; func end
	adiw R28,12
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 6 A[4:2]I
	.dbsym l p_entries 2 A[4:2]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 10 I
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
	.dbline 4339
; }
; /******************************************************************************
; const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x07, 0xff, 0,1};
; */
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
	.dbline 4341
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 4341
	.dbline 4341
	.dbline 4342
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 4343
;  char *p = "VANC Line Number";
	ldi R24,<L2791
	ldi R25,>L2791
	movw R14,R24
	.dbline 4350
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
	.dbline 4352
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 4353
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 4354
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4356
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4357
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4358
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 4359
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 4360
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4361
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4362
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4363
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4364
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4365
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4366
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L2802
L2801:
	.dbline 4367
;  while (i < string_length_parameter){
	.dbline 4368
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
	.dbline 4369
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 4370
; 	   }
L2802:
	.dbline 4367
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L2801
X745:
	.dbline 4371
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4372
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4373
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4374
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
	.dbline 4375
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4376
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
	.dbline 4377
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4378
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
	.dbline 4379
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4381
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4383
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4384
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
L2790:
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
	.dbline 4395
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
	.dbline 4396
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4397
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4398
;  char *p = "Embedded Audio";
	ldi R24,<L2827
	ldi R25,>L2827
	movw R10,R24
	.dbline 4400
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4402
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4403
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4404
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 4405
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4406
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4407
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4408
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4409
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4410
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4411
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2838
L2837:
	.dbline 4412
;  while (i < string_length){
	.dbline 4413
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
	.dbline 4414
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4415
; 	   }
L2838:
	.dbline 4412
	cp R22,R20
	cpc R23,R21
	brlt L2837
X746:
	.dbline 4416
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4417
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4418
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4419
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4421
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4422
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
L2826:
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
	.dbline 4430
; }
; /*****************************************************************************
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; */
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
; {
	.dbline 4431
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4432
;  char *p = "EEPP  ----  ----  ----";
	ldi R24,<L2850
	ldi R25,>L2850
	movw R10,R24
	.dbline 4434
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4436
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4437
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4438
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 4439
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2855
L2854:
	.dbline 4441
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4442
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
	.dbline 4443
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4444
; 	   }
L2855:
	.dbline 4441
	cp R22,R20
	cpc R23,R21
	brlt L2854
X747:
	.dbline 4445
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4447
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4448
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
L2849:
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
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+50
	.even
_MESSAGE_CREATOR_PARAMETER_210::
	xcall push_xgsetF0FC
	sbiw R28,52
	.dbline -1
	.dbline 4484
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
	.dbline 4486
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	.dbline 4486
	clr R10
	clr R11
	.dbline 4486
	clr R20
	clr R21
	.dbline 4487
;  char version_number = 0;
	clr R14
	.dbline 4488
;  char *p = "Configuration";
	ldi R24,<L2862
	ldi R25,>L2862
	movw R12,R24
	.dbline 4493
;  
;  int string_length_entries;
;  char *p_entries[P210_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4495
;  
;  p_entries[0] = "5.1+2";
	ldi R24,<L2863
	ldi R25,>L2863
	std y+3,R25
	std y+2,R24
	.dbline 4497
;  
;  p_entries[1] = "5.1+1+1";
	ldi R24,<L2865
	ldi R25,>L2865
	std y+5,R25
	std y+4,R24
	.dbline 4499
;  
;  p_entries[2] = "4+4";
	ldi R24,<L2867
	ldi R25,>L2867
	std y+7,R25
	std y+6,R24
	.dbline 4501
;  
;  p_entries[3] = "4+2+2";
	ldi R24,<L2869
	ldi R25,>L2869
	std y+9,R25
	std y+8,R24
	.dbline 4503
;  
;  p_entries[4] = "4+2+1+1";
	ldi R24,<L2871
	ldi R25,>L2871
	std y+11,R25
	std y+10,R24
	.dbline 4505
;  
;  p_entries[5] = "4+4x1";
	ldi R24,<L2873
	ldi R25,>L2873
	std y+13,R25
	std y+12,R24
	.dbline 4507
;  
;  p_entries[6] = "4x2";
	ldi R24,<L2875
	ldi R25,>L2875
	std y+15,R25
	std y+14,R24
	.dbline 4509
;  
;  p_entries[7] = "3x2+2x1";
	ldi R24,<L2877
	ldi R25,>L2877
	std y+17,R25
	std y+16,R24
	.dbline 4511
;  
;  p_entries[8] = "2x2+4x2";
	ldi R24,<L2879
	ldi R25,>L2879
	std y+19,R25
	std y+18,R24
	.dbline 4513
;  
;  p_entries[9] = "2+5x1";
	ldi R24,<L2881
	ldi R25,>L2881
	std y+21,R25
	std y+20,R24
	.dbline 4515
;  
;  p_entries[10] = "8x1";
	ldi R24,<L2883
	ldi R25,>L2883
	std y+23,R25
	std y+22,R24
	.dbline 4517
;  
;  p_entries[11] = "5.1";
	ldi R24,<L2885
	ldi R25,>L2885
	std y+25,R25
	std y+24,R24
	.dbline 4519
;  
;  p_entries[12] = "4+2";
	ldi R24,<L2887
	ldi R25,>L2887
	std y+27,R25
	std y+26,R24
	.dbline 4521
;  
;  p_entries[13] = "4+2x1";
	ldi R24,<L2889
	ldi R25,>L2889
	std y+29,R25
	std y+28,R24
	.dbline 4523
;  
;  p_entries[14] = "3x2";
	ldi R24,<L2891
	ldi R25,>L2891
	std y+31,R25
	std y+30,R24
	.dbline 4525
;  
;  p_entries[15] = "2x2+2x1";
	ldi R24,<L2893
	ldi R25,>L2893
	std y+33,R25
	std y+32,R24
	.dbline 4527
;  
;  p_entries[16] = "2+4x1";
	ldi R24,<L2895
	ldi R25,>L2895
	std y+35,R25
	std y+34,R24
	.dbline 4529
;  
;  p_entries[17] = "5x1";
	ldi R24,<L2897
	ldi R25,>L2897
	std y+37,R25
	std y+36,R24
	.dbline 4531
;  
;  p_entries[18] = "4";
	ldi R24,<L2899
	ldi R25,>L2899
	std y+39,R25
	std y+38,R24
	.dbline 4533
;  
;  p_entries[19] = "2+2";
	ldi R24,<L2901
	ldi R25,>L2901
	std y+41,R25
	std y+40,R24
	.dbline 4535
;  
;  p_entries[20] = "2+2x1";
	ldi R24,<L2903
	ldi R25,>L2903
	std y+43,R25
	std y+42,R24
	.dbline 4537
;  
;  p_entries[21] = "4x1";
	ldi R24,<L2905
	ldi R25,>L2905
	std y+45,R25
	std y+44,R24
	.dbline 4539
;  
;  p_entries[22] = "7.1";
	ldi R24,<L2907
	ldi R25,>L2907
	std y+47,R25
	std y+46,R24
	.dbline 4541
;  
;  p_entries[23] = "7.1 Screen";
	ldi R24,<L2909
	ldi R25,>L2909
	std y+49,R25
	std y+48,R24
	.dbline 4543
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4544
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4545
;  *(Current_Message + 2) = 0x10;
	ldi R24,16
	sts _Current_Message+2,R24
	.dbline 4546
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4547
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4548
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4549
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4550
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4551
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 4552
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4553
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2920
L2919:
	.dbline 4554
;  while (i < string_length_parameter){
	.dbline 4555
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+50
	ldd R31,y+51
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+50
	ldd R31,y+51
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4556
; 	   i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 4557
; 	   }
L2920:
	.dbline 4554
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R22
	cpc R1,R23
	brlt L2919
X748:
	.dbline 4558
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4559
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4560
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4561
;  *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,24
	std z+0,R24
	.dbline 4562
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4563
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4564
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2931
L2930:
	.dbline 4565
;  while (j < P210_ENTRIES){
	.dbline 4566
;  	  WDR();
	wdr
	.dbline 4567
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 4568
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
	.dbline 4569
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
	.dbline 4570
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
	.dbline 4571
;  	  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2934
L2933:
	.dbline 4572
; 	  while (i < string_length_entries){
	.dbline 4573
;  	   		WDR();
	wdr
	.dbline 4574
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
	ldd R30,y+50
	ldd R31,y+51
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
	ldd R26,y+50
	ldd R27,y+51
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 4575
; 	   		i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 4576
; 	   		}
L2934:
	.dbline 4572
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R14
	cpc R1,R15
	brlt L2933
X749:
	.dbline 4577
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
	.dbline 4578
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4579
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4580
;  	  }
L2931:
	.dbline 4565
	movw R24,R10
	cpi R24,24
	ldi R30,0
	cpc R25,R30
	brge X751
	xjmp L2930
X751:
X750:
	.dbline 4582
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4583
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4585
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4586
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
L2861:
	.dbline 0 ; func end
	adiw R28,52
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[48:24]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 50 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_214 _MESSAGE_CREATOR_PARAMETER_214 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+6
	.even
_MESSAGE_CREATOR_PARAMETER_214::
	xcall push_xgsetF0FC
	sbiw R28,8
	.dbline -1
	.dbline 4599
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
	.dbline 4601
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 4601
	clr R10
	clr R11
	.dbline 4601
	clr R20
	clr R21
	.dbline 4602
;  char version_number = 0;
	clr R14
	.dbline 4603
;  char *p = "Frame Rate";
	ldi R24,<L2943
	ldi R25,>L2943
	movw R12,R24
	.dbline 4608
;  
;  int string_length_entries;
;  char *p_entries[P214_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4610
;  
;  p_entries[0] = "29.97";
	ldi R24,<L2944
	ldi R25,>L2944
	std y+3,R25
	std y+2,R24
	.dbline 4612
;  
;  p_entries[1] = "30";
	ldi R24,<L2946
	ldi R25,>L2946
	std y+5,R25
	std y+4,R24
	.dbline 4614
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4615
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4616
;  *(Current_Message + 2) = 0x14;
	ldi R24,20
	sts _Current_Message+2,R24
	.dbline 4617
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4618
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4619
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4620
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4621
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4622
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 4623
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4624
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2957
L2956:
	.dbline 4625
;  while (i < string_length_parameter){
	.dbline 4626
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
	.dbline 4627
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4628
; 	   }
L2957:
	.dbline 4625
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R22
	cpc R1,R23
	brlt L2956
X752:
	.dbline 4629
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4630
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4631
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4632
;  *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4633
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4634
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4635
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2968
L2967:
	.dbline 4636
;  while (j < P214_ENTRIES){
	.dbline 4637
;  	  WDR();
	wdr
	.dbline 4638
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 4639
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
	.dbline 4640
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
	.dbline 4641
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
	.dbline 4642
;  	  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2971
L2970:
	.dbline 4643
; 	  while (i < string_length_entries){
	.dbline 4644
;  	   		WDR();
	wdr
	.dbline 4645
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
	.dbline 4646
; 	   		i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4647
; 	   		}
L2971:
	.dbline 4643
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R14
	cpc R1,R15
	brlt L2970
X753:
	.dbline 4648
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
	.dbline 4649
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4650
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4651
;  	  }
L2968:
	.dbline 4636
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X755
	xjmp L2967
X755:
X754:
	.dbline 4653
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4654
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4656
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4657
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
L2942:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[4:2]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 6 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_215 _MESSAGE_CREATOR_PARAMETER_215 fV
;      p_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+8
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+6
	.even
_MESSAGE_CREATOR_PARAMETER_215::
	xcall push_xgsetF0FC
	sbiw R28,9
	.dbline -1
	.dbline 4669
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
	.dbline 4671
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 4671
	.dbline 4671
	.dbline 4672
;  char version_number = 2;
	ldi R24,2
	std y+8,R24
	.dbline 4673
;  char *p = "Revision id";
	ldi R24,<L2980
	ldi R25,>L2980
	movw R14,R24
	.dbline 4678
;  
;  char *p_entries[P215_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4680
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 4681
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 4682
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4684
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4685
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4686
;  *(Current_Message + 2) = 0x15;
	ldi R24,21
	sts _Current_Message+2,R24
	.dbline 4687
;  *(Current_Message + 4) = version_number;
	ldd R0,y+8
	sts _Current_Message+4,R0
	.dbline 4688
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4689
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4690
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4691
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4692
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4693
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4694
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2991
L2990:
	.dbline 4695
;  while (i < string_length_parameter){
	.dbline 4696
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+6
	ldd R31,y+7
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+6
	ldd R31,y+7
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4697
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4698
; 	   }
L2991:
	.dbline 4695
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R20
	cpc R1,R21
	brlt L2990
X756:
	.dbline 4699
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4700
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4701
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4702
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
	.dbline 4703
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4704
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
	.dbline 4705
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4706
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
	.dbline 4707
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4709
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4711
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4712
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
L2979:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 2 A[4:2]pc
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 8 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 6 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_216 _MESSAGE_CREATOR_PARAMETER_216 fV
;      p_entries -> y+2
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+8
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+6
	.even
_MESSAGE_CREATOR_PARAMETER_216::
	xcall push_xgsetF0FC
	sbiw R28,9
	.dbline -1
	.dbline 4724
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
	.dbline 4726
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 4726
	.dbline 4726
	.dbline 4727
;  char version_number = 2;
	ldi R24,2
	std y+8,R24
	.dbline 4728
;  char *p = "Originator id";
	ldi R24,<L3016
	ldi R25,>L3016
	movw R14,R24
	.dbline 4733
;  
;  char *p_entries[P216_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4735
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 4736
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 4737
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4739
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4740
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4741
;  *(Current_Message + 2) = 0x16;
	ldi R24,22
	sts _Current_Message+2,R24
	.dbline 4742
;  *(Current_Message + 4) = version_number;
	ldd R0,y+8
	sts _Current_Message+4,R0
	.dbline 4743
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4744
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4745
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4746
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4747
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4748
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4749
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3027
L3026:
	.dbline 4750
;  while (i < string_length_parameter){
	.dbline 4751
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+6
	ldd R31,y+7
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+6
	ldd R31,y+7
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4752
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4753
; 	   }
L3027:
	.dbline 4750
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R20
	cpc R1,R21
	brlt L3026
X757:
	.dbline 4754
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4755
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4756
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4757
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
	.dbline 4758
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4759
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
	.dbline 4760
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4761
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
	.dbline 4762
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4764
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4766
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4767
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
L3015:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgsetF0FC
	.dbsym l p_entries 2 A[4:2]pc
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 8 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 6 I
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
	.dbline 4776
; }
; /***********************************************************************************
; // Product ID 
; const char Parameter51_Message[] = {0x00, 0x05, 0x1, 18, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL, NULL_CONSTRAINT, 0};
; */
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_51(void)
; {
	.dbline 4777
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4778
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4779
;  char *p = "Raw Data";
	ldi R24,<L3052
	ldi R25,>L3052
	movw R10,R24
	.dbline 4781
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4783
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4784
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4785
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4786
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4787
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4788
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4789
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4790
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4791
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4792
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3063
L3062:
	.dbline 4793
;  while (i < string_length){
	.dbline 4794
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
	.dbline 4795
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4796
; 	   }
L3063:
	.dbline 4793
	cp R22,R20
	cpc R23,R21
	brlt L3062
X758:
	.dbline 4797
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4798
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4799
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4800
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4802
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4803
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
L3051:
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
	.dbline 4812
; }
; /***************************************************************************************
; // Product ID 
; const char Parameter52_Message[] = {0x00, 0x05, 0x2, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
; */
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52(void)
; {
	.dbline 4813
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4814
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4815
;  char *p = "Dolby AC-3";
	ldi R24,<L3075
	ldi R25,>L3075
	movw R10,R24
	.dbline 4817
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4819
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4820
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4821
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4822
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4823
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4824
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4825
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4826
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4827
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 4828
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3086
L3085:
	.dbline 4829
;  while (i < string_length){
	.dbline 4830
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
	.dbline 4831
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4832
; 	   }
L3086:
	.dbline 4829
	cp R22,R20
	cpc R23,R21
	brlt L3085
X759:
	.dbline 4833
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4834
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4835
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4836
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4838
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4839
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
L3074:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_52_RESPONSE _MESSAGE_CREATOR_PARAMETER_52_RESPONSE fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_52_RESPONSE::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 4845
; }
; /******************************************************************************
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
; {
	.dbline 4846
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4847
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4848
;  char *p = "Dolby AC-3";
	ldi R24,<L3075
	ldi R25,>L3075
	movw R10,R24
	.dbline 4850
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4852
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4853
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4854
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4855
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4856
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4857
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4858
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4859
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4860
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 4861
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3108
L3107:
	.dbline 4862
;  while (i < string_length){
	.dbline 4863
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
	.dbline 4864
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4865
; 	   }
L3108:
	.dbline 4862
	cp R22,R20
	cpc R23,R21
	brlt L3107
X760:
	.dbline 4866
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4867
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4868
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4869
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4871
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4872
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
L3097:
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
	.dbline 4881
; }
; /******************************************************************************
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
; */
; #define P53_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_53(void)
; {
	.dbline 4882
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4883
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4884
;  char *p = "Dolby E";
	ldi R24,<L3120
	ldi R25,>L3120
	movw R10,R24
	.dbline 4886
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4888
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4889
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4890
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 4891
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4892
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4893
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4894
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4895
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4896
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4897
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3131
L3130:
	.dbline 4898
;  while (i < string_length){
	.dbline 4899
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
	.dbline 4900
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4901
; 	   }
L3131:
	.dbline 4898
	cp R22,R20
	cpc R23,R21
	brlt L3130
X761:
	.dbline 4902
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4903
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4904
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4905
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4907
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4908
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
L3119:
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
	.dbline 4917
; }
; /**************************************************************************
; // Product ID 
; const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P54_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_54(void)
; {
	.dbline 4918
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4919
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4920
;  char *p = "PGM 1";
	ldi R24,<L3143
	ldi R25,>L3143
	movw R10,R24
	.dbline 4922
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4924
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4925
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4926
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4927
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4928
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4929
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4930
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4931
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4932
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4933
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3154
L3153:
	.dbline 4934
;  while (i < string_length){
	.dbline 4935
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
	.dbline 4936
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4937
; 	   }
L3154:
	.dbline 4934
	cp R22,R20
	cpc R23,R21
	brlt L3153
X762:
	.dbline 4938
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4939
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4940
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4941
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4943
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4944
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
L3142:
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
	.dbline 4953
; }
; /******************************************************************************
; // Product ID 
; const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P55_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_55(void)
; {
	.dbline 4954
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4955
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4956
;  char *p = "PGM 2";
	ldi R24,<L3166
	ldi R25,>L3166
	movw R10,R24
	.dbline 4958
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4960
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4961
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4962
;  *(Current_Message + 2) = 0x05;
	sts _Current_Message+2,R24
	.dbline 4963
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4964
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4965
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4966
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4967
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4968
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4969
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3177
L3176:
	.dbline 4970
;  while (i < string_length){
	.dbline 4971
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
	.dbline 4972
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4973
; 	   }
L3177:
	.dbline 4970
	cp R22,R20
	cpc R23,R21
	brlt L3176
X763:
	.dbline 4974
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4975
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4976
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4977
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4979
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4980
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
L3165:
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
	.dbline 4989
; }
; /*****************************************************************************
; // Product ID 
; const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P56_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_56(void)
; {
	.dbline 4990
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4991
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4992
;  char *p = "Dolby E";
	ldi R24,<L3120
	ldi R25,>L3120
	movw R10,R24
	.dbline 4994
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4996
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4997
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4998
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4999
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5000
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5001
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5002
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5003
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5004
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 5005
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3199
L3198:
	.dbline 5006
;  while (i < string_length){
	.dbline 5007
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
	.dbline 5008
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5009
; 	   }
L3199:
	.dbline 5006
	cp R22,R20
	cpc R23,R21
	brlt L3198
X764:
	.dbline 5010
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5011
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5012
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5013
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5015
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5016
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
L3188:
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
	.dbline 5025
; }
; /******************************************************************************
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; */
; #define P57_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_57(void)
; {
	.dbline 5026
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5027
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5028
;  char *p = "Dolby E";
	ldi R24,<L3120
	ldi R25,>L3120
	movw R10,R24
	.dbline 5030
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5032
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5033
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5034
;  *(Current_Message + 2) = 0x07;
	ldi R24,7
	sts _Current_Message+2,R24
	.dbline 5035
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5036
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 5037
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5038
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5039
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5040
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 5041
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3221
L3220:
	.dbline 5042
;  while (i < string_length){
	.dbline 5043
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
	.dbline 5044
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5045
; 	   }
L3221:
	.dbline 5042
	cp R22,R20
	cpc R23,R21
	brlt L3220
X765:
	.dbline 5046
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5047
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5048
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5049
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5051
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5052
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
L3210:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61_71 _MESSAGE_CREATOR_PARAMETER_61_71 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+34
;           OID2 -> y+48
;           OID1 -> y+46
	.even
_MESSAGE_CREATOR_PARAMETER_61_71::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,36
	.dbline -1
	.dbline 5057
; }
; /*********************************************************************************/
; #define P61_ENTRIES 16
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5059
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	.dbline 5059
	clr R10
	clr R11
	.dbline 5059
	clr R20
	clr R21
	.dbline 5060
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5061
;  char *p = " ";
	ldi R24,<L3233
	ldi R25,>L3233
	movw R12,R24
	.dbline 5066
;   
;  int string_length_entries;
;  char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5068
;  
;  p_entries[0] = "datarate";
	ldi R24,<L3234
	ldi R25,>L3234
	std y+3,R25
	std y+2,R24
	.dbline 5069
;  p_entries[1] = "acmod";
	ldi R24,<L3236
	ldi R25,>L3236
	std y+5,R25
	std y+4,R24
	.dbline 5070
;  p_entries[2] = "clev";
	ldi R24,<L3238
	ldi R25,>L3238
	std y+7,R25
	std y+6,R24
	.dbline 5071
;  p_entries[3] = "slev";
	ldi R24,<L3240
	ldi R25,>L3240
	std y+9,R25
	std y+8,R24
	.dbline 5072
;  p_entries[4] = "dsurmod";
	ldi R24,<L3242
	ldi R25,>L3242
	std y+11,R25
	std y+10,R24
	.dbline 5073
;  p_entries[5] = "lfeon";
	ldi R24,<L3244
	ldi R25,>L3244
	std y+13,R25
	std y+12,R24
	.dbline 5074
;  p_entries[6] = "dialnorm";
	ldi R24,<L3246
	ldi R25,>L3246
	std y+15,R25
	std y+14,R24
	.dbline 5075
;  p_entries[7] = "mixlevel";
	ldi R24,<L3248
	ldi R25,>L3248
	std y+17,R25
	std y+16,R24
	.dbline 5076
;  p_entries[8] = "roomtype";
	ldi R24,<L3250
	ldi R25,>L3250
	std y+19,R25
	std y+18,R24
	.dbline 5077
;  p_entries[9] = "copyright";
	ldi R24,<L3252
	ldi R25,>L3252
	std y+21,R25
	std y+20,R24
	.dbline 5078
;  p_entries[10] = "Ext. Bitstream";
	ldi R24,<L3254
	ldi R25,>L3254
	std y+23,R25
	std y+22,R24
	.dbline 5079
;  p_entries[11] = "Pref. Downmix";
	ldi R24,<L3256
	ldi R25,>L3256
	std y+25,R25
	std y+24,R24
	.dbline 5080
;  p_entries[12] = "LoRo C MixLevel";
	ldi R24,<L3258
	ldi R25,>L3258
	std y+27,R25
	std y+26,R24
	.dbline 5081
;  p_entries[13] = "LoRo S MixLevel";
	ldi R24,<L3260
	ldi R25,>L3260
	std y+29,R25
	std y+28,R24
	.dbline 5082
;  p_entries[14] = "LtRt C MixLevel";
	ldi R24,<L3262
	ldi R25,>L3262
	std y+31,R25
	std y+30,R24
	.dbline 5083
;  p_entries[15] = "LtRt S MixLevel";
	ldi R24,<L3264
	ldi R25,>L3264
	std y+33,R25
	std y+32,R24
	.dbline 5085
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5086
;  *(Current_Message + 1) = OID1;
	ldd R0,y+46
	sts _Current_Message+1,R0
	.dbline 5087
;  *(Current_Message + 2) = OID2;
	ldd R0,y+48
	sts _Current_Message+2,R0
	.dbline 5088
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5089
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5090
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,32
	sts _Current_Message+6,R24
	.dbline 5091
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5092
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5093
;  *(Current_Message + 9) = WIDGET_ARRAY_HEADER_VERTICAL;
	ldi R24,15
	sts _Current_Message+9,R24
	.dbline 5094
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5095
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3275
L3274:
	.dbline 5096
;  while (i < string_length_parameter){
	.dbline 5097
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+34
	ldd R31,y+35
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+34
	ldd R31,y+35
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5098
; 	   i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 5099
; 	   }
L3275:
	.dbline 5096
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R22
	cpc R1,R23
	brlt L3274
X766:
	.dbline 5100
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5101
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5102
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5103
;  *(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 5104
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5105
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5106
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3286
L3285:
	.dbline 5107
;  while (j < P61_ENTRIES){
	.dbline 5108
;  	  WDR();
	wdr
	.dbline 5109
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 5110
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
	.dbline 5111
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
	.dbline 5112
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
	.dbline 5113
;  	  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3289
L3288:
	.dbline 5114
; 	  while (i < string_length_entries){
	.dbline 5115
;  	   		WDR();
	wdr
	.dbline 5116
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
	ldd R30,y+34
	ldd R31,y+35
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
	ldd R26,y+34
	ldd R27,y+35
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5117
; 	   		i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 5118
; 	   		}
L3289:
	.dbline 5114
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R14
	cpc R1,R15
	brlt L3288
X767:
	.dbline 5119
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
	.dbline 5120
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5121
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5122
;  	  }
L3286:
	.dbline 5107
	movw R24,R10
	cpi R24,16
	ldi R30,0
	cpc R25,R30
	brge X769
	xjmp L3285
X769:
X768:
	.dbline 5124
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5125
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5127
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5128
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
L3232:
	.dbline 0 ; func end
	adiw R28,36
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[32:16]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 34 I
	.dbsym l OID2 48 c
	.dbsym l OID1 46 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE _MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5132
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5134
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5134
	clr R20
	clr R21
	.dbline 5134
	.dbline 5135
;  char version_number = 2;
	.dbline 5136
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 5139
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5141
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5142
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5143
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5144
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5145
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5146
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5147
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5148
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5149
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5150
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5151
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5152
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5153
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5154
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5155
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5156
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5158
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5159
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5160
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5161
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5162
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5163
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5164
;  i = 0;
	clr R12
	clr R13
	xjmp L3318
L3317:
	.dbline 5165
;  while (j < P61_ENTRIES){
	.dbline 5167
;  	  
; 	  WDR();
	wdr
	.dbline 5168
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5169
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5170
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5171
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5172
; 	  }
L3318:
	.dbline 5165
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X771
	xjmp L3317
X771:
X770:
	.dbline 5174
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5175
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
L3297:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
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
;              i -> y+34
;           OID2 -> y+48
;           OID1 -> y+46
	.even
_MESSAGE_CREATOR_PARAMETER_62_72::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,36
	.dbline -1
	.dbline 5181
; }
; 
; /*******************************************************************************/
; #define P62_ENTRIES P61_ENTRIES*1
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5183
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	.dbline 5183
	clr R10
	clr R11
	.dbline 5183
	clr R20
	clr R21
	.dbline 5184
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5185
;  char *p = "PGM 1";
	ldi R24,<L3143
	ldi R25,>L3143
	movw R12,R24
	.dbline 5190
;  
;  int string_length_entries;
;  char *p_entries[P62_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5192
;  
;  p_entries[0] = "384 kbps";
	ldi R24,<L3322
	ldi R25,>L3322
	std y+3,R25
	std y+2,R24
	.dbline 5193
;  p_entries[1] = "3/2";
	ldi R24,<L3324
	ldi R25,>L3324
	std y+5,R25
	std y+4,R24
	.dbline 5194
;  p_entries[2] = "-3 dB";
	ldi R24,<L3326
	ldi R25,>L3326
	std y+7,R25
	std y+6,R24
	.dbline 5195
;  p_entries[3] = "-3 dB";
	std y+9,R25
	std y+8,R24
	.dbline 5196
;  p_entries[4] = "Dolby Surround";
	ldi R24,<L3329
	ldi R25,>L3329
	std y+11,R25
	std y+10,R24
	.dbline 5197
;  p_entries[5] = "YES";
	ldi R24,<L3331
	ldi R25,>L3331
	std y+13,R25
	std y+12,R24
	.dbline 5198
;  p_entries[6] = "-27 dB";
	ldi R24,<L3333
	ldi R25,>L3333
	std y+15,R25
	std y+14,R24
	.dbline 5199
;  p_entries[7] = "81 dB";
	ldi R24,<L3335
	ldi R25,>L3335
	std y+17,R25
	std y+16,R24
	.dbline 5200
;  p_entries[8] = "Small";
	ldi R24,<L3337
	ldi R25,>L3337
	std y+19,R25
	std y+18,R24
	.dbline 5201
;  p_entries[9] = "YES";
	ldi R24,<L3331
	ldi R25,>L3331
	std y+21,R25
	std y+20,R24
	.dbline 5202
;  p_entries[10] = "YES";
	std y+23,R25
	std y+22,R24
	.dbline 5203
;  p_entries[11] = "LoRo";
	ldi R24,<L3341
	ldi R25,>L3341
	std y+25,R25
	std y+24,R24
	.dbline 5204
;  p_entries[12] = "N/A";
	ldi R24,<L3343
	ldi R25,>L3343
	std y+27,R25
	std y+26,R24
	.dbline 5205
;  p_entries[13] = "N/A";
	std y+29,R25
	std y+28,R24
	.dbline 5206
;  p_entries[14] = "-3 dB";
	ldi R24,<L3326
	ldi R25,>L3326
	std y+31,R25
	std y+30,R24
	.dbline 5207
;  p_entries[15] = "-3 dB";
	std y+33,R25
	std y+32,R24
	.dbline 5210
;  //p_entries[16] = "NO";
;  
;  *(p + 4) = 0x30+(OID2-1);
	ldd R24,y+48
	subi R24,1
	subi R24,208    ; addi 48
	movw R30,R12
	std z+4,R24
	.dbline 5212
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5213
;  *(Current_Message + 1) = OID1;
	ldd R0,y+46
	sts _Current_Message+1,R0
	.dbline 5214
;  *(Current_Message + 2) = OID2;
	ldd R0,y+48
	sts _Current_Message+2,R0
	.dbline 5215
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5216
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5217
;  *(Current_Message + 6) = P62_ENTRIES*2;
	ldi R24,32
	sts _Current_Message+6,R24
	.dbline 5218
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5219
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5220
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 5221
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5223
; 
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3357
L3356:
	.dbline 5224
;  while (i < string_length_parameter){
	.dbline 5225
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+34
	ldd R31,y+35
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+34
	ldd R31,y+35
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5226
; 	   i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 5227
; 	   }
L3357:
	.dbline 5224
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R22
	cpc R1,R23
	brlt L3356
X772:
	.dbline 5228
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5229
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5230
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5231
;  *(Current_Message + 11 + string_length_parameter + 3) = P62_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 5232
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5233
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5234
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3368
L3367:
	.dbline 5235
;  while (j < P62_ENTRIES){
	.dbline 5236
;  	  WDR();
	wdr
	.dbline 5237
; 	  string_length_entries = strlen(p_entries[j]);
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
	.dbline 5238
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
	.dbline 5239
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
	.dbline 5240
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
	.dbline 5241
;  	  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3371
L3370:
	.dbline 5242
; 	  while (i < string_length_entries){
	.dbline 5243
;  	   		WDR();
	wdr
	.dbline 5244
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
	ldd R30,y+34
	ldd R31,y+35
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
	ldd R26,y+34
	ldd R27,y+35
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5245
; 	   		i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 5246
; 	   		}
L3371:
	.dbline 5242
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R14
	cpc R1,R15
	brlt L3370
X773:
	.dbline 5247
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
	.dbline 5248
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5249
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5250
;  	  }
L3368:
	.dbline 5235
	movw R24,R10
	cpi R24,16
	ldi R30,0
	cpc R25,R30
	brge X775
	xjmp L3367
X775:
X774:
	.dbline 5252
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5253
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5255
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5256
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
L3321:
	.dbline 0 ; func end
	adiw R28,36
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[32:16]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 34 I
	.dbsym l OID2 48 c
	.dbsym l OID1 46 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE _MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5322
; }
; /********************************************************************************
; #define P62_ENTRIES P61_ENTRIES*1
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 1";
;  
;  int string_length_entries;
;  char *p_entries[P62_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "384 kbps";
;  p_entries[1] = "3/2";
;  p_entries[2] = "-3 dB";
;  p_entries[3] = "-3 dB";
;  p_entries[4] = "Dolby Surround";
;  p_entries[5] = "YES";
;  p_entries[6] = "-27 dB";
;  p_entries[7] = "81 dB";
;  p_entries[8] = "Small";
;  p_entries[9] = "YES";
;  p_entries[10] = "YES";
;  p_entries[11] = "LoRo";
;  p_entries[12] = "N/A";
;  p_entries[13] = "N/A";
;  p_entries[14] = "-3 dB";
;  p_entries[15] = "-3 dB";
;  //p_entries[16] = "NO";
;  
;  *(p + 4) = 0x30+(OID2-1);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P62_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
; 
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = EXTERNAL_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 2;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = 0x08;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 4) = 0x00;  //ENTRIES LENGTH
;  
;  *(Current_Message + 3) = *(Current_Message + 10) + 11;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; 
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5324
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5324
	clr R20
	clr R21
	.dbline 5324
	.dbline 5325
;  char version_number = 2;
	.dbline 5326
;  char *p = "PGM 1";
	ldi R24,<L3143
	ldi R25,>L3143
	.dbline 5330
;  
;  int value[P62_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5332
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5333
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5334
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5335
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5336
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5337
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5338
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5339
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5340
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5341
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5342
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5343
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5344
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5345
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5346
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5347
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5350
;  
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5351
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5352
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5353
;  *(Current_Message + 3) = P62_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5354
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5355
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5356
;  i = 0;
	clr R12
	clr R13
	xjmp L3399
L3398:
	.dbline 5357
;  while (j < P62_ENTRIES){
	.dbline 5359
;  	  
; 	  WDR();
	wdr
	.dbline 5360
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5361
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5362
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5363
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5364
; 	  }
L3399:
	.dbline 5357
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X777
	xjmp L3398
X777:
X776:
	.dbline 5366
; 	   
;  Current_Message_Parameter.length = (P62_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5367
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
L3379:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE _MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5448
; }
; #define P63_ENTRIES P61_ENTRIES*1
; 
; /*******************************************************************************
; void MESSAGE_CREATOR_PARAMETER_63_73(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 2";
;  
;  int string_length_entries;
;  char *p_entries[P63_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "2";
;   
;  p_entries[1] = "384 kbps";
;  
;  p_entries[2] = "3/2";
;  
;  p_entries[3] = "-3 dB";
;  
;  p_entries[4] = "-3 dB";
;  
;  p_entries[5] = "Dolby Surround";
;  
;  p_entries[6] = "YES";
;  
;  p_entries[7] = "-27 dB";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P63_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
; 
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P63_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P63_ENTRIES){
;  	  WDR();
; 	  string_length_entries = strlen(p_entries[j]);
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5450
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5450
	clr R20
	clr R21
	.dbline 5450
	.dbline 5451
;  char version_number = 2;
	.dbline 5452
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 5456
;  
;  int value[P63_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5458
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5459
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5460
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5461
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5462
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5463
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5464
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5465
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5466
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5467
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5468
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5469
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5470
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5471
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5472
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5473
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5475
;   
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5476
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5477
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5478
;  *(Current_Message + 3) = P63_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5479
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5480
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5481
;  i = 0;
	clr R12
	clr R13
	xjmp L3422
L3421:
	.dbline 5482
;  while (j < P63_ENTRIES){
	.dbline 5484
;  	  
; 	  WDR();
	wdr
	.dbline 5485
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5486
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5487
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5488
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5489
; 	  }
L3422:
	.dbline 5482
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X779
	xjmp L3421
X779:
X778:
	.dbline 5491
; 	   
;  Current_Message_Parameter.length = (P63_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5492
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
L3402:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE _MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5572
; }
; #define P64_ENTRIES P61_ENTRIES*1
; /*******************************************************************************
; void MESSAGE_CREATOR_PARAMETER_64_74(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 3";
;  
;  int string_length_entries;
;  char *p_entries[P64_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "2";
;  
;  p_entries[1] = "384 kbps";
;  
;  p_entries[2] = "3/2";
;  
;  p_entries[3] = "-3 dB";
;   
;  p_entries[4] = "-3 dB";
;   
;  p_entries[5] = "Dolby Surround";
;   
;  p_entries[6] = "YES";
;  
;  p_entries[7] = "-27 dB";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P64_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
; 
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P64_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P64_ENTRIES){
;  	  WDR();
; 	  string_length_entries = strlen(p_entries[j]);
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5574
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5574
	clr R20
	clr R21
	.dbline 5574
	.dbline 5575
;  char version_number = 2;
	.dbline 5576
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 5580
;  
;  int value[P64_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5582
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5583
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5584
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5585
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5586
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5587
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5588
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5589
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5590
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5591
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5592
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5593
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5594
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5595
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5596
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5597
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5599
;   
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5600
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5601
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5602
;  *(Current_Message + 3) = P64_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5603
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5604
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5605
;  i = 0;
	clr R12
	clr R13
	xjmp L3445
L3444:
	.dbline 5606
;  while (j < P64_ENTRIES){
	.dbline 5608
;  	  
; 	  WDR();
	wdr
	.dbline 5609
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5610
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5611
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5612
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5613
; 	  }
L3445:
	.dbline 5606
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X781
	xjmp L3444
X781:
X780:
	.dbline 5615
; 	   
;  Current_Message_Parameter.length = (P64_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5616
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
L3425:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE _MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5697
; }
; #define P65_ENTRIES P61_ENTRIES*1
; 
; /******************************************************************************							
; void MESSAGE_CREATOR_PARAMETER_65_75(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 4";
;  
;  int string_length_entries;
;  char *p_entries[P65_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "2";
;  
;  p_entries[1] = "384 kbps";
;  
;  p_entries[2] = "3/2";
;  
;  p_entries[3] = "-3 dB";
;  
;  p_entries[4] = "-3 dB";
;  
;  p_entries[5] = "Dolby Surround";
;  
;  p_entries[6] = "YES";
;  
;  p_entries[7] = "-27 dB";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P65_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
; 
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P65_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P65_ENTRIES){
;  	  WDR();
; 	  string_length_entries = strlen(p_entries[j]);
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5699
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5699
	clr R20
	clr R21
	.dbline 5699
	.dbline 5700
;  char version_number = 2;
	.dbline 5701
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 5705
;  
;  int value[P65_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5707
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5708
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5709
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5710
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5711
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5712
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5713
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5714
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5715
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5716
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5717
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5718
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5719
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5720
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5721
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5722
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5724
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5725
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5726
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5727
;  *(Current_Message + 3) = P65_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5728
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5729
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5730
;  i = 0;
	clr R12
	clr R13
	xjmp L3468
L3467:
	.dbline 5731
;  while (j < P65_ENTRIES){
	.dbline 5733
;  	  
; 	  WDR();
	wdr
	.dbline 5734
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5735
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5736
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5737
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5738
; 	  }
L3468:
	.dbline 5731
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X783
	xjmp L3467
X783:
X782:
	.dbline 5740
; 	   
;  Current_Message_Parameter.length = (P65_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5741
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
L3448:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE _MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5822
; }
; #define P66_ENTRIES P61_ENTRIES*1
; 
; /********************************************************************************							
; void MESSAGE_CREATOR_PARAMETER_66_76(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 5";
;  
;  int string_length_entries;
;  char *p_entries[P66_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "2";
;  
;  p_entries[1] = "384 kbps";
;  
;  p_entries[2] = "3/2";
;  
;  p_entries[3] = "-3 dB";
;  
;  p_entries[4] = "-3 dB";
;   
;  p_entries[5] = "Dolby Surround";
;  
;  p_entries[6] = "YES";
;  
;  p_entries[7] = "-27 dB";
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P66_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
; 
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P66_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P66_ENTRIES){
;  	  WDR();
; 	  string_length_entries = strlen(p_entries[j]);
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5824
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5824
	clr R20
	clr R21
	.dbline 5824
	.dbline 5825
;  char version_number = 2;
	.dbline 5826
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 5830
;  
;  int value[P66_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5832
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5833
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5834
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5835
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5836
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5837
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5838
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5839
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5840
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5841
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5842
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5843
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5844
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5845
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5846
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5847
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5849
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5850
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5851
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5852
;  *(Current_Message + 3) = P66_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5853
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5854
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5855
;  i = 0;
	clr R12
	clr R13
	xjmp L3491
L3490:
	.dbline 5856
;  while (j < P66_ENTRIES){
	.dbline 5858
;  	  
; 	  WDR();
	wdr
	.dbline 5859
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5860
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5861
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5862
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5863
; 	  }
L3491:
	.dbline 5856
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X785
	xjmp L3490
X785:
X784:
	.dbline 5865
; 	   
;  Current_Message_Parameter.length = (P66_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5866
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
L3471:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE _MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5948
; }
; #define P67_ENTRIES P61_ENTRIES*1
; 
; /*******************************************************************************						
; void MESSAGE_CREATOR_PARAMETER_67_77(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "PGM 6";
;  
;  int string_length_entries;
;  int value;
;  char *p_entries[P67_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "2";
;  
;  p_entries[1] = "384 kbps";
;   
;  p_entries[2] = "3/2";
;  
;  p_entries[3] = "-3 dB";
;  
;  p_entries[4] = "-3 dB";
;   
;  p_entries[5] = "Dolby Surround";
;   
;  p_entries[6] = "YES";
;   
;  p_entries[7] = "-27 dB";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P67_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
; 
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P67_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P67_ENTRIES){
;  	  WDR();
; 	  string_length_entries = strlen(p_entries[j]);
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5950
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5950
	clr R20
	clr R21
	.dbline 5950
	.dbline 5951
;  char version_number = 2;
	.dbline 5952
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 5956
;  
;  int value[P67_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5958
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5959
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5960
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5961
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5962
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5963
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5964
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5965
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5966
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5967
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5968
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5969
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5970
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5971
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5972
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5973
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5975
;   
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5976
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 5977
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5978
;  *(Current_Message + 3) = P67_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 5979
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5980
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5981
;  i = 0;
	clr R12
	clr R13
	xjmp L3514
L3513:
	.dbline 5982
;  while (j < P67_ENTRIES){
	.dbline 5984
;  	  
; 	  WDR();
	wdr
	.dbline 5985
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 5986
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 5987
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5988
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5989
; 	  }
L3514:
	.dbline 5982
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X787
	xjmp L3513
X787:
X786:
	.dbline 5991
; 	   
;  Current_Message_Parameter.length = (P67_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5992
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
L3494:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE _MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;          value -> y+2
;         offset -> R10,R11
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 5997
; }
; #define P68_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5999
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5999
	clr R20
	clr R21
	.dbline 5999
	.dbline 6000
;  char version_number = 2;
	.dbline 6001
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 6005
;  
;  int value[P68_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 6007
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 6008
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 6009
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 6010
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 6011
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 6012
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 6013
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 6014
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 6015
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 6016
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 6017
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 6018
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 6019
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 6020
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 6021
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 6022
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 6024
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 6025
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 6026
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6027
;  *(Current_Message + 3) = P68_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 6028
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 6029
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6030
;  i = 0;
	clr R12
	clr R13
	xjmp L3537
L3536:
	.dbline 6031
;  while (j < P68_ENTRIES){
	.dbline 6033
;  	  
; 	  WDR();
	wdr
	.dbline 6034
; 	  *(Current_Message + offset + running_total + 0) = (j & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R20
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 6035
;  	  *(Current_Message + offset + running_total + 1) = (j & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R20
	andi R25,0
	std z+1,R24
	.dbline 6036
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6037
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6038
; 	  }
L3537:
	.dbline 6031
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlt L3536
X788:
	.dbline 6040
; 	   
;  Current_Message_Parameter.length = (P68_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6041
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
L3517:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym l value 2 A[32:16]I
	.dbsym r offset 10 I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE _MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,34
	.dbline -1
	.dbline 6046
; }
; #define P69_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6048
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6048
	clr R20
	clr R21
	.dbline 6048
	.dbline 6049
;  char version_number = 2;
	.dbline 6050
;  char *p = "Channel";
	ldi R24,<L3298
	ldi R25,>L3298
	.dbline 6054
;  
;  int value[P69_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 6056
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 6057
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 6058
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 6059
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 6060
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 6061
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 6062
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 6063
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 6064
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 6065
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 6066
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 6067
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 6068
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 6069
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 6070
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 6071
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 6073
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 6074
;  *(Current_Message + 1) = OID1;
	ldd R0,y+44
	sts _Current_Message+1,R0
	.dbline 6075
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6076
;  *(Current_Message + 3) = P69_ENTRIES;
	ldi R24,16
	sts _Current_Message+3,R24
	.dbline 6077
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 6078
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6079
;  i = 0;
	clr R12
	clr R13
	xjmp L3560
L3559:
	.dbline 6080
;  while (j < P69_ENTRIES){
	.dbline 6082
;  	  
; 	  WDR();
	wdr
	.dbline 6083
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R24,0
	mov R24,R25
	clr R25
	std z+0,R24
	.dbline 6084
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R22
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,2
	movw R26,R20
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 6085
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6086
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6087
; 	  }
L3560:
	.dbline 6080
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brge X790
	xjmp L3559
X790:
X789:
	.dbline 6089
; 	   
;  Current_Message_Parameter.length = (P69_ENTRIES*2) +4;
	ldi R24,36
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6090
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
L3540:
	.dbline 0 ; func end
	adiw R28,34
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[32:16]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 44 c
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
	.dbline 6666
; }
; 
; /******************************************************************************
; 							
; // Surround Downmix
; const char Parameter613_Message[] = {0x00, 0x06, 0x13, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chs, chl, che, chv, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; #define P613_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_613_713(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "ac3_slev";
;  
;  int string_length_entries[P613_ENTRIES];
;  int value[P613_ENTRIES];
;  char *p_entries[P613_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "-3 dB";
;  value[0] = 0;
;  string_length_entries[0] = strlen(p_entries[0]);
;  
;  p_entries[1] = "-6 dB";
;  value[1] = 1;
;  string_length_entries[1] = strlen(p_entries[1]);
;  
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x13)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x13;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x13)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x13;
; 	}
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P613_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P214_ENTRIES){
;  	  
; 	  WDR();
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
;  	  i = 0;
; 	  while (i < string_length_entries[j]){
;  	   		WDR();
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
; 	   		i++;
; 	   		}
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
; 	  running_total = running_total + i + 4;
; 	  j++;
;  	  }
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; 							
; /******************************************************************************
; // Surround Downmix
; const char Parameter614_Message[] = {0x00, 0x06, 0x14, 29, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, cha, chc, NO3, UNDERSCORE, chc, cho, chp, chy, chr, chi, chg, chh, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 							
; #define P614_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_614_714(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "ac3_copyrightb";
;  
;  int string_length_entries[P614_ENTRIES];
;  int value[P614_ENTRIES];
;  char *p_entries[P614_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x14)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x14;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x14)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x14;
; 	}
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
; 								
; /******************************************************************************
; // Product ID 
; const char Parameter615_Message[] = {0x00, 0x06, 0x15, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 5, chL, chI, chN, chE, NULL, NULL_CONSTRAINT, 0};
; 							
; #define P615_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Line";
;  
;  int string_length_entries[P615_ENTRIES];
;  int value[P615_ENTRIES];
;  char *p_entries[P615_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x15)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x15;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x15)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x15;
; 	}
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /******************************************************************************
; // Surround Downmix
; const char Parameter616_Message[] = {0x00, 0x06, 0x16, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 19, chE, chx, cht, che, chn, chd, che, chd, SPACE, chb, chi, cht, chs, cht, chr, che, cha, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 
; 							
; #define P616_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_616_716(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Extended Bitstream";
;  
;  int string_length_entries[P616_ENTRIES];
;  int value[P616_ENTRIES];
;  char *p_entries[P616_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x16)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x16;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x16)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x16;
; 	}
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
; // Surround Downmix
; const char Parameter617_Message[] = {0x00, 0x06, 0x17, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chP, chr, che, chf, che, chr, chr, che, chd, SPACE, chd, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; #define P617_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_617_717(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Preferred Downmix";
;  
;  int string_length_entries[P617_ENTRIES];
;  int value[P617_ENTRIES];
;  char *p_entries[P617_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x17)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x17;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x17)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x17;
; 	}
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
; 							
; 							
; // DIALNORM
; const char Parameter618_Message[] = {0x00, 0x06, 0x18, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cht, F_SLASH, chR, cht, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; #define P618_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_618_718(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Lt/Rt Center Downmix Level";
;  
;  int string_length_entries[P618_ENTRIES];
;  int value[P618_ENTRIES];
;  char *p_entries[P618_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x18)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x18;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x18)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x18;
; 	}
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
; 
; /******************************************************************************					
; 
; // Center Downmix
; const char Parameter619_Message[] = {0x00, 0x06, 0x19, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cht, F_SLASH, chR, cht, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; #define P619_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_619_719(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Lt/Rt Surround Downmix Level";
;  
;  int string_length_entries[P619_ENTRIES];
;  int value[P619_ENTRIES];
;  char *p_entries[P619_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x19)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x19;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x19)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x19;
; 	}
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
; 							
; /******************************************************************************						
; 							
; // DIALNORM
; const char Parameter61A_Message[] = {0x00, 0x06, 0x1A, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cho, F_SLASH, chR, cho, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; #define P61A_ENTRIES 1
; void MESSAGE_CREATOR_PARAMETER_61A_71A(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Lo/Ro Center Downmix Level";
;  
;  int string_length_entries[P61A_ENTRIES];
;  int value[P61A_ENTRIES];
;  char *p_entries[P61A_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 7;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  if ((OID1 == 6) && (OID2 == 0x1A)){
;  	*(Current_Message + 1) = 0x06;
;  	*(Current_Message + 2) = 0x1A;
; 	}
;  else if ((OID1 == 7) && (OID2 == 0x1A)){
;  	*(Current_Message + 1) = 0x07;
;  	*(Current_Message + 2) = 0x1A;
; 	}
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
; 							
; /******************************************************************************						
; 
; // Center Downmix
; const char Parameter61B_Message[] = {0x00, 0x06, 0x1B, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cho, F_SLASH, chR, cho, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; #define P61B_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_61B_71B(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 0;
;  char *p = "Lo/Ro Surround Downmix Level";
;  
;  int string_length_entries[P61B_ENTRIES];
;  int value[P61B_ENTRIES];
;  char *p_entries[P61B_ENTRIES];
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
; 							
; /******************************************************************************					
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME1(void)
; {
	.dbline 6667
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6668
;  char *p = "Card Info";
	ldi R24,<L3564
	ldi R25,>L3564
	movw R10,R24
	.dbline 6670
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6672
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6673
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6674
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6675
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3569
L3568:
	.dbline 6677
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6678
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
	.dbline 6679
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6680
; 	   }
L3569:
	.dbline 6677
	cp R22,R20
	cpc R23,R21
	brlt L3568
X791:
	.dbline 6681
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6683
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6684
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
L3563:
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
	.dbline 6690
;  
; }
; /******************************************************************************						
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 6691
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6692
;  char *p = "Input Signal";
	ldi R24,<L3576
	ldi R25,>L3576
	movw R10,R24
	.dbline 6694
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6696
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6697
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6698
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 6699
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3581
L3580:
	.dbline 6701
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6702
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
	.dbline 6703
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6704
; 	   }
L3581:
	.dbline 6701
	cp R22,R20
	cpc R23,R21
	brlt L3580
X792:
	.dbline 6705
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6707
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6708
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
L3575:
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
	.dbline 6714
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 6715
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6716
;  char *p = "Metadata";
	ldi R24,<L3588
	ldi R25,>L3588
	movw R10,R24
	.dbline 6718
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6720
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6721
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6722
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 6723
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3593
L3592:
	.dbline 6725
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6726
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
	.dbline 6727
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6728
; 	   }
L3593:
	.dbline 6725
	cp R22,R20
	cpc R23,R21
	brlt L3592
X793:
	.dbline 6729
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6731
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6732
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
L3587:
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
	.dbline 6737
; }
; /******************************************************************************
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 6738
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6739
;  char *p = "Status";
	ldi R24,<L3600
	ldi R25,>L3600
	movw R10,R24
	.dbline 6741
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6743
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6744
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6745
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6746
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3605
L3604:
	.dbline 6748
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6749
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
	.dbline 6750
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6751
; 	   }
L3605:
	.dbline 6748
	cp R22,R20
	cpc R23,R21
	brlt L3604
X794:
	.dbline 6752
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6754
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6755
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
L3599:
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
	.dbline 6760
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 6761
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6762
;  char *p = "Control";
	ldi R24,<L3612
	ldi R25,>L3612
	movw R10,R24
	.dbline 6764
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6766
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6767
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 6768
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6769
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3617
L3616:
	.dbline 6771
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6772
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
	.dbline 6773
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6774
; 	   }
L3617:
	.dbline 6771
	cp R22,R20
	cpc R23,R21
	brlt L3616
X795:
	.dbline 6775
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6777
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6778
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
L3611:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_41 _MESSAGE_CREATOR_PARAMETER_41 fV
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
	sbiw R28,2
	.dbline -1
	.dbline 6786
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P41_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_41(void)
; {
	.dbline 6788
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6788
	.dbline 6788
	.dbline 6789
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6790
;  char *p = "Raw Data 1";
	ldi R24,<L3624
	ldi R25,>L3624
	movw R10,R24
	.dbline 6797
;  
;  //int string_length_entries[P41_ENTRIES];
;  //int value[P41_ENTRIES];
;  //char *p_entries[P41_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6799
;  
;  lower = 0;
	.dbline 6800
;  upper = 15;
	.dbline 6801
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6803
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6804
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 6805
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 6806
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6807
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6808
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6809
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6810
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6811
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6812
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6813
;  i = 0;
	clr R22
	clr R23
	xjmp L3635
L3634:
	.dbline 6814
;  while (i < string_length_parameter){
	.dbline 6815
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
	.dbline 6816
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6817
; 	   }
L3635:
	.dbline 6814
	cp R22,R20
	cpc R23,R21
	brlt L3634
X796:
	.dbline 6818
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6819
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6820
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6822
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6824
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6825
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
L3623:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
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
	sbiw R28,2
	.dbline -1
	.dbline 6833
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P42_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_42(void)
; {
	.dbline 6835
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6835
	.dbline 6835
	.dbline 6836
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6837
;  char *p = "Raw Data 2";
	ldi R24,<L3648
	ldi R25,>L3648
	movw R10,R24
	.dbline 6844
;  
;  //int string_length_entries[P42_ENTRIES];
;  //int value[P42_ENTRIES];
;  //char *p_entries[P42_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6846
;  
;  lower = 0;
	.dbline 6847
;  upper = 15;
	.dbline 6848
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6850
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6851
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 6852
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 6853
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6854
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6855
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6856
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6857
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6858
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6859
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6860
;  i = 0;
	clr R22
	clr R23
	xjmp L3659
L3658:
	.dbline 6861
;  while (i < string_length_parameter){
	.dbline 6862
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
	.dbline 6863
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6864
; 	   }
L3659:
	.dbline 6861
	cp R22,R20
	cpc R23,R21
	brlt L3658
X797:
	.dbline 6865
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6866
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6867
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6869
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6871
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6872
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
L3647:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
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
	.dbline 6877
; }
; /******************************************************************************/
; #define P43_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_43(void)
; {
	.dbline 6879
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6879
	.dbline 6879
	.dbline 6880
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6881
;  char *p = "Raw Data 3";
	ldi R24,<L3672
	ldi R25,>L3672
	movw R10,R24
	.dbline 6888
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
	.dbline 6890
;  
;  lower = 0;
	.dbline 6891
;  upper = 15;
	.dbline 6892
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6894
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6895
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 6896
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 6897
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6898
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6899
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6900
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6901
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6902
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6903
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6904
;  i = 0;
	clr R22
	clr R23
	xjmp L3683
L3682:
	.dbline 6905
;  while (i < string_length_parameter){
	.dbline 6906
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
	.dbline 6907
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6908
; 	   }
L3683:
	.dbline 6905
	cp R22,R20
	cpc R23,R21
	brlt L3682
X798:
	.dbline 6909
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6910
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6911
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6913
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6915
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6916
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
L3671:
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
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
_Response46_Message::
	.blkb 128
	.dbsym e Response46_Message _Response46_Message A[128:128]c
_Response45_Message::
	.blkb 128
	.dbsym e Response45_Message _Response45_Message A[128:128]c
_Response44_Message::
	.blkb 128
	.dbsym e Response44_Message _Response44_Message A[128:128]c
_Response43_Message::
	.blkb 128
	.dbsym e Response43_Message _Response43_Message A[128:128]c
_Response42_Message::
	.blkb 128
	.dbsym e Response42_Message _Response42_Message A[128:128]c
_Response41_Message::
	.blkb 128
	.dbsym e Response41_Message _Response41_Message A[128:128]c
_pline_number_LSB::
	.blkb 1
	.dbsym e pline_number_LSB _pline_number_LSB c
_pline_number_MSB::
	.blkb 1
	.dbsym e pline_number_MSB _pline_number_MSB c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3672:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3648:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3624:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3612:
	.blkb 8
	.area idata
	.byte 'C,'o,'n,'t,'r,'o,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3600:
	.blkb 7
	.area idata
	.byte 'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3588:
	.blkb 9
	.area idata
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3576:
	.blkb 13
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3564:
	.blkb 10
	.area idata
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3343:
	.blkb 4
	.area idata
	.byte 'N,47,'A,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3341:
	.blkb 5
	.area idata
	.byte 'L,'o,'R,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3337:
	.blkb 6
	.area idata
	.byte 'S,'m,'a,'l,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3335:
	.blkb 6
	.area idata
	.byte 56,49,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3333:
	.blkb 7
	.area idata
	.byte 45,50,55,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3331:
	.blkb 4
	.area idata
	.byte 'Y,'E,'S,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3329:
	.blkb 15
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'S,'u,'r,'r,'o,'u,'n,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3326:
	.blkb 6
	.area idata
	.byte 45,51,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3324:
	.blkb 4
	.area idata
	.byte 51,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3322:
	.blkb 9
	.area idata
	.byte 51,56,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3298:
	.blkb 8
	.area idata
	.byte 'C,'h,'a,'n,'n,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3264:
	.blkb 16
	.area idata
	.byte 'L,'t,'R,'t,32,'S,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3262:
	.blkb 16
	.area idata
	.byte 'L,'t,'R,'t,32,'C,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3260:
	.blkb 16
	.area idata
	.byte 'L,'o,'R,'o,32,'S,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3258:
	.blkb 16
	.area idata
	.byte 'L,'o,'R,'o,32,'C,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3256:
	.blkb 14
	.area idata
	.byte 'P,'r,'e,'f,46,32,'D,'o,'w,'n,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3254:
	.blkb 15
	.area idata
	.byte 'E,'x,'t,46,32,'B,'i,'t,'s,'t,'r,'e,'a,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3252:
	.blkb 10
	.area idata
	.byte 'c,'o,'p,'y,'r,'i,'g,'h,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3250:
	.blkb 9
	.area idata
	.byte 'r,'o,'o,'m,'t,'y,'p,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3248:
	.blkb 9
	.area idata
	.byte 'm,'i,'x,'l,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3246:
	.blkb 9
	.area idata
	.byte 'd,'i,'a,'l,'n,'o,'r,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3244:
	.blkb 6
	.area idata
	.byte 'l,'f,'e,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3242:
	.blkb 8
	.area idata
	.byte 'd,'s,'u,'r,'m,'o,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3240:
	.blkb 5
	.area idata
	.byte 's,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3238:
	.blkb 5
	.area idata
	.byte 'c,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3236:
	.blkb 6
	.area idata
	.byte 'a,'c,'m,'o,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3234:
	.blkb 9
	.area idata
	.byte 'd,'a,'t,'a,'r,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3233:
	.blkb 2
	.area idata
	.byte 32,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3166:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3143:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3120:
	.blkb 8
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3075:
	.blkb 11
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'A,'C,45,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3052:
	.blkb 9
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L3016:
	.blkb 14
	.area idata
	.byte 'O,'r,'i,'g,'i,'n,'a,'t,'o,'r,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2980:
	.blkb 12
	.area idata
	.byte 'R,'e,'v,'i,'s,'i,'o,'n,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2946:
	.blkb 3
	.area idata
	.byte 51,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2944:
	.blkb 6
	.area idata
	.byte 50,57,46,57,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2943:
	.blkb 11
	.area idata
	.byte 'F,'r,'a,'m,'e,32,'R,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2909:
	.blkb 11
	.area idata
	.byte 55,46,49,32,'S,'c,'r,'e,'e,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2907:
	.blkb 4
	.area idata
	.byte 55,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2905:
	.blkb 4
	.area idata
	.byte 52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2903:
	.blkb 6
	.area idata
	.byte 50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2901:
	.blkb 4
	.area idata
	.byte 50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2899:
	.blkb 2
	.area idata
	.byte 52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2897:
	.blkb 4
	.area idata
	.byte 53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2895:
	.blkb 6
	.area idata
	.byte 50,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2893:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2891:
	.blkb 4
	.area idata
	.byte 51,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2889:
	.blkb 6
	.area idata
	.byte 52,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2887:
	.blkb 4
	.area idata
	.byte 52,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2885:
	.blkb 4
	.area idata
	.byte 53,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2883:
	.blkb 4
	.area idata
	.byte 56,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2881:
	.blkb 6
	.area idata
	.byte 50,43,53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2879:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2877:
	.blkb 8
	.area idata
	.byte 51,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2875:
	.blkb 4
	.area idata
	.byte 52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2873:
	.blkb 6
	.area idata
	.byte 52,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2871:
	.blkb 8
	.area idata
	.byte 52,43,50,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2869:
	.blkb 6
	.area idata
	.byte 52,43,50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2867:
	.blkb 4
	.area idata
	.byte 52,43,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2865:
	.blkb 8
	.area idata
	.byte 53,46,49,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2863:
	.blkb 6
	.area idata
	.byte 53,46,49,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2862:
	.blkb 14
	.area idata
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2850:
	.blkb 23
	.area idata
	.byte 'E,'E,'P,'P,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2827:
	.blkb 15
	.area idata
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2791:
	.blkb 17
	.area idata
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2756:
	.blkb 9
	.area idata
	.byte 'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2754:
	.blkb 13
	.area idata
	.byte 'N,'o,'t,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2753:
	.blkb 5
	.area idata
	.byte 'V,'A,'N,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2716:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2682:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'A,'C,51
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2680:
	.blkb 15
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2678:
	.blkb 11
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'P,'C,'M,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2676:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2641:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2638:
	.blkb 11
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2635:
	.blkb 14
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2632:
	.blkb 15
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2629:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2626:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2623:
	.blkb 7
	.area idata
	.byte 'S,'D,32,54,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2620:
	.blkb 7
	.area idata
	.byte 'S,'D,32,53,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2618:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2617:
	.blkb 4
	.area idata
	.byte 'S,'D,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2594:
	.blkb 5
	.area idata
	.byte 'N,'a,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2582:
	.blkb 50
	.area idata
	.byte 'M,'D,45,'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'o,'r,32
	.byte 'w,47,32,'V,'A,'N,'C,32,'D,'e,'t,'e,'c,'t,'i,'o
	.byte 'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2559:
	.blkb 13
	.area idata
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2544:
	.blkb 5
	.area idata
	.byte 49,46,48,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2521:
	.blkb 8
	.area idata
	.byte 'P,'r,'o,'d,'u,'c,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2509:
	.blkb 7
	.area idata
	.byte 'M,54,50,48,53,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2486:
	.blkb 9
	.area idata
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2474:
	.blkb 18
	.area idata
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2451:
	.blkb 8
	.area idata
	.byte 'W,'e,'b,'s,'i,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
L2439:
	.blkb 18
	.area idata
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard2.c
; }
; /******************************************************************************/
; 
; 							
