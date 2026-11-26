	.module Dashboard3.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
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
	.byte 0,25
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e aes_lock2 _aes_lock2 c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e psdi_format _psdi_format c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e audio2 _audio2 c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbsym e frame_tx _frame_tx c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 338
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
; unsigned int fragment_temp;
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
; void MESSAGE_CREATOR_PARAMETER_80(unsigned char OID1, unsigned char OID2, unsigned char fragment_MSB, unsigned char fragment_LSB);
; void MESSAGE_CREATOR_PARAMETER_81(unsigned char OID1, unsigned char OID2, unsigned char fragment_MSB, unsigned char fragment_LSB);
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
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 25, 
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
	.dbline 339
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X16
	xjmp L5
X16:
X0:
	.dbline 339
	.dbline 340
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L7
X1:
	.dbline 340
	.dbline 341
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 342
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 343
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 345
; 	   //signal_status_change = YES;
; 	   }
	xjmp L8
L7:
	.dbline 346
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L9
X2:
	.dbline 346
	.dbline 347
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 348
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 349
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 351
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 352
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
	.dbline 352
	.dbline 353
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 354
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 355
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 356
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 357
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 358
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 359
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 360
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 361
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 362
; 	   } 
	xjmp L12
L11:
	.dbline 363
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
	.dbline 363
	.dbline 364
; 	   parameter_refresh = LINE_NUMBER;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 365
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 366
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 367
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 368
; 	   } 
	xjmp L20
L19:
	.dbline 369
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L22
X12:
	.dbline 369
	.dbline 370
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 371
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 372
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 373
; 	   }
	xjmp L23
L22:
	.dbline 436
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
	.dbline 436
	.dbline 437
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brlo L26
X15:
	.dbline 438
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L27
L26:
	.dbline 440
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L27:
	.dbline 441
; 	   }
L24:
L23:
L20:
L12:
L10:
L8:
	.dbline 442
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
	.dbline 449
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 491
;    unsigned char temp;
;    
; /*      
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
	.dbline 492
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 493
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
	.dbline 495
; 
;    WDR();
	wdr
	.dbline 497
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 498
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 499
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
	.dbline 501
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,70
	.dbline 502
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 503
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
	.dbline 525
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
	.dbline 526
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 527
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
	.dbline 529
;    
;    WDR();
	wdr
	.dbline 537
;    
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;    
;    WDR();
	wdr
	.dbline 543
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 660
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
	.dbline 661
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 662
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
	.dbline 664
; 
;    temp = sizeof(Response52_Message);
	ldi R20,15
	.dbline 665
;    Response52.length = temp;
	mov R2,R20
	clr R3
	sts _Response52+1,R3
	sts _Response52,R2
	.dbline 666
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
	.dbline 668
; 
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 669
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 670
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
	.dbline 672
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 673
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 674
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
	.dbline 676
; 
;    temp = sizeof(Response55_Message);
	.dbline 677
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 678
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
	.dbline 680
; 
;    temp = sizeof(Response56_Message);
	ldi R20,12
	.dbline 681
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 682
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
	.dbline 684
; 
;    temp = sizeof(Response57_Message);
	ldi R20,10
	.dbline 685
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 686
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
	.dbline 691
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 692
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X51
	xjmp L41
X51:
X17:
	.dbline 692
	.dbline 693
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 694
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L43
X18:
	lds R2,_start_parameter_dump
	tst R2
	brne L43
X19:
	.dbline 694
	.dbline 696
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 697
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 699
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 700
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 701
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
	.dbline 703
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
	.dbline 706
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 707
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 708
; 	   	  }
	xjmp L42
L43:
	.dbline 709
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X52
	xjmp L46
X52:
X20:
	.dbline 709
	.dbline 710
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 711
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 713
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 714
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X53
	xjmp L48
X53:
X21:
	.dbline 714
	.dbline 715
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 717
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 718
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
	.dbline 720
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
	.dbline 721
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
	.dbline 723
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
	.dbline 725
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L57
X22:
	.dbline 725
	.dbline 726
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
	.dbline 727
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
	.dbline 728
; 			   	  	 }
	xjmp L49
L57:
	.dbline 729
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L63
X23:
	.dbline 729
	.dbline 730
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
	.dbline 731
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
	.dbline 732
; 			   	  	   }
	xjmp L49
L63:
	.dbline 733
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L69
X24:
	.dbline 733
	.dbline 734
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
	.dbline 735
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
	.dbline 736
; 			   	  	   }
	xjmp L49
L69:
	.dbline 737
; 			   	  else{
	.dbline 738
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
	.dbline 739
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
	.dbline 740
; 			   	  	   }
	.dbline 741
; 			   }
	xjmp L49
L48:
	.dbline 743
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X54
	xjmp L79
X54:
X25:
	.dbline 743
	.dbline 744
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 745
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 746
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
	.dbline 748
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
	.dbline 749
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
	.dbline 751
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
	.dbline 753
; 		 	   // value
; 		 	   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L88
X26:
	.dbline 753
	.dbline 754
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
	.dbline 755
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
	.dbline 756
; 			   	  	 }
	xjmp L80
L88:
	.dbline 757
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L94
X27:
	.dbline 757
	.dbline 758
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
	.dbline 759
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
	.dbline 760
; 			   	  	   }
	xjmp L80
L94:
	.dbline 761
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L100
X28:
	.dbline 761
	.dbline 762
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
	.dbline 763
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
	.dbline 764
; 			   	  	   }
	xjmp L80
L100:
	.dbline 765
; 			   	  else{
	.dbline 766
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
	.dbline 767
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
	.dbline 768
; 			   	  	   }
	.dbline 769
; 			   }
	xjmp L80
L79:
	.dbline 959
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
	xjmp L110
X55:
X29:
	.dbline 959
	.dbline 960
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 961
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 962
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
	.dbline 964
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
	.dbline 965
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
	.dbline 967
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
	.dbline 969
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
	.dbline 970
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
	.dbline 971
; 			   }
	xjmp L111
L110:
	.dbline 972
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X56
	xjmp L123
X56:
X30:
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
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L132
X31:
	.dbline 982
	.dbline 983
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
	.dbline 984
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
	.dbline 985
; 			   	  }
	xjmp L124
L132:
	.dbline 986
; 			   else{ 
	.dbline 987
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
	.dbline 988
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
	.dbline 989
; 			   	  }
	.dbline 990
; 			   }
	xjmp L124
L123:
	.dbline 992
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X57
	xjmp L142
X57:
X32:
	.dbline 992
	.dbline 993
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 994
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 995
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
	.dbline 997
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
	.dbline 998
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
	.dbline 1000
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
	.dbline 1002
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L151
X33:
	.dbline 1002
	.dbline 1004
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
	.dbline 1005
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
	.dbline 1011
; 				  	/* }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L143
L151:
	.dbline 1012
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X58
	xjmp L157
X58:
X34:
	.dbline 1012
	.dbline 1018
; /*			   	  if (sdi_alarm == NO){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X59
	xjmp L159
X59:
X35:
	.dbline 1018
	.dbline 1019
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L161
X36:
	.dbline 1019
	.dbline 1020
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
	.dbline 1021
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
	.dbline 1022
; 				  	 	}
	xjmp L143
L161:
	.dbline 1023
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L167
X37:
	lds R2,_lock60_5994
	tst R2
	brne L167
X38:
	.dbline 1023
	.dbline 1024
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
	.dbline 1025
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
	.dbline 1026
; 				  	 	  }
	xjmp L143
L167:
	.dbline 1027
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X60
	xjmp L143
X60:
X39:
	lds R24,_lock60_5994
	cpi R24,1
	breq X61
	xjmp L143
X61:
X40:
	.dbline 1027
	.dbline 1028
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
	.dbline 1029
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
	.dbline 1030
; 				  	 	  }
	.dbline 1031
; 			   	  	 }
	xjmp L143
L159:
	.dbline 1032
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X62
	xjmp L179
X62:
X41:
	.dbline 1032
	.dbline 1033
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L181
X42:
	lds R2,_lock60_5994
	tst R2
	brne L181
X43:
	.dbline 1033
	.dbline 1034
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
	.dbline 1035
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
	.dbline 1036
; 				  	 	}
	xjmp L143
L181:
	.dbline 1037
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X63
	xjmp L143
X63:
X44:
	lds R24,_lock60_5994
	cpi R24,1
	breq X64
	xjmp L143
X64:
X45:
	.dbline 1037
	.dbline 1038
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
	.dbline 1039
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
	.dbline 1040
; 				  	 	}
	.dbline 1041
; 			   	  	 }
	xjmp L143
L179:
	.dbline 1042
; 				  else{
	.dbline 1043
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
	.dbline 1044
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
	.dbline 1045
; 				  	 }	
	.dbline 1047
; 				  //}
; 				  }
	xjmp L143
L157:
	.dbline 1048
; 			   else{
	.dbline 1050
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
	.dbline 1051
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
	.dbline 1057
; 				 /* 	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 1058
; 			   }
	xjmp L143
L142:
	.dbline 1059
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X65
	xjmp L201
X65:
X46:
	.dbline 1059
	.dbline 1060
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1061
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1062
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1063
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
	.dbline 1065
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
	.dbline 1066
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
	.dbline 1068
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
	.dbline 1070
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L210
X47:
	.dbline 1070
	.dbline 1071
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
	.dbline 1072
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
	.dbline 1073
; 			   	 	}
	xjmp L211
L210:
	.dbline 1074
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L216
X48:
	.dbline 1074
	.dbline 1075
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
	.dbline 1076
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
	.dbline 1077
; 			   	 	}
	xjmp L217
L216:
	.dbline 1078
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L222
X49:
	.dbline 1078
	.dbline 1079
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
	.dbline 1080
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
	.dbline 1081
; 			   	 	}
	xjmp L223
L222:
	.dbline 1082
; 				 else{
	.dbline 1083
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
	.dbline 1084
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
	.dbline 1085
; 			   	 	}
L223:
L217:
L211:
	.dbline 1086
; 			     }
L201:
L143:
L124:
L111:
L80:
L49:
	.dbline 1088
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1089
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1091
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
	.dbline 1093
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1094
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1097
; 	   
; 	   		
; 			}
	xjmp L42
L46:
	.dbline 1098
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L42
X50:
	.dbline 1098
	.dbline 1099
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1101
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1102
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1104
; 	   
; 			}
	.dbline 1106
; 	   
; 	}
	xjmp L42
L41:
	.dbline 1107
;  else{
	.dbline 1108
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1109
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1110
; 	 }
L42:
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1796:
	.word `L1697
	.word `L235
	.word `L238
	.word `L245
	.word `L253
	.word `L235
	.word `L575
	.word `L1470
	.word `L235
	.word `L1693
	.word `L1695
	.word `L235
	.word `L235
	.word `L1599
	.word `L1617
	.word `L1641
	.word `L1673
	.word `L235
	.word `L235
	.word `L1699
	.word `L1701
	.word `L1703
	.word `L1705
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> <dead>
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,7
	.dbline -1
	.dbline 1114
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1118
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1119
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X434
	xjmp L235
X434:
X66:
	ldi R24,89
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X435
	xjmp L235
X435:
X67:
	ldi R24,<L1796
	ldi R25,>L1796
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
	.dbline 1119
L238:
	.dbline 1121
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1122
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1123
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1124
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1127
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
	.dbline 1129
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
	.dbline 1130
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
	.dbline 1133
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L236
L245:
	.dbline 1135
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1137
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
	brne L246
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L246
X70:
	.dbline 1137
	.dbline 1138
; 		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDS_Message
	ldi R19,>_ParamOIDS_Message
	ldi R24,<_ParamOIDS
	ldi R25,>_ParamOIDS
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	sts _frame_count,R16
	.dbline 1139
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1140
; 			}
	xjmp L236
L246:
	.dbline 1141
; 		 else{
	.dbline 1143
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1144
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1146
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
	.dbline 1147
; 		 	 }
	.dbline 1148
; 		 break;
	xjmp L236
L253:
	.dbline 1150
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1151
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
	breq X436
	xjmp L254
X436:
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L254
X72:
	.dbline 1151
	.dbline 1152
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L260
X73:
	.dbline 1152
	.dbline 1153
; 			   MESSAGE_CREATOR_PARAMETER_22();
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 1154
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1155
; 			   }
L260:
	.dbline 1157
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1158
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1159
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X437
	xjmp L236
X437:
X74:
	.dbline 1160
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1161
; 		 	}
	xjmp L236
L254:
	.dbline 1162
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
	breq X438
	xjmp L264
X438:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L264
X76:
	.dbline 1162
	.dbline 1163
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L270
X77:
	.dbline 1163
	.dbline 1164
; 			   MESSAGE_CREATOR_PARAMETER_23();
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 1165
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1166
; 			   }
L270:
	.dbline 1168
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1169
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1170
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X439
	xjmp L236
X439:
X78:
	.dbline 1171
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1172
; 		 	}
	xjmp L236
L264:
	.dbline 1173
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
	breq X440
	xjmp L274
X440:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L274
X80:
	.dbline 1173
	.dbline 1174
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L280
X81:
	.dbline 1174
	.dbline 1175
; 			   MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 1176
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1177
; 			   }
L280:
	.dbline 1179
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1180
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1181
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X441
	xjmp L236
X441:
X82:
	.dbline 1182
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1183
; 		 	}
	xjmp L236
L274:
	.dbline 1184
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
	breq X442
	xjmp L284
X442:
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	brne L284
X84:
	.dbline 1184
	.dbline 1185
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L290
X85:
	.dbline 1185
	.dbline 1186
; 			   MESSAGE_CREATOR_PARAMETER_210();
	xcall _MESSAGE_CREATOR_PARAMETER_210
	.dbline 1187
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1188
; 			   }
L290:
	.dbline 1190
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1191
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1192
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X443
	xjmp L236
X443:
X86:
	.dbline 1193
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1194
; 		 	}
	xjmp L236
L284:
	.dbline 1195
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
	breq X444
	xjmp L294
X444:
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L294
X88:
	.dbline 1195
	.dbline 1196
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L300
X89:
	.dbline 1196
	.dbline 1197
; 			   MESSAGE_CREATOR_PARAMETER_214();
	xcall _MESSAGE_CREATOR_PARAMETER_214
	.dbline 1198
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1199
; 			   }
L300:
	.dbline 1201
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1202
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1203
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X445
	xjmp L236
X445:
X90:
	.dbline 1204
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1205
; 		 	}
	xjmp L236
L294:
	.dbline 1207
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
	breq X446
	xjmp L304
X446:
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L304
X92:
	.dbline 1207
	.dbline 1208
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L310
X93:
	.dbline 1208
	.dbline 1209
; 			   MESSAGE_CREATOR_PARAMETER_215();
	xcall _MESSAGE_CREATOR_PARAMETER_215
	.dbline 1210
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1211
; 			   }
L310:
	.dbline 1213
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1214
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1215
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X447
	xjmp L236
X447:
X94:
	.dbline 1216
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1217
; 		 	}
	xjmp L236
L304:
	.dbline 1218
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
	breq X448
	xjmp L314
X448:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L314
X96:
	.dbline 1218
	.dbline 1219
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L320
X97:
	.dbline 1219
	.dbline 1220
; 			  	 MESSAGE_CREATOR_PARAMETER_216();
	xcall _MESSAGE_CREATOR_PARAMETER_216
	.dbline 1221
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1222
; 				 }
L320:
	.dbline 1224
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1225
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1227
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X449
	xjmp L236
X449:
X98:
	.dbline 1228
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1229
; 		 	  }
	xjmp L236
L314:
	.dbline 1231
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
	breq X450
	xjmp L324
X450:
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L324
X100:
	.dbline 1231
	.dbline 1232
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L330
X101:
	.dbline 1232
	.dbline 1233
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1234
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1235
; 				 }
L330:
	.dbline 1237
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1238
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1240
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X451
	xjmp L236
X451:
X102:
	.dbline 1241
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1242
; 		 	  }
	xjmp L236
L324:
	.dbline 1243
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
	breq X452
	xjmp L334
X452:
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L334
X104:
	.dbline 1243
	.dbline 1244
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L340
X105:
	.dbline 1244
	.dbline 1245
; 			  	 MESSAGE_CREATOR_PARAMETER_61_71(7,1);
	ldi R18,1
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_61_71
	.dbline 1246
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1247
; 				 }
L340:
	.dbline 1249
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1250
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1252
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X453
	xjmp L236
X453:
X106:
	.dbline 1253
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1254
; 		 	  }
	xjmp L236
L334:
	.dbline 1255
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
	breq X454
	xjmp L344
X454:
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L344
X108:
	.dbline 1255
	.dbline 1256
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L350
X109:
	.dbline 1256
	.dbline 1257
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1258
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1259
; 				 }
L350:
	.dbline 1261
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1262
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1264
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X455
	xjmp L236
X455:
X110:
	.dbline 1265
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1266
; 		 	}
	xjmp L236
L344:
	.dbline 1267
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
	breq X456
	xjmp L354
X456:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L354
X112:
	.dbline 1267
	.dbline 1268
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L360
X113:
	.dbline 1268
	.dbline 1269
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1270
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1271
; 				 }
L360:
	.dbline 1273
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1274
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1276
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X457
	xjmp L236
X457:
X114:
	.dbline 1277
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1278
; 		 	}
	xjmp L236
L354:
	.dbline 1279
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
	breq X458
	xjmp L364
X458:
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L364
X116:
	.dbline 1279
	.dbline 1280
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L370
X117:
	.dbline 1280
	.dbline 1281
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1282
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1283
; 				 }
L370:
	.dbline 1285
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1286
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1288
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X459
	xjmp L236
X459:
X118:
	.dbline 1289
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1290
; 		 	}
	xjmp L236
L364:
	.dbline 1291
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
	breq X460
	xjmp L374
X460:
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L374
X120:
	.dbline 1291
	.dbline 1292
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L380
X121:
	.dbline 1292
	.dbline 1293
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1294
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1295
; 				 }
L380:
	.dbline 1297
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1298
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1300
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X461
	xjmp L236
X461:
X122:
	.dbline 1301
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1302
; 		 	}
	xjmp L236
L374:
	.dbline 1303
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
	breq X462
	xjmp L384
X462:
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L384
X124:
	.dbline 1303
	.dbline 1304
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L390
X125:
	.dbline 1304
	.dbline 1305
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1306
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1307
; 				 }
L390:
	.dbline 1309
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1310
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1312
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X463
	xjmp L236
X463:
X126:
	.dbline 1313
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1314
; 		 	}
	xjmp L236
L384:
	.dbline 1315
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
	breq X464
	xjmp L394
X464:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L394
X128:
	.dbline 1315
	.dbline 1316
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L400
X129:
	.dbline 1316
	.dbline 1317
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1318
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1319
; 				 }
L400:
	.dbline 1321
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1322
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1324
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X465
	xjmp L236
X465:
X130:
	.dbline 1325
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1326
; 		 	}
	xjmp L236
L394:
	.dbline 1327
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
	breq X466
	xjmp L404
X466:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L404
X132:
	.dbline 1327
	.dbline 1328
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L410
X133:
	.dbline 1328
	.dbline 1329
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,0x8);
	ldi R18,8
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1330
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1331
; 				 }
L410:
	.dbline 1333
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1334
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1336
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X467
	xjmp L236
X467:
X134:
	.dbline 1337
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1338
; 		 	}
	xjmp L236
L404:
	.dbline 1339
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
	breq X468
	xjmp L414
X468:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L414
X136:
	.dbline 1339
	.dbline 1340
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L420
X137:
	.dbline 1340
	.dbline 1341
; 			  	 MESSAGE_CREATOR_PARAMETER_62_72(6,0x9);
	ldi R18,9
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72
	.dbline 1342
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1343
; 				 }
L420:
	.dbline 1345
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1346
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1348
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X469
	xjmp L236
X469:
X138:
	.dbline 1349
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1350
; 		 	}
	xjmp L236
L414:
	.dbline 1568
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
	breq X470
	xjmp L424
X470:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L424
X140:
	.dbline 1568
	.dbline 1569
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L430
X141:
	.dbline 1569
	.dbline 1570
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 1571
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1572
; 			   }
L430:
	.dbline 1574
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1575
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1576
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X471
	xjmp L236
X471:
X142:
	.dbline 1577
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1578
; 		 	}
	xjmp L236
L424:
	.dbline 1579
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
	breq X472
	xjmp L434
X472:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L434
X144:
	.dbline 1579
	.dbline 1580
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L440
X145:
	.dbline 1580
	.dbline 1581
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 1582
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1583
; 			   }
L440:
	.dbline 1585
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1586
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1587
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X473
	xjmp L236
X473:
X146:
	.dbline 1588
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1589
; 		 	}
	xjmp L236
L434:
	.dbline 1590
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
	breq X474
	xjmp L444
X474:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L444
X148:
	.dbline 1590
	.dbline 1591
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L450
X149:
	.dbline 1591
	.dbline 1592
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 1593
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1594
; 			   }
L450:
	.dbline 1596
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1597
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1598
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X475
	xjmp L236
X475:
X150:
	.dbline 1599
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1600
; 		 	}
	xjmp L236
L444:
	.dbline 1601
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
	breq X476
	xjmp L454
X476:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L454
X152:
	.dbline 1601
	.dbline 1602
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L460
X153:
	.dbline 1602
	.dbline 1603
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 1604
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1605
; 			   }
L460:
	.dbline 1607
; 			   
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1608
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1609
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X477
	xjmp L236
X477:
X154:
	.dbline 1610
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1611
; 		 	}
	xjmp L236
L454:
	.dbline 1612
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
	breq X478
	xjmp L464
X478:
X155:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L464
X156:
	.dbline 1612
	.dbline 1613
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L470
X157:
	.dbline 1613
	.dbline 1614
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 1615
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1616
; 			   }
L470:
	.dbline 1618
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1619
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1620
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X479
	xjmp L236
X479:
X158:
	.dbline 1621
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1622
; 		 	}
	xjmp L236
L464:
	.dbline 1623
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
	breq X480
	xjmp L474
X480:
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L474
X160:
	.dbline 1623
	.dbline 1624
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L480
X161:
	.dbline 1624
	.dbline 1625
; 			   MESSAGE_CREATOR_PARAMETER_2D();
	xcall _MESSAGE_CREATOR_PARAMETER_2D
	.dbline 1626
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1627
; 			   }
L480:
	.dbline 1629
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1630
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1631
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X481
	xjmp L236
X481:
X162:
	.dbline 1632
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1633
; 		 	}
	xjmp L236
L474:
	.dbline 1634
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
	breq X482
	xjmp L484
X482:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L484
X164:
	.dbline 1634
	.dbline 1635
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L490
X165:
	.dbline 1635
	.dbline 1636
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 1637
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1638
; 			   }
L490:
	.dbline 1640
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1641
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1642
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X483
	xjmp L236
X483:
X166:
	.dbline 1643
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1644
; 		 	}
	xjmp L236
L484:
	.dbline 1743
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
	breq X484
	xjmp L494
X484:
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L494
X168:
	.dbline 1743
	.dbline 1744
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L500
X169:
	.dbline 1744
	.dbline 1745
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 1746
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1747
; 			   }
L500:
	.dbline 1749
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1750
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1751
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X485
	xjmp L236
X485:
X170:
	.dbline 1752
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1753
; 		 	}
	xjmp L236
L494:
	.dbline 1754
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
	breq X486
	xjmp L504
X486:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L504
X172:
	.dbline 1754
	.dbline 1755
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L510
X173:
	.dbline 1755
	.dbline 1756
; 			  	 MESSAGE_CREATOR_PARAMETER_51();
	xcall _MESSAGE_CREATOR_PARAMETER_51
	.dbline 1757
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1758
; 				 }
L510:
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
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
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
	breq X487
	xjmp L236
X487:
X174:
	.dbline 1764
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1765
; 		 	  }
	xjmp L236
L504:
	.dbline 1766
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
	breq X488
	xjmp L514
X488:
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L514
X176:
	.dbline 1766
	.dbline 1767
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L520
X177:
	.dbline 1767
	.dbline 1768
; 			  	 MESSAGE_CREATOR_PARAMETER_52();
	xcall _MESSAGE_CREATOR_PARAMETER_52
	.dbline 1769
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1770
; 				 }
L520:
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
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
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
	breq X489
	xjmp L236
X489:
X178:
	.dbline 1776
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1777
; 		 	  }
	xjmp L236
L514:
	.dbline 1778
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
	breq X490
	xjmp L524
X490:
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L524
X180:
	.dbline 1778
	.dbline 1779
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L530
X181:
	.dbline 1779
	.dbline 1780
; 			  	 MESSAGE_CREATOR_PARAMETER_53();
	xcall _MESSAGE_CREATOR_PARAMETER_53
	.dbline 1781
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1782
; 				 }
L530:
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
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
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
	breq X491
	xjmp L236
X491:
X182:
	.dbline 1788
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1789
; 		 	 }
	xjmp L236
L524:
	.dbline 1790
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
	breq X492
	xjmp L534
X492:
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L534
X184:
	.dbline 1790
	.dbline 1791
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L540
X185:
	.dbline 1791
	.dbline 1792
; 			  	 MESSAGE_CREATOR_PARAMETER_54();
	xcall _MESSAGE_CREATOR_PARAMETER_54
	.dbline 1793
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1794
; 				 }
L540:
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
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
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
	breq X493
	xjmp L236
X493:
X186:
	.dbline 1800
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1801
; 		 	}
	xjmp L236
L534:
	.dbline 1802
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
	breq X494
	xjmp L544
X494:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L544
X188:
	.dbline 1802
	.dbline 1803
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L550
X189:
	.dbline 1803
	.dbline 1804
; 			  	 MESSAGE_CREATOR_PARAMETER_55();
	xcall _MESSAGE_CREATOR_PARAMETER_55
	.dbline 1805
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1806
; 				 }
L550:
	.dbline 1808
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1809
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1811
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X495
	xjmp L236
X495:
X190:
	.dbline 1812
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1813
; 		 	}
	xjmp L236
L544:
	.dbline 1814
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
	breq X496
	xjmp L554
X496:
X191:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L554
X192:
	.dbline 1814
	.dbline 1815
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L560
X193:
	.dbline 1815
	.dbline 1816
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 1817
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1818
; 				 }
L560:
	.dbline 1820
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1821
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1823
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X497
	xjmp L236
X497:
X194:
	.dbline 1824
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1825
; 		 	}
	xjmp L236
L554:
	.dbline 1826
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
	breq X498
	xjmp L564
X498:
X195:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L564
X196:
	.dbline 1826
	.dbline 1827
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L570
X197:
	.dbline 1827
	.dbline 1828
; 			  	 MESSAGE_CREATOR_PARAMETER_57();
	xcall _MESSAGE_CREATOR_PARAMETER_57
	.dbline 1829
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1830
; 				 }
L570:
	.dbline 1832
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1833
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1835
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X499
	xjmp L236
X499:
X198:
	.dbline 1836
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1837
; 		 	}
	xjmp L236
L564:
	.dbline 1839
;   
; 		 else{
	.dbline 1841
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1842
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1844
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
	.dbline 1845
; 		 	 }
	.dbline 1846
; 		 break;
	xjmp L236
L575:
	.dbline 1848
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1849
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
	breq X500
	xjmp L576
X500:
X199:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X501
	xjmp L576
X501:
X200:
	.dbline 1849
	.dbline 1850
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1851
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1852
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1854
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
	.dbline 1855
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1857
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
	.dbline 1859
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L593
X201:
	.dbline 1859
	.dbline 1860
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
	.dbline 1861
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
	.dbline 1862
; 			   	  }
	xjmp L236
L593:
	.dbline 1863
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L599
X202:
	.dbline 1863
	.dbline 1864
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
	.dbline 1865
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
	.dbline 1866
; 			   		}
	xjmp L236
L599:
	.dbline 1867
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L605
X203:
	.dbline 1867
	.dbline 1868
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
	.dbline 1869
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
	.dbline 1870
; 			   		}
	xjmp L236
L605:
	.dbline 1871
; 			   else{
	.dbline 1872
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
	.dbline 1873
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
	.dbline 1874
; 			   		}
	.dbline 1875
; 			}
	xjmp L236
L576:
	.dbline 1876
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
	breq X502
	xjmp L615
X502:
X204:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X503
	xjmp L615
X503:
X205:
	.dbline 1876
	.dbline 1877
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1878
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1879
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1881
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1882
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1884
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
	.dbline 1886
; 		 	// value
; 		 	if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L632
X206:
	.dbline 1886
	.dbline 1887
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
	.dbline 1888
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
	.dbline 1889
; 			   	  }
	xjmp L236
L632:
	.dbline 1890
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L638
X207:
	.dbline 1890
	.dbline 1891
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
	.dbline 1892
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
	.dbline 1893
; 			   		}
	xjmp L236
L638:
	.dbline 1894
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L644
X208:
	.dbline 1894
	.dbline 1895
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
	.dbline 1896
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
	.dbline 1897
; 			   		}
	xjmp L236
L644:
	.dbline 1898
; 			   else{
	.dbline 1899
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
	.dbline 1900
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
	.dbline 1901
; 			   		}
	.dbline 1902
; 			}
	xjmp L236
L615:
	.dbline 1903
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
	breq X504
	xjmp L654
X504:
X209:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X505
	xjmp L654
X505:
X210:
	.dbline 1903
	.dbline 1904
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1905
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1906
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1908
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1909
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1911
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
	.dbline 1913
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L671
X211:
	.dbline 1913
	.dbline 1914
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
	.dbline 1915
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
	.dbline 1916
; 			   }
	xjmp L236
L671:
	.dbline 1917
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L677
X212:
	.dbline 1917
	.dbline 1918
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
	.dbline 1919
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
	.dbline 1920
; 			   }
	xjmp L236
L677:
	.dbline 1921
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L683
X213:
	.dbline 1921
	.dbline 1922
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
	.dbline 1923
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
	.dbline 1924
; 			   }
	xjmp L236
L683:
	.dbline 1925
; 			else{
	.dbline 1926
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
	.dbline 1927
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
	.dbline 1928
; 			   }
	.dbline 1933
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L236
L654:
	.dbline 1934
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
	breq X506
	xjmp L693
X506:
X214:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X507
	xjmp L693
X507:
X215:
	.dbline 1934
	.dbline 1935
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1936
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1937
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1939
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1940
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1942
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
	.dbline 1944
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L710
X216:
	.dbline 1944
	.dbline 1945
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
	.dbline 1946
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
	.dbline 1947
; 			   }
	xjmp L236
L710:
	.dbline 1948
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L716
X217:
	.dbline 1948
	.dbline 1949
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
	.dbline 1950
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
	.dbline 1951
; 			   }
	xjmp L236
L716:
	.dbline 1952
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L722
X218:
	.dbline 1952
	.dbline 1953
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
	.dbline 1954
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
	.dbline 1955
; 			   }
	xjmp L236
L722:
	.dbline 1956
; 			else{
	.dbline 1957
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
	.dbline 1958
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
	.dbline 1959
; 			   }
	.dbline 1960
; 			}
	xjmp L236
L693:
	.dbline 1962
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
	breq X508
	xjmp L732
X508:
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X509
	xjmp L732
X509:
X220:
	.dbline 1962
	.dbline 1963
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1964
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1965
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1967
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1968
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1970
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
	.dbline 1972
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L749
X221:
	.dbline 1972
	.dbline 1974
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
	.dbline 1975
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
	.dbline 1981
; 				  /*	 }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L236
L749:
	.dbline 1982
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X510
	xjmp L755
X510:
X222:
	.dbline 1982
	.dbline 1984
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
	.dbline 1985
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
	.dbline 1988
; 				 /* 	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X511
	xjmp L761
X511:
X223:
	.dbline 1988
	.dbline 1989
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L763
X224:
	.dbline 1989
	.dbline 1990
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
	.dbline 1991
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
	.dbline 1992
; 				  	 	}
	xjmp L236
L763:
	.dbline 1993
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L769
X225:
	lds R2,_lock60_5994
	tst R2
	brne L769
X226:
	.dbline 1993
	.dbline 1994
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
	.dbline 1995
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
	.dbline 1996
; 				  	 	  }
	xjmp L236
L769:
	.dbline 1997
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X512
	xjmp L236
X512:
X227:
	lds R24,_lock60_5994
	cpi R24,1
	breq X513
	xjmp L236
X513:
X228:
	.dbline 1997
	.dbline 1998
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
	.dbline 1999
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
	.dbline 2000
; 				  	 	  }
	.dbline 2001
; 			   	  	 }
	xjmp L236
L761:
	.dbline 2002
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X514
	xjmp L781
X514:
X229:
	.dbline 2002
	.dbline 2003
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L783
X230:
	lds R2,_lock60_5994
	tst R2
	brne L783
X231:
	.dbline 2003
	.dbline 2004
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
	.dbline 2005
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
	.dbline 2006
; 				  	 	}
	xjmp L236
L783:
	.dbline 2007
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X515
	xjmp L236
X515:
X232:
	lds R24,_lock60_5994
	cpi R24,1
	breq X516
	xjmp L236
X516:
X233:
	.dbline 2007
	.dbline 2008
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
	.dbline 2009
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
	.dbline 2010
; 				  	 	}
	.dbline 2011
; 			   	  	 }
	xjmp L236
L781:
	.dbline 2012
; 				  else{
	.dbline 2013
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
	.dbline 2014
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
	.dbline 2015
; 				  	 }	
	.dbline 2017
; 				  //}
; 				  }
	xjmp L236
L755:
	.dbline 2018
; 			   else{
	.dbline 2020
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
	.dbline 2021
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
	.dbline 2027
; 				  /*	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 2028
; 			   }
	xjmp L236
L732:
	.dbline 2030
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
	breq X517
	xjmp L803
X517:
X234:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X518
	xjmp L803
X518:
X235:
	.dbline 2030
	.dbline 2031
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2032
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2033
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2035
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2036
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2038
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
	.dbline 2040
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L820
X236:
	.dbline 2040
	.dbline 2041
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
	.dbline 2042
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
	.dbline 2043
; 			   }
	xjmp L236
L820:
	.dbline 2044
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L826
X237:
	.dbline 2044
	.dbline 2045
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
	.dbline 2046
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
	.dbline 2047
; 			   }
	xjmp L236
L826:
	.dbline 2048
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L832
X238:
	.dbline 2048
	.dbline 2049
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
	.dbline 2050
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
	.dbline 2051
; 			   }
	xjmp L236
L832:
	.dbline 2052
; 			else{
	.dbline 2053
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
	.dbline 2054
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
	.dbline 2055
; 			   }
	.dbline 2056
; 			}
	xjmp L236
L803:
	.dbline 2058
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
	breq X519
	xjmp L842
X519:
X239:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X520
	xjmp L842
X520:
X240:
	.dbline 2058
	.dbline 2059
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2060
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2061
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2063
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2064
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2066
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
	.dbline 2068
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L859
X241:
	.dbline 2068
	.dbline 2069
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
	.dbline 2070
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
	.dbline 2071
; 			   }
	xjmp L236
L859:
	.dbline 2072
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L865
X242:
	.dbline 2072
	.dbline 2073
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
	.dbline 2074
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
	.dbline 2075
; 			   }
	xjmp L236
L865:
	.dbline 2076
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L871
X243:
	.dbline 2076
	.dbline 2077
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
	.dbline 2078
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
	.dbline 2079
; 			   }
	xjmp L236
L871:
	.dbline 2080
; 			else{
	.dbline 2081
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
	.dbline 2082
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
	.dbline 2083
; 			   }
	.dbline 2084
; 			}
	xjmp L236
L842:
	.dbline 2085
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
	breq X521
	xjmp L881
X521:
X244:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X522
	xjmp L881
X522:
X245:
	.dbline 2085
	.dbline 2086
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2087
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2088
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2090
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2091
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2093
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
	.dbline 2095
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L898
X246:
	.dbline 2095
	.dbline 2096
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
	.dbline 2097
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
	.dbline 2098
; 			   }
	xjmp L236
L898:
	.dbline 2099
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L904
X247:
	.dbline 2099
	.dbline 2100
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
	.dbline 2101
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
	.dbline 2102
; 			   }
	xjmp L236
L904:
	.dbline 2103
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L910
X248:
	.dbline 2103
	.dbline 2104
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
	.dbline 2105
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
	.dbline 2106
; 			   }
	xjmp L236
L910:
	.dbline 2107
; 			else{
	.dbline 2108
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
	.dbline 2109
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
	.dbline 2110
; 			   }
	.dbline 2111
; 			}
	xjmp L236
L881:
	.dbline 2112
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
	breq X523
	xjmp L920
X523:
X249:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X524
	xjmp L920
X524:
X250:
	.dbline 2112
	.dbline 2113
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2114
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2115
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2117
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2118
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2120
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
	.dbline 2122
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L937
X251:
	.dbline 2122
	.dbline 2123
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
	.dbline 2124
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
	.dbline 2125
; 			   }
	xjmp L236
L937:
	.dbline 2126
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L943
X252:
	.dbline 2126
	.dbline 2127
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
	.dbline 2128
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
	.dbline 2129
; 			   }
	xjmp L236
L943:
	.dbline 2130
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L949
X253:
	.dbline 2130
	.dbline 2131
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
	.dbline 2132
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
	.dbline 2133
; 			   }
	xjmp L236
L949:
	.dbline 2134
; 			else{
	.dbline 2135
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
	.dbline 2136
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
	.dbline 2137
; 			   }
	.dbline 2138
; 			}
	xjmp L236
L920:
	.dbline 2140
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
	breq X525
	xjmp L959
X525:
X254:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X526
	xjmp L959
X526:
X255:
	.dbline 2140
	.dbline 2141
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2142
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2143
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2145
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2146
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2148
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
	.dbline 2150
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L976
X256:
	.dbline 2150
	.dbline 2151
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
	.dbline 2152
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
	.dbline 2153
; 			   }
	xjmp L236
L976:
	.dbline 2154
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L982
X257:
	.dbline 2154
	.dbline 2155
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
	.dbline 2156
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
	.dbline 2157
; 			   }
	xjmp L236
L982:
	.dbline 2158
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L988
X258:
	.dbline 2158
	.dbline 2159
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
	.dbline 2160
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
	.dbline 2161
; 			   }
	xjmp L236
L988:
	.dbline 2162
; 			else{
	.dbline 2163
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
	.dbline 2164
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
	.dbline 2165
; 			   }
	.dbline 2166
; 			}
	xjmp L236
L959:
	.dbline 2167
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
	breq X527
	xjmp L998
X527:
X259:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X528
	xjmp L998
X528:
X260:
	.dbline 2167
	.dbline 2168
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2169
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2170
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2172
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2173
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2175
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
	.dbline 2177
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1015
X261:
	.dbline 2177
	.dbline 2178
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
	.dbline 2179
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
	.dbline 2180
; 			   }
	xjmp L236
L1015:
	.dbline 2181
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1021
X262:
	.dbline 2181
	.dbline 2182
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
	.dbline 2183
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
	.dbline 2184
; 			   }
	xjmp L236
L1021:
	.dbline 2185
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1027
X263:
	.dbline 2185
	.dbline 2186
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
	.dbline 2187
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
	.dbline 2188
; 			   }
	xjmp L236
L1027:
	.dbline 2189
; 			else{
	.dbline 2190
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
	.dbline 2191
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
	.dbline 2192
; 			   }
	.dbline 2193
; 			}
	xjmp L236
L998:
	.dbline 2195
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
	breq X529
	xjmp L1037
X529:
X264:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X530
	xjmp L1037
X530:
X265:
	.dbline 2195
	.dbline 2196
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2197
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2198
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2200
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2201
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2203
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
	.dbline 2205
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1054
X266:
	.dbline 2205
	.dbline 2206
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
	.dbline 2207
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
	.dbline 2208
; 			   }
	xjmp L236
L1054:
	.dbline 2209
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1060
X267:
	.dbline 2209
	.dbline 2210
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
	.dbline 2211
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
	.dbline 2212
; 			   }
	xjmp L236
L1060:
	.dbline 2213
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1066
X268:
	.dbline 2213
	.dbline 2214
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
	.dbline 2215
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
	.dbline 2216
; 			   }
	xjmp L236
L1066:
	.dbline 2217
; 			else{
	.dbline 2218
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
	.dbline 2219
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
	.dbline 2220
; 			   }
	.dbline 2221
; 			}
	xjmp L236
L1037:
	.dbline 2222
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
	breq X531
	xjmp L1076
X531:
X269:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X532
	xjmp L1076
X532:
X270:
	.dbline 2222
	.dbline 2223
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2224
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2225
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2227
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2228
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2230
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
	.dbline 2232
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1093
X271:
	.dbline 2232
	.dbline 2233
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
	.dbline 2234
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
	.dbline 2235
; 			   }
	xjmp L236
L1093:
	.dbline 2236
; 			else{ 
	.dbline 2237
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
	.dbline 2238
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
	.dbline 2239
; 			   }
	.dbline 2240
; 			}
	xjmp L236
L1076:
	.dbline 2242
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
	breq X533
	xjmp L1103
X533:
X272:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X534
	xjmp L1103
X534:
X273:
	.dbline 2242
	.dbline 2243
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2244
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2245
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2247
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2248
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2250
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
	.dbline 2252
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
	.dbline 2253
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
	.dbline 2254
; 			}
	xjmp L236
L1103:
	.dbline 2255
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
	breq X535
	xjmp L1124
X535:
X274:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1124
X275:
	.dbline 2255
	.dbline 2256
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1130
X276:
	.dbline 2256
	.dbline 2257
; 			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
	.dbline 2258
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2259
; 				 }
L1130:
	.dbline 2261
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2262
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2264
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X536
	xjmp L236
X536:
X277:
	.dbline 2265
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2266
; 		 	  }
	xjmp L236
L1124:
	.dbline 2339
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
	brne L1134
X278:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1134
X279:
	.dbline 2339
	.dbline 2340
; 			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response51_Message
	ldi R19,>_Response51_Message
	ldi R24,<_Response51
	ldi R25,>_Response51
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2341
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2342
; 			}
	xjmp L236
L1134:
	.dbline 2343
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
	brne L1140
X280:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1140
X281:
	.dbline 2343
	.dbline 2344
; 			frame_count = MultiFrameMessageTransmission(Response52, Response52_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response52_Message
	ldi R19,>_Response52_Message
	ldi R24,<_Response52
	ldi R25,>_Response52
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2345
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2346
; 			}
	xjmp L236
L1140:
	.dbline 2347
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
	brne L1146
X282:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1146
X283:
	.dbline 2347
	.dbline 2348
; 			frame_count = MultiFrameMessageTransmission(Response53, Response53_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response53_Message
	ldi R19,>_Response53_Message
	ldi R24,<_Response53
	ldi R25,>_Response53
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2349
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2350
; 			}
	xjmp L236
L1146:
	.dbline 2351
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
	brne L1152
X284:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1152
X285:
	.dbline 2351
	.dbline 2352
; 			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response54_Message
	ldi R19,>_Response54_Message
	ldi R24,<_Response54
	ldi R25,>_Response54
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2353
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2354
; 			}
	xjmp L236
L1152:
	.dbline 2355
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
	brne L1158
X286:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1158
X287:
	.dbline 2355
	.dbline 2356
; 			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response55_Message
	ldi R19,>_Response55_Message
	ldi R24,<_Response55
	ldi R25,>_Response55
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2357
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2358
; 			}
	xjmp L236
L1158:
	.dbline 2359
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
	brne L1164
X288:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1164
X289:
	.dbline 2359
	.dbline 2360
; 			frame_count = MultiFrameMessageTransmission(Response56, Response56_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response56_Message
	ldi R19,>_Response56_Message
	ldi R24,<_Response56
	ldi R25,>_Response56
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2361
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2362
; 			}
	xjmp L236
L1164:
	.dbline 2363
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
	brne L1170
X290:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1170
X291:
	.dbline 2363
	.dbline 2364
; 			frame_count = MultiFrameMessageTransmission(Response57, Response57_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response57_Message
	ldi R19,>_Response57_Message
	ldi R24,<_Response57
	ldi R25,>_Response57
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2365
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2366
; 			}
	xjmp L236
L1170:
	.dbline 2368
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
	breq X537
	xjmp L1176
X537:
X292:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X538
	xjmp L1176
X538:
X293:
	.dbline 2368
	.dbline 2369
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2370
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2371
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2373
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2374
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2376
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
	.dbline 2378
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
	.dbline 2379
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
	.dbline 2380
; 			}
	xjmp L236
L1176:
	.dbline 2381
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
	breq X539
	xjmp L1197
X539:
X294:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X540
	xjmp L1197
X540:
X295:
	.dbline 2381
	.dbline 2382
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2383
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2384
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2386
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2387
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2389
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
	.dbline 2391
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
	.dbline 2392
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
	.dbline 2393
; 			}
	xjmp L236
L1197:
	.dbline 2395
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
	breq X541
	xjmp L1218
X541:
X296:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X542
	xjmp L1218
X542:
X297:
	.dbline 2395
	.dbline 2396
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2397
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2398
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2400
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2401
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2403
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
	.dbline 2405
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
	.dbline 2406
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
	.dbline 2407
; 			}
	xjmp L236
L1218:
	.dbline 2408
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
	breq X543
	xjmp L1239
X543:
X298:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X544
	xjmp L1239
X544:
X299:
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
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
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
	.dbline 2419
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
	.dbline 2420
; 			}
	xjmp L236
L1239:
	.dbline 2422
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
	breq X545
	xjmp L1260
X545:
X300:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1260
X301:
	.dbline 2422
	.dbline 2423
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1266
X302:
	.dbline 2423
	.dbline 2424
; 			   MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE
	.dbline 2425
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2426
; 			   }
L1266:
	.dbline 2428
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2429
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2430
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X546
	xjmp L236
X546:
X303:
	.dbline 2431
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2432
; 		 	}
	xjmp L236
L1260:
	.dbline 2433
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
	breq X547
	xjmp L1270
X547:
X304:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1270
X305:
	.dbline 2433
	.dbline 2434
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1276
X306:
	.dbline 2434
	.dbline 2435
; 			   MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE
	.dbline 2436
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2437
; 			   }
L1276:
	.dbline 2439
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2440
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2441
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X548
	xjmp L236
X548:
X307:
	.dbline 2442
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2443
; 		 	}
	xjmp L236
L1270:
	.dbline 2444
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
	breq X549
	xjmp L1280
X549:
X308:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1280
X309:
	.dbline 2444
	.dbline 2445
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1286
X310:
	.dbline 2445
	.dbline 2446
; 			   MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE
	.dbline 2447
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2448
; 			   }
L1286:
	.dbline 2450
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2451
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2452
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X550
	xjmp L236
X550:
X311:
	.dbline 2453
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2454
; 		 	}
	xjmp L236
L1280:
	.dbline 2455
;     	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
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
	breq X551
	xjmp L1290
X551:
X312:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1290
X313:
	.dbline 2455
	.dbline 2456
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1296
X314:
	.dbline 2456
	.dbline 2457
; 			   MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE
	.dbline 2458
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2459
; 			   }
L1296:
	.dbline 2461
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2462
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2463
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X552
	xjmp L236
X552:
X315:
	.dbline 2464
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2465
; 		 	}
	xjmp L236
L1290:
	.dbline 2466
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
	breq X553
	xjmp L1300
X553:
X316:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1300
X317:
	.dbline 2466
	.dbline 2467
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1306
X318:
	.dbline 2467
	.dbline 2468
; 			   MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE
	.dbline 2469
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2470
; 			   }
L1306:
	.dbline 2472
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2473
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2474
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X554
	xjmp L236
X554:
X319:
	.dbline 2475
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2476
; 		 	}
	xjmp L236
L1300:
	.dbline 2477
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
	breq X555
	xjmp L1310
X555:
X320:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1310
X321:
	.dbline 2477
	.dbline 2478
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1316
X322:
	.dbline 2478
	.dbline 2479
; 			   MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE
	.dbline 2480
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2481
; 			   }
L1316:
	.dbline 2483
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2484
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2485
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X556
	xjmp L236
X556:
X323:
	.dbline 2486
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2487
; 		 	}
	xjmp L236
L1310:
	.dbline 2488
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
	breq X557
	xjmp L1320
X557:
X324:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1320
X325:
	.dbline 2488
	.dbline 2489
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1326
X326:
	.dbline 2489
	.dbline 2490
; 			   MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE
	.dbline 2491
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2492
; 			   }
L1326:
	.dbline 2494
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2495
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2496
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X558
	xjmp L236
X558:
X327:
	.dbline 2497
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2498
; 		 	}
	xjmp L236
L1320:
	.dbline 2499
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
	breq X559
	xjmp L1330
X559:
X328:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L1330
X329:
	.dbline 2499
	.dbline 2500
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1336
X330:
	.dbline 2500
	.dbline 2501
; 			   MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE(6,0x8);
	ldi R18,8
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE
	.dbline 2502
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2503
; 			   }
L1336:
	.dbline 2505
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2506
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2507
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X560
	xjmp L236
X560:
X331:
	.dbline 2508
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2509
; 		 	}
	xjmp L236
L1330:
	.dbline 2510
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
	breq X561
	xjmp L1340
X561:
X332:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L1340
X333:
	.dbline 2510
	.dbline 2511
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1346
X334:
	.dbline 2511
	.dbline 2512
; 			   MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE(6,0x9);
	ldi R18,9
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE
	.dbline 2513
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2514
; 			   }
L1346:
	.dbline 2516
; 			
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2517
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2518
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X562
	xjmp L236
X562:
X335:
	.dbline 2519
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2520
; 		 	}
	xjmp L236
L1340:
	.dbline 2964
; /*		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		
; 		///6		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x2)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x3)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x4)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x5)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x6)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x7)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
; 			}
; 		
; 
; #ifndef RAW_DATA		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			}
; #endif			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
; 			}
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
; 			}
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  
; 			}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x30)){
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = metadata_removal;  
; 			}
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
	breq X563
	xjmp L1350
X563:
X336:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X564
	xjmp L1350
X564:
X337:
	.dbline 2964
	.dbline 2965
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2966
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2967
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2969
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2970
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2972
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
	.dbline 2974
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
	.dbline 2975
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
	.dbline 2977
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L236
L1350:
	.dbline 2978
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
	breq X565
	xjmp L1373
X565:
X338:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X566
	xjmp L1373
X566:
X339:
	.dbline 2978
	.dbline 2979
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2980
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2981
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2983
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2984
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2986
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
	.dbline 2988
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
	.dbline 2989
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
	.dbline 2991
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L236
L1373:
	.dbline 2992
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
	breq X567
	xjmp L1396
X567:
X340:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X568
	xjmp L1396
X568:
X341:
	.dbline 2992
	.dbline 2993
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2994
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2995
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2997
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2998
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3000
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
	.dbline 3002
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
	.dbline 3003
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
	.dbline 3005
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L236
L1396:
	.dbline 3007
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
	breq X569
	xjmp L1419
X569:
X342:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1419
X343:
	.dbline 3007
	.dbline 3008
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1425
X344:
	.dbline 3008
	.dbline 3009
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 3010
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3011
; 				 }
L1425:
	.dbline 3013
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3014
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3016
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X570
	xjmp L236
X570:
X345:
	.dbline 3017
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3018
; 		 	  }
	xjmp L236
L1419:
	.dbline 3020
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
	breq X571
	xjmp L1429
X571:
X346:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1429
X347:
	.dbline 3020
	.dbline 3021
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1435
X348:
	.dbline 3021
	.dbline 3022
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 3023
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3024
; 				 }
L1435:
	.dbline 3026
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3027
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3029
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X572
	xjmp L236
X572:
X349:
	.dbline 3030
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3031
; 		 	  }
	xjmp L236
L1429:
	.dbline 3033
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
	breq X573
	xjmp L1439
X573:
X350:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1439
X351:
	.dbline 3033
	.dbline 3034
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1445
X352:
	.dbline 3034
	.dbline 3035
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 3036
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3037
; 				 }
L1445:
	.dbline 3039
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3040
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3042
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X574
	xjmp L236
X574:
X353:
	.dbline 3043
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3044
; 		 	  }
	xjmp L236
L1439:
	.dbline 3046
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
	breq X575
	xjmp L1449
X575:
X354:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1449
X355:
	.dbline 3046
	.dbline 3047
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1455
X356:
	.dbline 3047
	.dbline 3048
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 3049
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3050
; 				 }
L1455:
	.dbline 3052
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3053
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3055
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X576
	xjmp L236
X576:
X357:
	.dbline 3056
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3057
; 		 	  }
	xjmp L236
L1449:
	.dbline 3064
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
	breq X577
	xjmp L1459
X577:
X358:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1459
X359:
	.dbline 3064
	.dbline 3065
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1465
X360:
	.dbline 3065
	.dbline 3066
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 3067
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3068
; 				 }
L1465:
	.dbline 3070
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3071
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3073
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X578
	xjmp L236
X578:
X361:
	.dbline 3074
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3075
; 		 	  }
	xjmp L236
L1459:
	.dbline 3086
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
	.dbline 3088
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3089
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3091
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
	.dbline 3092
; 		 	 }
	.dbline 3093
; 		 break;
	xjmp L236
L1470:
	.dbline 3095
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3096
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
	breq X579
	xjmp L1471
X579:
X362:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X580
	xjmp L1471
X580:
X363:
	.dbline 3096
	.dbline 3297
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
	.dbline 3298
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3299
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3301
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3302
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3304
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
	.dbline 3306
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
	.dbline 3307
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
	.dbline 3308
; 			}
	xjmp L236
L1471:
	.dbline 3324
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
	breq X581
	xjmp L1496
X581:
X364:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X582
	xjmp L1496
X582:
X365:
	.dbline 3324
	.dbline 3325
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3326
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3327
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3329
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3330
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3332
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
	.dbline 3334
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
	.dbline 3335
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
	.dbline 3336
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
	.dbline 3337
; 			}
	xjmp L236
L1496:
	.dbline 3367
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
	breq X583
	xjmp L1523
X583:
X366:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X584
	xjmp L1523
X584:
X367:
	.dbline 3367
	.dbline 3368
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3369
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3370
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3372
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3373
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3375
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
	.dbline 3377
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
	.dbline 3378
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
	.dbline 3380
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L236
L1523:
	.dbline 3381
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
	breq X585
	xjmp L1548
X585:
X368:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X586
	xjmp L1548
X586:
X369:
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
	.dbline 3392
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
	.dbline 3394
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L236
L1548:
	.dbline 3395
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
	breq X587
	xjmp L1573
X587:
X370:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X588
	xjmp L1573
X588:
X371:
	.dbline 3395
	.dbline 3396
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3397
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3398
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3400
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3401
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3403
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
	.dbline 3405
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
	.dbline 3406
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
	.dbline 3408
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L236
L1573:
	.dbline 3410
; 		
; 		 else{
	.dbline 3412
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3413
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3415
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
	.dbline 3416
; 		 	 }
	.dbline 3417
; 		 break;
	xjmp L236
L1599:
	.dbline 3420
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3421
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
	brne L1600
X372:
	.dbline 3421
	.dbline 3422
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1604
X373:
	.dbline 3422
	.dbline 3423
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 3424
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3425
; 				 }
L1604:
	.dbline 3427
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3428
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3430
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X589
	xjmp L236
X589:
X374:
	.dbline 3431
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3432
; 		 	  }
	xjmp L236
L1600:
	.dbline 3433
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
	brne L1608
X375:
	.dbline 3433
	.dbline 3434
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1612
X376:
	.dbline 3434
	.dbline 3435
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 3436
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3437
; 				 }
L1612:
	.dbline 3439
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3440
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3442
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X590
	xjmp L236
X590:
X377:
	.dbline 3443
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3444
; 		 	  }
	xjmp L236
L1608:
	.dbline 3446
; 		 
; 		 else{
	.dbline 3448
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3449
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3451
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
	.dbline 3452
; 			  }
	.dbline 3453
; 		 break;
	xjmp L236
L1617:
	.dbline 3455
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3456
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 3457
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3459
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
	brne L1618
X378:
	.dbline 3459
	.dbline 3461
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
	.dbline 3463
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
	.dbline 3469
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
	.dbline 3472
; #endif
; 
; 			}
	xjmp L236
L1618:
	.dbline 3473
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
	brne L1629
X379:
	.dbline 3473
	.dbline 3475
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
	.dbline 3477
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
	.dbline 3483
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
	.dbline 3485
; #endif
; 	  		}
	xjmp L236
L1629:
	.dbline 3487
; 		 
; 		 else {
	.dbline 3489
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3490
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3492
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
	.dbline 3494
; 		 	 
; 			  }
	.dbline 3495
; 		 break;
	xjmp L236
L1641:
	.dbline 3497
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3498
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
	breq X591
	xjmp L1642
X591:
X380:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1642
X381:
	.dbline 3498
	.dbline 3499
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1648
X382:
	.dbline 3499
	.dbline 3500
; 			  	 MESSAGE_CREATOR_MENU_NAME1();
	xcall _MESSAGE_CREATOR_MENU_NAME1
	.dbline 3501
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3502
; 				 }
L1648:
	.dbline 3504
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3505
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3507
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X592
	xjmp L236
X592:
X383:
	.dbline 3508
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3509
; 		 	  }
	xjmp L236
L1642:
	.dbline 3510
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
	breq X593
	xjmp L1652
X593:
X384:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1652
X385:
	.dbline 3510
	.dbline 3511
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1658
X386:
	.dbline 3511
	.dbline 3512
; 			  	 MESSAGE_CREATOR_MENU_NAME2();
	xcall _MESSAGE_CREATOR_MENU_NAME2
	.dbline 3513
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3514
; 				 }
L1658:
	.dbline 3516
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3517
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3519
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X594
	xjmp L236
X594:
X387:
	.dbline 3520
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3521
; 		 	  }
	xjmp L236
L1652:
	.dbline 3522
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
	breq X595
	xjmp L1662
X595:
X388:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1662
X389:
	.dbline 3522
	.dbline 3523
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1668
X390:
	.dbline 3523
	.dbline 3524
; 			  	 MESSAGE_CREATOR_MENU_NAME3();
	xcall _MESSAGE_CREATOR_MENU_NAME3
	.dbline 3525
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3526
; 				 }
L1668:
	.dbline 3528
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3529
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3531
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X596
	xjmp L236
X596:
X391:
	.dbline 3532
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3533
; 		 	  }
	xjmp L236
L1662:
	.dbline 3555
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
	.dbline 3557
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3558
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3560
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
	.dbline 3562
; 		 	 
; 			  }
	.dbline 3563
; 		 break;
	xjmp L236
L1673:
	.dbline 3565
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3566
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
	brne L1674
X392:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1674
X393:
	.dbline 3566
	.dbline 3567
; 		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu0OID_Message
	ldi R19,>_Menu0OID_Message
	ldi R24,<_Menu0OID
	ldi R25,>_Menu0OID
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3568
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3569
; 		 	}
	xjmp L236
L1674:
	.dbline 3570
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
	brne L1680
X394:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1680
X395:
	.dbline 3570
	.dbline 3571
; 		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu1OID_Message
	ldi R19,>_Menu1OID_Message
	ldi R24,<_Menu1OID
	ldi R25,>_Menu1OID
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3572
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3573
; 		 	}
	xjmp L236
L1680:
	.dbline 3574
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
	brne L1686
X396:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1686
X397:
	.dbline 3574
	.dbline 3575
; 		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3576
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3577
; 		 	}
	xjmp L236
L1686:
	.dbline 3598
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
	.dbline 3600
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3601
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3603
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
	.dbline 3605
; 		 	 
; 			  } 
	.dbline 3606
; 		 break;
	xjmp L236
L1693:
	.dbline 3608
; 	case CANMSG_GET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3610
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3611
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3613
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
	.dbline 3614
; 		 break;
	xjmp L236
L1695:
	.dbline 3617
; 	
; 	case CANMSG_SET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3619
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3620
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3622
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
	.dbline 3623
; 		 break;
	xjmp L236
L1697:
	.dbline 3626
; 	
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3627
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3628
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3630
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
	.dbline 3631
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 3632
; 		 break;
	xjmp L236
L1699:
	.dbline 3634
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3636
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3637
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3639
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
	.dbline 3640
; 		 break;
	xjmp L236
L1701:
	.dbline 3642
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3644
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3645
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3647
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
	.dbline 3648
; 		 break;
	xjmp L236
L1703:
	.dbline 3650
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3652
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3653
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3655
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
	.dbline 3656
; 		 break;
	xjmp L236
L1705:
	.dbline 3658
; 	case CANMSG_GET_EXTERNAL_OBJ:
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3659
; 		fragment_temp = MOb_buffer[MOB_index].buffer[3];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	sts _fragment_temp+1,R3
	sts _fragment_temp,R2
	.dbline 3660
; 		fragment_temp = fragment_temp << 8;
	mov R3,R2
	clr R2
	sts _fragment_temp+1,R3
	sts _fragment_temp,R2
	.dbline 3661
; 		fragment_temp = fragment_temp | MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	lds R4,_fragment_temp
	lds R5,_fragment_temp+1
	or R4,R2
	or R5,R3
	sts _fragment_temp+1,R5
	sts _fragment_temp,R4
	.dbline 3663
; 		
; 		if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x00) && (MOb_buffer[MOB_index].buffer[3] == 0x00) && (MOb_buffer[MOB_index].buffer[4] == 0x00)){ //checking which menu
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
	breq X597
	xjmp L1710
X597:
X398:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X598
	xjmp L1710
X598:
X399:
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X599
	xjmp L1710
X599:
X400:
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1710
X401:
	.dbline 3663
	.dbline 3664
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1720
X402:
	.dbline 3664
	.dbline 3665
; 			  	 MESSAGE_CREATOR_PARAMETER_80(8, 0, 0, 0);
	clr R2
	std y+2,R2
	std y+0,R2
	clr R18
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_80
	.dbline 3666
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3667
; 				 }
L1720:
	.dbline 3669
; 				 
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3670
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3672
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X600
	xjmp L236
X600:
X403:
	.dbline 3673
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3674
; 		    }
	xjmp L236
L1710:
	.dbline 3675
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x00) && (MOb_buffer[MOB_index].buffer[3] == 0x00) && (MOb_buffer[MOB_index].buffer[4] == 0x01)){ //checking which menu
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
	breq X601
	xjmp L1724
X601:
X404:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X602
	xjmp L1724
X602:
X405:
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X603
	xjmp L1724
X603:
X406:
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1724
X407:
	.dbline 3675
	.dbline 3676
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1734
X408:
	.dbline 3676
	.dbline 3677
; 			  	 MESSAGE_CREATOR_PARAMETER_80(8, 0, 0, 1);
	ldi R24,1
	std y+2,R24
	clr R2
	std y+0,R2
	clr R18
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_80
	.dbline 3678
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3679
; 				 }
L1734:
	.dbline 3681
; 				 
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3682
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3684
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X604
	xjmp L236
X604:
X409:
	.dbline 3685
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3686
; 		    }
	xjmp L236
L1724:
	.dbline 3687
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x00) && (MOb_buffer[MOB_index].buffer[3] == 0x00) && (MOb_buffer[MOB_index].buffer[4] == 0x02)){ //checking which menu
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
	breq X605
	xjmp L1738
X605:
X410:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X606
	xjmp L1738
X606:
X411:
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X607
	xjmp L1738
X607:
X412:
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1738
X413:
	.dbline 3687
	.dbline 3688
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1748
X414:
	.dbline 3688
	.dbline 3689
; 			  	 MESSAGE_CREATOR_PARAMETER_80(8, 0, 0, 2);
	ldi R24,2
	std y+2,R24
	clr R2
	std y+0,R2
	clr R18
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_80
	.dbline 3690
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3691
; 				 }
L1748:
	.dbline 3693
; 				 
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3694
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3696
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X608
	xjmp L236
X608:
X415:
	.dbline 3697
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3698
; 		    }
	xjmp L236
L1738:
	.dbline 3699
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x01) && (MOb_buffer[MOB_index].buffer[3] == 0x00) && (MOb_buffer[MOB_index].buffer[4] == 0x00)){ //checking which menu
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
	breq X609
	xjmp L1752
X609:
X416:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X610
	xjmp L1752
X610:
X417:
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X611
	xjmp L1752
X611:
X418:
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1752
X419:
	.dbline 3699
	.dbline 3700
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1762
X420:
	.dbline 3700
	.dbline 3701
; 			  	 MESSAGE_CREATOR_PARAMETER_81(8, 1, 0, 0);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,1
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_81
	.dbline 3702
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3703
; 				 }
L1762:
	.dbline 3705
; 				 
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3706
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3708
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X612
	xjmp L236
X612:
X421:
	.dbline 3709
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3710
; 		    }
	xjmp L236
L1752:
	.dbline 3711
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x01) && (MOb_buffer[MOB_index].buffer[3] == 0x00) && (MOb_buffer[MOB_index].buffer[4] == 0x01)){ //checking which menu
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
	breq X613
	xjmp L1766
X613:
X422:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X614
	xjmp L1766
X614:
X423:
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X615
	xjmp L1766
X615:
X424:
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1766
X425:
	.dbline 3711
	.dbline 3712
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1776
X426:
	.dbline 3712
	.dbline 3713
; 			  	 MESSAGE_CREATOR_PARAMETER_81(8, 1, 0, 1);
	ldi R24,1
	std y+2,R24
	clr R2
	std y+0,R2
	ldi R18,1
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_81
	.dbline 3714
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3715
; 				 }
L1776:
	.dbline 3717
; 				 
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3718
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3720
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X616
	xjmp L236
X616:
X427:
	.dbline 3721
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3722
; 		    }
	xjmp L236
L1766:
	.dbline 3723
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x01) && (MOb_buffer[MOB_index].buffer[3] == 0x00) && (MOb_buffer[MOB_index].buffer[4] == 0x02)){ //checking which menu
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
	breq X617
	xjmp L1780
X617:
X428:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X618
	xjmp L1780
X618:
X429:
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X619
	xjmp L1780
X619:
X430:
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1780
X431:
	.dbline 3723
	.dbline 3724
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1790
X432:
	.dbline 3724
	.dbline 3725
; 			  	 MESSAGE_CREATOR_PARAMETER_81(8, 1, 0, 2);
	ldi R24,2
	std y+2,R24
	clr R2
	std y+0,R2
	ldi R18,1
	ldi R16,8
	xcall _MESSAGE_CREATOR_PARAMETER_81
	.dbline 3726
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3727
; 				 }
L1790:
	.dbline 3729
; 				 
; 			frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,3
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,253  ; offset = 3
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3730
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3732
; 			  
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	brne L236
X433:
	.dbline 3733
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3734
; 		    }
	xjmp L236
L1780:
	.dbline 3735
; 		else{
	.dbline 3736
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3737
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3738
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3740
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
	.dbline 3741
; 		 	 }
	.dbline 3742
; 		break; 
	xjmp L236
L235:
	.dbline 3744
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3746
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3747
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3749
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
	.dbline 3750
; 		}
L236:
	.dbline -2
L234:
	.dbline 0 ; func end
	adiw R28,7
	xjmp pop_xgset303C
	.dbsym l i 4 i
	.dbsym l temp 4 i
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
	.dbline 3785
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
	.dbline 3786
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3787
;  char *p = "www.ward-beck.com";
	ldi R24,<L1798
	ldi R25,>L1798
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
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 3794
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1803
L1802:
	.dbline 3796
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3797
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
	.dbline 3798
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3799
; 	   }
L1803:
	.dbline 3796
	cp R22,R20
	cpc R23,R21
	brlt L1802
X620:
	.dbline 3800
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3802
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3803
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
L1797:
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
	.dbline 3812
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 3813
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3814
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3815
;  char *p = "Website";
	ldi R24,<L1810
	ldi R25,>L1810
	movw R10,R24
	.dbline 3817
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3819
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3820
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3821
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 3822
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3823
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3824
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3825
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3826
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3827
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3828
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1821
L1820:
	.dbline 3829
;  while (i < string_length){
	.dbline 3830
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
	.dbline 3831
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3832
; 	   }
L1821:
	.dbline 3829
	cp R22,R20
	cpc R23,R21
	brlt L1820
X621:
	.dbline 3833
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3834
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3835
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3836
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3838
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3839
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
L1809:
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
	.dbline 3846
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 3847
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3848
;  char *p = "Ward-Beck Systems";
	ldi R24,<L1833
	ldi R25,>L1833
	movw R10,R24
	.dbline 3850
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3852
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3853
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3854
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 3855
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1838
L1837:
	.dbline 3857
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3858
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
	.dbline 3859
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3860
; 	   }
L1838:
	.dbline 3857
	cp R22,R20
	cpc R23,R21
	brlt L1837
X622:
	.dbline 3861
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3863
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3864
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
L1832:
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
	.dbline 3874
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
	.dbline 3875
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3876
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3877
;  char *p = "Supplier";
	ldi R24,<L1845
	ldi R25,>L1845
	movw R10,R24
	.dbline 3879
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3881
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3882
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3883
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 3884
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3885
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3886
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3887
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3888
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3889
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3890
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1856
L1855:
	.dbline 3891
;  while (i < string_length){
	.dbline 3892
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
	.dbline 3893
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3894
; 	   }
L1856:
	.dbline 3891
	cp R22,R20
	cpc R23,R21
	brlt L1855
X623:
	.dbline 3895
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3896
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3897
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3898
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3900
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3901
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
L1844:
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
	.dbline 3907
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 3908
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3909
;  char *p = "M6205C";
	ldi R24,<L1868
	ldi R25,>L1868
	movw R10,R24
	.dbline 3911
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3913
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3914
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3915
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 3916
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1873
L1872:
	.dbline 3918
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3919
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
	.dbline 3920
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3921
; 	   }
L1873:
	.dbline 3918
	cp R22,R20
	cpc R23,R21
	brlt L1872
X624:
	.dbline 3922
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3924
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3925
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
L1867:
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
	.dbline 3934
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 3935
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3936
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3937
;  char *p = "Product";
	ldi R24,<L1880
	ldi R25,>L1880
	movw R10,R24
	.dbline 3939
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3941
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3942
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3943
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 3944
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3945
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3946
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3947
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3948
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3949
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3950
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1891
L1890:
	.dbline 3951
;  while (i < string_length){
	.dbline 3952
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
	.dbline 3953
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3954
; 	   }
L1891:
	.dbline 3951
	cp R22,R20
	cpc R23,R21
	brlt L1890
X625:
	.dbline 3955
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3956
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3957
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3958
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3960
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3961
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
L1879:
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
	.dbline 3967
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 3968
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3969
;  char *p = "1.00";
	ldi R24,<L1903
	ldi R25,>L1903
	movw R10,R24
	.dbline 3971
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3973
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3974
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3975
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 3976
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1908
L1907:
	.dbline 3978
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3979
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1910
X626:
	.dbline 3980
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1911
L1910:
	.dbline 3982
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
L1911:
	.dbline 3983
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3984
; 	   }
L1908:
	.dbline 3978
	cp R22,R20
	cpc R23,R21
	brlt L1907
X627:
	.dbline 3985
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3987
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3988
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
L1902:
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
	.dbline 3998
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
	.dbline 3999
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4000
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4001
;  char *p = "Software Rev";
	ldi R24,<L1918
	ldi R25,>L1918
	movw R10,R24
	.dbline 4003
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4005
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4006
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4007
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 4008
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4009
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4010
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4011
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4012
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4013
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4014
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1929
L1928:
	.dbline 4015
;  while (i < string_length){
	.dbline 4016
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
	.dbline 4017
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4018
; 	   }
L1929:
	.dbline 4015
	cp R22,R20
	cpc R23,R21
	brlt L1928
X628:
	.dbline 4019
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4020
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4021
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4022
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4024
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4025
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
L1917:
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
	.dbline 4037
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
	.dbline 4038
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4039
;  char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
	ldi R24,<L1941
	ldi R25,>L1941
	movw R10,R24
	.dbline 4041
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4043
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4044
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4045
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4046
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1946
L1945:
	.dbline 4048
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4049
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
	.dbline 4050
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4051
; 	   }
L1946:
	.dbline 4048
	cp R22,R20
	cpc R23,R21
	brlt L1945
X629:
	.dbline 4052
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4054
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4055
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
L1940:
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
	.dbline 4064
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
; {
	.dbline 4065
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4066
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4067
;  char *p = "Name";
	ldi R24,<L1953
	ldi R25,>L1953
	movw R10,R24
	.dbline 4069
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4071
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4072
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 4073
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4074
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4075
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4076
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4077
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4078
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4079
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4080
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1964
L1963:
	.dbline 4081
;  while (i < string_length){
	.dbline 4082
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
	.dbline 4083
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4084
; 	   }
L1964:
	.dbline 4081
	cp R22,R20
	cpc R23,R21
	brlt L1963
X630:
	.dbline 4085
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4086
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4087
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4088
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4090
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4091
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
L1952:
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
	.dbline 4111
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
	.dbline 4113
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	.dbline 4113
	clr R10
	clr R11
	.dbline 4113
	clr R20
	clr R21
	.dbline 4114
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4115
;  char *p = "SDI";
	ldi R24,<L1976
	ldi R25,>L1976
	movw R12,R24
	.dbline 4121
;  
;  int string_length_entries;
;  int value[P21_ENTRIES];
;  char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = strlen("SDI");
	ldi R16,<L1976
	ldi R17,>L1976
	xcall _strlen
	movw R22,R16
	.dbline 4123
;  
;  p_entries[0] = "Unlocked";
	ldi R24,<L1977
	ldi R25,>L1977
	std y+3,R25
	std y+2,R24
	.dbline 4124
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 4126
;  
;  p_entries[1] = "SD 525";
	ldi R24,<L1979
	ldi R25,>L1979
	std y+5,R25
	std y+4,R24
	.dbline 4127
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+23,R25
	std y+22,R24
	.dbline 4129
;  
;  p_entries[2] = "SD 625";
	ldi R24,<L1982
	ldi R25,>L1982
	std y+7,R25
	std y+6,R24
	.dbline 4130
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+25,R25
	std y+24,R24
	.dbline 4132
;  
;  p_entries[3] = "HD 1080i/50";
	ldi R24,<L1985
	ldi R25,>L1985
	std y+9,R25
	std y+8,R24
	.dbline 4133
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+27,R25
	std y+26,R24
	.dbline 4135
;  
;  p_entries[4] = "HD 1080i/60";
	ldi R24,<L1988
	ldi R25,>L1988
	std y+11,R25
	std y+10,R24
	.dbline 4136
;  value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	std y+29,R25
	std y+28,R24
	.dbline 4138
;  
;  p_entries[5] = "HD 1080i/59.94";
	ldi R24,<L1991
	ldi R25,>L1991
	std y+13,R25
	std y+12,R24
	.dbline 4139
;  value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	std y+31,R25
	std y+30,R24
	.dbline 4141
;  
;  p_entries[6] = "HD 720p/59.94";
	ldi R24,<L1994
	ldi R25,>L1994
	std y+15,R25
	std y+14,R24
	.dbline 4142
;  value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	std y+33,R25
	std y+32,R24
	.dbline 4144
;  
;  p_entries[7] = "HD 720p/60";
	ldi R24,<L1997
	ldi R25,>L1997
	std y+17,R25
	std y+16,R24
	.dbline 4145
;  value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	std y+35,R25
	std y+34,R24
	.dbline 4147
;  
;  p_entries[8] = "Locked";
	ldi R24,<L2000
	ldi R25,>L2000
	std y+19,R25
	std y+18,R24
	.dbline 4148
;  value[8] = 0x0800;
	ldi R24,2048
	ldi R25,8
	std y+37,R25
	std y+36,R24
	.dbline 4150
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4151
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4152
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4153
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4154
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4155
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4156
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4157
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4158
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4159
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4160
;  i = 0;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	xjmp L2012
L2011:
	.dbline 4161
;  while (i < string_length_parameter){
	.dbline 4162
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
	.dbline 4163
; 	   i++;
	ldd R24,y+38
	ldd R25,y+39
	adiw R24,1
	std y+39,R25
	std y+38,R24
	.dbline 4164
; 	   }
L2012:
	.dbline 4161
	ldd R0,y+38
	ldd R1,y+39
	cp R0,R22
	cpc R1,R23
	brlt L2011
X631:
	.dbline 4165
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4166
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 4167
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4168
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 4169
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4170
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4171
;  i = 0;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	xjmp L2023
L2022:
	.dbline 4172
;  while (j < P21_ENTRIES){
	.dbline 4173
;  	  WDR();
	wdr
	.dbline 4174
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
	.dbline 4175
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
	.dbline 4176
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
	.dbline 4177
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
	.dbline 4178
;  	  i = 0;
	clr R0
	clr R1
	std y+39,R1
	std y+38,R0
	xjmp L2026
L2025:
	.dbline 4179
; 	  while (i < string_length_entries){
	.dbline 4180
;  	   		WDR();
	wdr
	.dbline 4181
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
	.dbline 4182
; 	   		i++;
	ldd R24,y+38
	ldd R25,y+39
	adiw R24,1
	std y+39,R25
	std y+38,R24
	.dbline 4183
; 	   		}
L2026:
	.dbline 4179
	ldd R0,y+38
	ldd R1,y+39
	cp R0,R14
	cpc R1,R15
	brlt L2025
X632:
	.dbline 4184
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
	.dbline 4185
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4186
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4187
;  	  }
L2023:
	.dbline 4172
	movw R24,R10
	cpi R24,9
	ldi R30,0
	cpc R25,R30
	brge X634
	xjmp L2022
X634:
X633:
	.dbline 4189
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4190
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4192
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4193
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
L1975:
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
	.dbline 4207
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
	.dbline 4209
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 4209
	clr R10
	clr R11
	.dbline 4209
	clr R20
	clr R21
	.dbline 4210
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4211
;  char *p = "External AES Input 1";
	ldi R24,<L2035
	ldi R25,>L2035
	movw R12,R24
	.dbline 4216
;  
;  int string_length_entries;
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4218
;  
;  p_entries[0] = "Locked";
	ldi R24,<L2000
	ldi R25,>L2000
	std y+3,R25
	std y+2,R24
	.dbline 4220
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L2037
	ldi R25,>L2037
	std y+5,R25
	std y+4,R24
	.dbline 4222
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L2039
	ldi R25,>L2039
	std y+7,R25
	std y+6,R24
	.dbline 4224
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L2041
	ldi R25,>L2041
	std y+9,R25
	std y+8,R24
	.dbline 4227
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4228
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4229
;  *(Current_Message + 2) = 0x02;
	sts _Current_Message+2,R24
	.dbline 4230
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4231
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 4232
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4233
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4234
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4235
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4236
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4237
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2052
L2051:
	.dbline 4238
;  while (i < string_length_parameter){
	.dbline 4239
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
	.dbline 4240
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4241
; 	   }
L2052:
	.dbline 4238
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L2051
X635:
	.dbline 4242
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4243
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4244
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4245
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 4246
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4247
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4248
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2063
L2062:
	.dbline 4249
;  while (j < P22_ENTRIES){
	.dbline 4250
;  	  WDR();
	wdr
	.dbline 4251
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
	.dbline 4252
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
	.dbline 4253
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
	.dbline 4254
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
	.dbline 4255
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2066
L2065:
	.dbline 4256
; 	  while (i < string_length_entries){
	.dbline 4257
;  	   		WDR();
	wdr
	.dbline 4258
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
	.dbline 4259
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4260
; 	   		}
L2066:
	.dbline 4256
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L2065
X636:
	.dbline 4261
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
	.dbline 4262
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4263
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4264
;  	  }
L2063:
	.dbline 4249
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X638
	xjmp L2062
X638:
X637:
	.dbline 4266
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4267
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4269
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4270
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
L2034:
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
	.dbline 4284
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
	.dbline 4286
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 4286
	clr R10
	clr R11
	.dbline 4286
	clr R20
	clr R21
	.dbline 4287
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4288
;  char *p = "External AES Input 2";
	ldi R24,<L2075
	ldi R25,>L2075
	movw R12,R24
	.dbline 4293
;  
;  int string_length_entries;
;  char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4295
;  
;  p_entries[0] = "Locked";
	ldi R24,<L2000
	ldi R25,>L2000
	std y+3,R25
	std y+2,R24
	.dbline 4297
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L2037
	ldi R25,>L2037
	std y+5,R25
	std y+4,R24
	.dbline 4299
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L2039
	ldi R25,>L2039
	std y+7,R25
	std y+6,R24
	.dbline 4301
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L2041
	ldi R25,>L2041
	std y+9,R25
	std y+8,R24
	.dbline 4303
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4304
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4305
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 4306
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4307
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4308
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4309
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4310
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4311
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4312
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4313
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2089
L2088:
	.dbline 4314
;  while (i < string_length_parameter){
	.dbline 4315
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
	.dbline 4316
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4317
; 	   }
L2089:
	.dbline 4314
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L2088
X639:
	.dbline 4318
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4319
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4320
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4321
;  *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 4322
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4323
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4324
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2100
L2099:
	.dbline 4325
;  while (j < P23_ENTRIES){
	.dbline 4326
;  	  WDR();
	wdr
	.dbline 4327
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
	.dbline 4328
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
	.dbline 4329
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
	.dbline 4330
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
	.dbline 4331
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2103
L2102:
	.dbline 4332
; 	  while (i < string_length_entries){
	.dbline 4333
;  	   		WDR();
	wdr
	.dbline 4334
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
	.dbline 4335
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4336
; 	   		}
L2103:
	.dbline 4332
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L2102
X640:
	.dbline 4337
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
	.dbline 4338
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4339
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4340
;  	  }
L2100:
	.dbline 4325
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X642
	xjmp L2099
X642:
X641:
	.dbline 4342
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4343
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4345
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4346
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
L2074:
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
	.dbline 4359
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
	.dbline 4361
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 4361
	clr R10
	clr R11
	.dbline 4361
	clr R20
	clr R21
	.dbline 4362
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4363
;  char *p = "VANC";
	ldi R24,<L2112
	ldi R25,>L2112
	movw R12,R24
	.dbline 4369
;  
;  int string_length_entries;
;  int value[P2D_ENTRIES];
;  char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4371
;  
;  p_entries[0] = "Not Detected";
	ldi R24,<L2113
	ldi R25,>L2113
	std y+3,R25
	std y+2,R24
	.dbline 4372
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+7,R25
	std y+6,R24
	.dbline 4374
;  
;  p_entries[1] = "Detected";
	ldi R24,<L2115
	ldi R25,>L2115
	std y+5,R25
	std y+4,R24
	.dbline 4375
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+9,R25
	std y+8,R24
	.dbline 4377
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4378
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4379
;  *(Current_Message + 2) = 0x0D;
	ldi R24,13
	sts _Current_Message+2,R24
	.dbline 4380
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4381
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4382
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4383
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4384
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4385
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4386
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4387
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2127
L2126:
	.dbline 4388
;  while (i < string_length_parameter){
	.dbline 4389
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
	.dbline 4390
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4391
; 	   }
L2127:
	.dbline 4388
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L2126
X643:
	.dbline 4392
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4393
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 4394
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4395
;  *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4396
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4397
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4398
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2138
L2137:
	.dbline 4399
;  while (j < P23_ENTRIES){
	.dbline 4400
;  	  WDR();
	wdr
	.dbline 4401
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
	.dbline 4402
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
	.dbline 4403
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
	.dbline 4404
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
	.dbline 4405
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L2141
L2140:
	.dbline 4406
; 	  while (i < string_length_entries){
	.dbline 4407
;  	   		WDR();
	wdr
	.dbline 4408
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
	.dbline 4409
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 4410
; 	   		}
L2141:
	.dbline 4406
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L2140
X644:
	.dbline 4411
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
	.dbline 4412
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4413
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4414
;  	  }
L2138:
	.dbline 4399
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X646
	xjmp L2137
X646:
X645:
	.dbline 4416
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4417
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4419
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4420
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
L2111:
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
	.dbline 4429
; }
; /******************************************************************************
; const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x07, 0xff, 0,1};
; */
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
	.dbline 4431
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 4431
	.dbline 4431
	.dbline 4432
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 4433
;  char *p = "VANC Line Number";
	ldi R24,<L2150
	ldi R25,>L2150
	movw R14,R24
	.dbline 4440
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
	.dbline 4442
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 4443
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 4444
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4446
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4447
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4448
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 4449
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 4450
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4451
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4452
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4453
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4454
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4455
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4456
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L2161
L2160:
	.dbline 4457
;  while (i < string_length_parameter){
	.dbline 4458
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
	.dbline 4459
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 4460
; 	   }
L2161:
	.dbline 4457
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L2160
X647:
	.dbline 4461
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4462
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4463
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4464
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
	.dbline 4465
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4466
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
	.dbline 4467
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4468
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
	.dbline 4469
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4471
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4473
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4474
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
L2149:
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
	.dbline 4485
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
	.dbline 4486
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4487
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4488
;  char *p = "Embedded Audio";
	ldi R24,<L2186
	ldi R25,>L2186
	movw R10,R24
	.dbline 4490
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4492
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4493
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4494
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 4495
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4496
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4497
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4498
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4499
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4500
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4501
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2197
L2196:
	.dbline 4502
;  while (i < string_length){
	.dbline 4503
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
	.dbline 4504
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4505
; 	   }
L2197:
	.dbline 4502
	cp R22,R20
	cpc R23,R21
	brlt L2196
X648:
	.dbline 4506
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4507
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4508
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4509
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4511
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4512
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
L2185:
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
	.dbline 4520
; }
; /*****************************************************************************
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; */
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
; {
	.dbline 4521
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4522
;  char *p = "EEPP  ----  ----  ----";
	ldi R24,<L2209
	ldi R25,>L2209
	movw R10,R24
	.dbline 4524
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4526
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4527
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4528
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 4529
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2214
L2213:
	.dbline 4531
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4532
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
	.dbline 4533
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4534
; 	   }
L2214:
	.dbline 4531
	cp R22,R20
	cpc R23,R21
	brlt L2213
X649:
	.dbline 4535
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4537
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4538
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
L2208:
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
	.dbline 4574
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
	.dbline 4576
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	.dbline 4576
	clr R10
	clr R11
	.dbline 4576
	clr R20
	clr R21
	.dbline 4577
;  char version_number = 0;
	clr R14
	.dbline 4578
;  char *p = "Configuration";
	ldi R24,<L2221
	ldi R25,>L2221
	movw R12,R24
	.dbline 4583
;  
;  int string_length_entries;
;  char *p_entries[P210_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4585
;  
;  p_entries[0] = "5.1+2";
	ldi R24,<L2222
	ldi R25,>L2222
	std y+3,R25
	std y+2,R24
	.dbline 4587
;  
;  p_entries[1] = "5.1+1+1";
	ldi R24,<L2224
	ldi R25,>L2224
	std y+5,R25
	std y+4,R24
	.dbline 4589
;  
;  p_entries[2] = "4+4";
	ldi R24,<L2226
	ldi R25,>L2226
	std y+7,R25
	std y+6,R24
	.dbline 4591
;  
;  p_entries[3] = "4+2+2";
	ldi R24,<L2228
	ldi R25,>L2228
	std y+9,R25
	std y+8,R24
	.dbline 4593
;  
;  p_entries[4] = "4+2+1+1";
	ldi R24,<L2230
	ldi R25,>L2230
	std y+11,R25
	std y+10,R24
	.dbline 4595
;  
;  p_entries[5] = "4+4x1";
	ldi R24,<L2232
	ldi R25,>L2232
	std y+13,R25
	std y+12,R24
	.dbline 4597
;  
;  p_entries[6] = "4x2";
	ldi R24,<L2234
	ldi R25,>L2234
	std y+15,R25
	std y+14,R24
	.dbline 4599
;  
;  p_entries[7] = "3x2+2x1";
	ldi R24,<L2236
	ldi R25,>L2236
	std y+17,R25
	std y+16,R24
	.dbline 4601
;  
;  p_entries[8] = "2x2+4x2";
	ldi R24,<L2238
	ldi R25,>L2238
	std y+19,R25
	std y+18,R24
	.dbline 4603
;  
;  p_entries[9] = "2+5x1";
	ldi R24,<L2240
	ldi R25,>L2240
	std y+21,R25
	std y+20,R24
	.dbline 4605
;  
;  p_entries[10] = "8x1";
	ldi R24,<L2242
	ldi R25,>L2242
	std y+23,R25
	std y+22,R24
	.dbline 4607
;  
;  p_entries[11] = "5.1";
	ldi R24,<L2244
	ldi R25,>L2244
	std y+25,R25
	std y+24,R24
	.dbline 4609
;  
;  p_entries[12] = "4+2";
	ldi R24,<L2246
	ldi R25,>L2246
	std y+27,R25
	std y+26,R24
	.dbline 4611
;  
;  p_entries[13] = "4+2x1";
	ldi R24,<L2248
	ldi R25,>L2248
	std y+29,R25
	std y+28,R24
	.dbline 4613
;  
;  p_entries[14] = "3x2";
	ldi R24,<L2250
	ldi R25,>L2250
	std y+31,R25
	std y+30,R24
	.dbline 4615
;  
;  p_entries[15] = "2x2+2x1";
	ldi R24,<L2252
	ldi R25,>L2252
	std y+33,R25
	std y+32,R24
	.dbline 4617
;  
;  p_entries[16] = "2+4x1";
	ldi R24,<L2254
	ldi R25,>L2254
	std y+35,R25
	std y+34,R24
	.dbline 4619
;  
;  p_entries[17] = "5x1";
	ldi R24,<L2256
	ldi R25,>L2256
	std y+37,R25
	std y+36,R24
	.dbline 4621
;  
;  p_entries[18] = "4";
	ldi R24,<L2258
	ldi R25,>L2258
	std y+39,R25
	std y+38,R24
	.dbline 4623
;  
;  p_entries[19] = "2+2";
	ldi R24,<L2260
	ldi R25,>L2260
	std y+41,R25
	std y+40,R24
	.dbline 4625
;  
;  p_entries[20] = "2+2x1";
	ldi R24,<L2262
	ldi R25,>L2262
	std y+43,R25
	std y+42,R24
	.dbline 4627
;  
;  p_entries[21] = "4x1";
	ldi R24,<L2264
	ldi R25,>L2264
	std y+45,R25
	std y+44,R24
	.dbline 4629
;  
;  p_entries[22] = "7.1";
	ldi R24,<L2266
	ldi R25,>L2266
	std y+47,R25
	std y+46,R24
	.dbline 4631
;  
;  p_entries[23] = "7.1 Screen";
	ldi R24,<L2268
	ldi R25,>L2268
	std y+49,R25
	std y+48,R24
	.dbline 4633
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4634
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4635
;  *(Current_Message + 2) = 0x10;
	ldi R24,16
	sts _Current_Message+2,R24
	.dbline 4636
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4637
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4638
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4639
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4640
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4641
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 4642
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4643
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2279
L2278:
	.dbline 4644
;  while (i < string_length_parameter){
	.dbline 4645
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
	.dbline 4646
; 	   i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 4647
; 	   }
L2279:
	.dbline 4644
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R22
	cpc R1,R23
	brlt L2278
X650:
	.dbline 4648
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4649
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4650
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4651
;  *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,24
	std z+0,R24
	.dbline 4652
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4653
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4654
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2290
L2289:
	.dbline 4655
;  while (j < P210_ENTRIES){
	.dbline 4656
;  	  WDR();
	wdr
	.dbline 4657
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
	.dbline 4658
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
	.dbline 4659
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
	.dbline 4660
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
	.dbline 4661
;  	  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2293
L2292:
	.dbline 4662
; 	  while (i < string_length_entries){
	.dbline 4663
;  	   		WDR();
	wdr
	.dbline 4664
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
	.dbline 4665
; 	   		i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 4666
; 	   		}
L2293:
	.dbline 4662
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R14
	cpc R1,R15
	brlt L2292
X651:
	.dbline 4667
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
	.dbline 4668
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4669
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4670
;  	  }
L2290:
	.dbline 4655
	movw R24,R10
	cpi R24,24
	ldi R30,0
	cpc R25,R30
	brge X653
	xjmp L2289
X653:
X652:
	.dbline 4672
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4673
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4675
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4676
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
L2220:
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
	.dbline 4689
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
	.dbline 4691
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 4691
	clr R10
	clr R11
	.dbline 4691
	clr R20
	clr R21
	.dbline 4692
;  char version_number = 0;
	clr R14
	.dbline 4693
;  char *p = "Frame Rate";
	ldi R24,<L2302
	ldi R25,>L2302
	movw R12,R24
	.dbline 4698
;  
;  int string_length_entries;
;  char *p_entries[P214_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4700
;  
;  p_entries[0] = "29.97";
	ldi R24,<L2303
	ldi R25,>L2303
	std y+3,R25
	std y+2,R24
	.dbline 4702
;  
;  p_entries[1] = "30";
	ldi R24,<L2305
	ldi R25,>L2305
	std y+5,R25
	std y+4,R24
	.dbline 4704
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4705
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4706
;  *(Current_Message + 2) = 0x14;
	ldi R24,20
	sts _Current_Message+2,R24
	.dbline 4707
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4708
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4709
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4710
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4711
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4712
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 4713
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4714
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2316
L2315:
	.dbline 4715
;  while (i < string_length_parameter){
	.dbline 4716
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
	.dbline 4717
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4718
; 	   }
L2316:
	.dbline 4715
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R22
	cpc R1,R23
	brlt L2315
X654:
	.dbline 4719
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4720
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4721
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4722
;  *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4723
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4724
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4725
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2327
L2326:
	.dbline 4726
;  while (j < P214_ENTRIES){
	.dbline 4727
;  	  WDR();
	wdr
	.dbline 4728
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
	.dbline 4729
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
	.dbline 4730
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
	.dbline 4731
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
	.dbline 4732
;  	  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2330
L2329:
	.dbline 4733
; 	  while (i < string_length_entries){
	.dbline 4734
;  	   		WDR();
	wdr
	.dbline 4735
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
	.dbline 4736
; 	   		i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4737
; 	   		}
L2330:
	.dbline 4733
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R14
	cpc R1,R15
	brlt L2329
X655:
	.dbline 4738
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
	.dbline 4739
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4740
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4741
;  	  }
L2327:
	.dbline 4726
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X657
	xjmp L2326
X657:
X656:
	.dbline 4743
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4744
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4746
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4747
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
L2301:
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
	.dbline 4759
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
	.dbline 4761
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 4761
	.dbline 4761
	.dbline 4762
;  char version_number = 2;
	ldi R24,2
	std y+8,R24
	.dbline 4763
;  char *p = "Revision id";
	ldi R24,<L2339
	ldi R25,>L2339
	movw R14,R24
	.dbline 4768
;  
;  char *p_entries[P215_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4770
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 4771
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 4772
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4774
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4775
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4776
;  *(Current_Message + 2) = 0x15;
	ldi R24,21
	sts _Current_Message+2,R24
	.dbline 4777
;  *(Current_Message + 4) = version_number;
	ldd R0,y+8
	sts _Current_Message+4,R0
	.dbline 4778
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4779
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4780
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4781
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4782
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4783
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4784
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2350
L2349:
	.dbline 4785
;  while (i < string_length_parameter){
	.dbline 4786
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
	.dbline 4787
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4788
; 	   }
L2350:
	.dbline 4785
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R20
	cpc R1,R21
	brlt L2349
X658:
	.dbline 4789
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4790
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4791
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4792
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
	.dbline 4793
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4794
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
	.dbline 4795
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4796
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
	.dbline 4797
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4799
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4801
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4802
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
L2338:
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
	.dbline 4814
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
	.dbline 4816
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 4816
	.dbline 4816
	.dbline 4817
;  char version_number = 2;
	ldi R24,2
	std y+8,R24
	.dbline 4818
;  char *p = "Originator id";
	ldi R24,<L2375
	ldi R25,>L2375
	movw R14,R24
	.dbline 4823
;  
;  char *p_entries[P216_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4825
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 4826
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 4827
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4829
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4830
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4831
;  *(Current_Message + 2) = 0x16;
	ldi R24,22
	sts _Current_Message+2,R24
	.dbline 4832
;  *(Current_Message + 4) = version_number;
	ldd R0,y+8
	sts _Current_Message+4,R0
	.dbline 4833
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4834
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4835
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4836
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4837
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 4838
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4839
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L2386
L2385:
	.dbline 4840
;  while (i < string_length_parameter){
	.dbline 4841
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
	.dbline 4842
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 4843
; 	   }
L2386:
	.dbline 4840
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R20
	cpc R1,R21
	brlt L2385
X659:
	.dbline 4844
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4845
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4846
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4847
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
	.dbline 4848
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4849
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
	.dbline 4850
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4851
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
	.dbline 4852
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4854
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4856
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4857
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
L2374:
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
	.dbline 4866
; }
; /***********************************************************************************
; // Product ID 
; const char Parameter51_Message[] = {0x00, 0x05, 0x1, 18, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL, NULL_CONSTRAINT, 0};
; */
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_51(void)
; {
	.dbline 4867
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4868
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4869
;  char *p = "Raw Data";
	ldi R24,<L2411
	ldi R25,>L2411
	movw R10,R24
	.dbline 4871
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4873
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4874
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4875
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4876
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4877
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4878
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4879
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4880
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4881
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4882
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2422
L2421:
	.dbline 4883
;  while (i < string_length){
	.dbline 4884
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
	.dbline 4885
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4886
; 	   }
L2422:
	.dbline 4883
	cp R22,R20
	cpc R23,R21
	brlt L2421
X660:
	.dbline 4887
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4888
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4889
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4890
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4892
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4893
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
L2410:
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
	.dbline 4902
; }
; /***************************************************************************************
; // Product ID 
; const char Parameter52_Message[] = {0x00, 0x05, 0x2, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
; */
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52(void)
; {
	.dbline 4903
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4904
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4905
;  char *p = "Dolby AC-3";
	ldi R24,<L2434
	ldi R25,>L2434
	movw R10,R24
	.dbline 4907
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4909
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4910
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4911
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4912
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4913
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4914
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4915
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4916
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4917
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 4918
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2445
L2444:
	.dbline 4919
;  while (i < string_length){
	.dbline 4920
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
	.dbline 4921
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4922
; 	   }
L2445:
	.dbline 4919
	cp R22,R20
	cpc R23,R21
	brlt L2444
X661:
	.dbline 4923
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4924
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4925
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4926
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4928
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4929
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
L2433:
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
	.dbline 4935
; }
; /******************************************************************************
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
; {
	.dbline 4936
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4937
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4938
;  char *p = "Dolby AC-3";
	ldi R24,<L2434
	ldi R25,>L2434
	movw R10,R24
	.dbline 4940
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4942
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4943
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4944
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4945
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4946
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4947
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4948
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4949
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4950
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 4951
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2467
L2466:
	.dbline 4952
;  while (i < string_length){
	.dbline 4953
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
	.dbline 4954
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4955
; 	   }
L2467:
	.dbline 4952
	cp R22,R20
	cpc R23,R21
	brlt L2466
X662:
	.dbline 4956
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4957
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4958
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4959
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4961
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4962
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
L2456:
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
	.dbline 4971
; }
; /******************************************************************************
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
; */
; #define P53_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_53(void)
; {
	.dbline 4972
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4973
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4974
;  char *p = "Dolby E";
	ldi R24,<L2479
	ldi R25,>L2479
	movw R10,R24
	.dbline 4976
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4978
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4979
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4980
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 4981
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4982
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4983
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4984
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4985
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4986
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4987
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2490
L2489:
	.dbline 4988
;  while (i < string_length){
	.dbline 4989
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
	.dbline 4990
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4991
; 	   }
L2490:
	.dbline 4988
	cp R22,R20
	cpc R23,R21
	brlt L2489
X663:
	.dbline 4992
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4993
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4994
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4995
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4997
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4998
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
L2478:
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
	.dbline 5007
; }
; /**************************************************************************
; // Product ID 
; const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P54_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_54(void)
; {
	.dbline 5008
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5009
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5010
;  char *p = "PGM 1";
	ldi R24,<L2502
	ldi R25,>L2502
	movw R10,R24
	.dbline 5012
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5014
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5015
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5016
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 5017
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5018
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5019
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5020
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5021
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5022
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5023
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2513
L2512:
	.dbline 5024
;  while (i < string_length){
	.dbline 5025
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
	.dbline 5026
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5027
; 	   }
L2513:
	.dbline 5024
	cp R22,R20
	cpc R23,R21
	brlt L2512
X664:
	.dbline 5028
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5029
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5030
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5031
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5033
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5034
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
L2501:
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
	.dbline 5043
; }
; /******************************************************************************
; // Product ID 
; const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P55_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_55(void)
; {
	.dbline 5044
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5045
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5046
;  char *p = "PGM 2";
	ldi R24,<L2525
	ldi R25,>L2525
	movw R10,R24
	.dbline 5048
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5050
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5051
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5052
;  *(Current_Message + 2) = 0x05;
	sts _Current_Message+2,R24
	.dbline 5053
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5054
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5055
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5056
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5057
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5058
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 5059
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2536
L2535:
	.dbline 5060
;  while (i < string_length){
	.dbline 5061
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
	.dbline 5062
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5063
; 	   }
L2536:
	.dbline 5060
	cp R22,R20
	cpc R23,R21
	brlt L2535
X665:
	.dbline 5064
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5065
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5066
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5067
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5069
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5070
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
L2524:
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
	.dbline 5079
; }
; /*****************************************************************************
; // Product ID 
; const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P56_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_56(void)
; {
	.dbline 5080
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5081
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5082
;  char *p = "Dolby E";
	ldi R24,<L2479
	ldi R25,>L2479
	movw R10,R24
	.dbline 5084
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5086
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5087
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5088
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 5089
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5090
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 5091
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5092
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5093
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5094
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 5095
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2558
L2557:
	.dbline 5096
;  while (i < string_length){
	.dbline 5097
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
	.dbline 5098
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5099
; 	   }
L2558:
	.dbline 5096
	cp R22,R20
	cpc R23,R21
	brlt L2557
X666:
	.dbline 5100
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5101
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5102
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5103
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5105
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5106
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
L2547:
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
	.dbline 5115
; }
; /******************************************************************************
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; */
; #define P57_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_57(void)
; {
	.dbline 5116
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5117
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5118
;  char *p = "Dolby E";
	ldi R24,<L2479
	ldi R25,>L2479
	movw R10,R24
	.dbline 5120
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5122
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5123
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5124
;  *(Current_Message + 2) = 0x07;
	ldi R24,7
	sts _Current_Message+2,R24
	.dbline 5125
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5126
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 5127
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5128
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5129
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5130
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 5131
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2580
L2579:
	.dbline 5132
;  while (i < string_length){
	.dbline 5133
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
	.dbline 5134
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5135
; 	   }
L2580:
	.dbline 5132
	cp R22,R20
	cpc R23,R21
	brlt L2579
X667:
	.dbline 5136
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5137
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5138
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5139
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5141
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5142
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
L2569:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61_71 _MESSAGE_CREATOR_PARAMETER_61_71 fV
;      p_entries -> y+2
; string_length_entries -> <dead>
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> R12
;              p -> R10,R11
; string_length_parameter -> R20,R21
;              i -> R22,R23
;           OID2 -> y+40
;           OID1 -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_61_71::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R14,R16
	sbiw R28,30
	.dbline -1
	.dbline 5223
; }
; /*********************************************************************************
; #define P61_ENTRIES 16
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = " ";
;   
;  int string_length_entries;
;  char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
;  
;  p_entries[0] = "datarate";
;  p_entries[1] = "acmod";
;  p_entries[2] = "clev";
;  p_entries[3] = "slev";
;  p_entries[4] = "dsurmod";
;  p_entries[5] = "lfeon";
;  p_entries[6] = "dialnorm";
;  p_entries[7] = "mixlevel";
;  p_entries[8] = "roomtype";
;  p_entries[9] = "copyright";
;  p_entries[10] = "Ext. Bitstream";
;  p_entries[11] = "Pref. Downmix";
;  p_entries[12] = "LoRo C MixLevel";
;  p_entries[13] = "LoRo S MixLevel";
;  p_entries[14] = "LtRt C MixLevel";
;  p_entries[15] = "LtRt S MixLevel";
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
;  *(Current_Message + 6) = P61_ENTRIES*2;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_ARRAY_HEADER_VERTICAL;
;  *(Current_Message + 10) = string_length_parameter + 1;
;  i = 0;
;  while (i < string_length_parameter){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length_parameter) = NULL;
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
;  *(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
;  offset = string_length_parameter + 3 + 11;
;  running_total = 1;
;  i = 0;
;  while (j < P61_ENTRIES){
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
; /*********************************************************************************/
; #define P61_ENTRIES 14
; void MESSAGE_CREATOR_PARAMETER_61_71(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5225
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5225
	.dbline 5225
	.dbline 5226
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5227
;  char *p = " ";
	ldi R24,<L2592
	ldi R25,>L2592
	movw R10,R24
	.dbline 5232
;   
;  int string_length_entries;
;  char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5234
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5235
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 5236
;  *(Current_Message + 2) = OID2;
	ldd R0,y+40
	sts _Current_Message+2,R0
	.dbline 5237
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5238
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5239
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,28
	sts _Current_Message+6,R24
	.dbline 5240
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5241
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5242
;  *(Current_Message + 9) = WIDGET_ARRAY_HEADER_VERTICAL;
	ldi R24,15
	sts _Current_Message+9,R24
	.dbline 5243
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5245
; 
;  i = 0;
	clr R22
	clr R23
	xjmp L2603
L2602:
	.dbline 5246
;  while (i < string_length_parameter){
	.dbline 5247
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
	.dbline 5248
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5249
; 	   }
L2603:
	.dbline 5246
	cp R22,R20
	cpc R23,R21
	brlt L2602
X668:
	.dbline 5250
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5251
;  *(Current_Message + 11 + string_length_parameter + 1) = EXTERNAL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 5252
;  *(Current_Message + 11 + string_length_parameter + 2) = 2;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5253
;  *(Current_Message + 11 + string_length_parameter + 3) = 0x08;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 5254
;  *(Current_Message + 11 + string_length_parameter + 4) = 0x01;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 5256
;  
;  *(Current_Message + 3) = *(Current_Message + 10) + 11;
	lds R24,_Current_Message+10
	subi R24,245    ; addi 11
	sts _Current_Message+3,R24
	.dbline 5258
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5259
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
L2591:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym l p_entries 2 A[28:14]pc
	.dbsym l string_length_entries 3 I
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length_parameter 20 I
	.dbsym r i 22 I
	.dbsym l OID2 40 c
	.dbsym r OID1 14 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5263
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_61_71_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5265
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5265
	clr R20
	clr R21
	.dbline 5265
	.dbline 5266
;  char version_number = 2;
	.dbline 5267
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5270
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5272
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5273
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5274
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5275
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5276
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5277
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5278
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5279
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5280
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5281
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5282
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5283
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5284
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5285
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5289
;  //value[14] = 14;
;  //value[15] = 15;
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5290
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5291
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5292
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5293
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5294
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5295
;  i = 0;
	clr R12
	clr R13
	xjmp L2638
L2637:
	.dbline 5296
;  while (j < P61_ENTRIES){
	.dbline 5298
;  	  
; 	  WDR();
	wdr
	.dbline 5299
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
	.dbline 5300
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
	.dbline 5301
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5302
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5303
; 	  }
L2638:
	.dbline 5296
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X670
	xjmp L2637
X670:
X669:
	.dbline 5305
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5306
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
L2619:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_62_72 _MESSAGE_CREATOR_PARAMETER_62_72 fV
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
_MESSAGE_CREATOR_PARAMETER_62_72::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 5312
; }
; 
; /********************************************************************************/
; #define P62_ENTRIES P61_ENTRIES*1
; void MESSAGE_CREATOR_PARAMETER_62_72(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5314
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5314
	.dbline 5314
	.dbline 5315
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5316
;  char *p = "PGM 1";
	ldi R24,<L2502
	ldi R25,>L2502
	movw R10,R24
	.dbline 5318
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5320
;  
;  *(p + 4) = 0x30+(OID2-1);
	ldd R24,y+12
	subi R24,1
	subi R24,208    ; addi 48
	movw R30,R10
	std z+4,R24
	.dbline 5322
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5323
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 5324
;  *(Current_Message + 2) = OID2;
	ldd R0,y+12
	sts _Current_Message+2,R0
	.dbline 5325
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5326
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5327
;  *(Current_Message + 6) = P62_ENTRIES*2;
	ldi R24,28
	sts _Current_Message+6,R24
	.dbline 5328
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5329
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5330
;  *(Current_Message + 9) = WIDGET_TEXTBOX;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 5331
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5333
; 
;  i = 0;
	clr R22
	clr R23
	xjmp L2652
L2651:
	.dbline 5334
;  while (i < string_length_parameter){
	.dbline 5335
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
	.dbline 5336
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5337
; 	   }
L2652:
	.dbline 5334
	cp R22,R20
	cpc R23,R21
	brlt L2651
X671:
	.dbline 5338
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5339
;  *(Current_Message + 11 + string_length_parameter + 1) = EXTERNAL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 5340
;  *(Current_Message + 11 + string_length_parameter + 2) = 2;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5341
;  *(Current_Message + 11 + string_length_parameter + 3) = 0x08;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 5342
;  *(Current_Message + 11 + string_length_parameter + 4) = 0x00;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5344
;  
;  *(Current_Message + 3) = *(Current_Message + 10) + 11;
	lds R24,_Current_Message+10
	subi R24,245    ; addi 11
	sts _Current_Message+3,R24
	.dbline 5346
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5347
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
L2641:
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5352
; }
; 
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_62_72_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5354
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5354
	clr R20
	clr R21
	.dbline 5354
	.dbline 5355
;  char version_number = 2;
	.dbline 5356
;  char *p = "PGM 1";
	ldi R24,<L2502
	ldi R25,>L2502
	.dbline 5360
;  
;  int value[P62_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5362
;  
;  value[0] = 0x0101;
	ldi R24,257
	ldi R25,1
	std y+3,R25
	std y+2,R24
	.dbline 5363
;  value[1] = 0x0201;
	ldi R25,2
	std y+5,R25
	std y+4,R24
	.dbline 5364
;  value[2] = 0x0202;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5365
;  value[3] = 0x0102;
	ldi R25,1
	std y+9,R25
	std y+8,R24
	.dbline 5366
;  value[4] = 4;
	ldi R24,4
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 5367
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5368
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5369
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5370
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5371
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5372
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5373
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5374
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5375
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5380
;  //value[14] = 14;
;  //value[15] = 15;
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5381
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5382
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5383
;  *(Current_Message + 3) = P62_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5384
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5385
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5386
;  i = 0;
	clr R12
	clr R13
	xjmp L2686
L2685:
	.dbline 5387
;  while (j < P62_ENTRIES){
	.dbline 5389
;  	  
; 	  WDR();
	wdr
	.dbline 5390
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
	.dbline 5391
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
	.dbline 5392
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5393
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5394
; 	  }
L2686:
	.dbline 5387
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X673
	xjmp L2685
X673:
X672:
	.dbline 5396
; 	   
;  Current_Message_Parameter.length = (P62_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5397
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
L2668:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5403
; }
; #define P63_ENTRIES P61_ENTRIES*1
; 
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_63_73_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5405
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5405
	clr R20
	clr R21
	.dbline 5405
	.dbline 5406
;  char version_number = 2;
	.dbline 5407
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5411
;  
;  int value[P63_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5413
;  
;  value[0] = 1;
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	.dbline 5414
;  value[1] = 1;
	std y+5,R25
	std y+4,R24
	.dbline 5415
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5416
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5417
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5418
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5419
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5420
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5421
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5422
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5423
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5424
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5425
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5426
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5430
;  //value[14] = 14;
;  //value[15] = 15;
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5431
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5432
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5433
;  *(Current_Message + 3) = P63_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5434
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5435
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5436
;  i = 0;
	clr R12
	clr R13
	xjmp L2707
L2706:
	.dbline 5437
;  while (j < P63_ENTRIES){
	.dbline 5439
;  	  
; 	  WDR();
	wdr
	.dbline 5440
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
	.dbline 5441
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
	.dbline 5442
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5443
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5444
; 	  }
L2707:
	.dbline 5437
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X675
	xjmp L2706
X675:
X674:
	.dbline 5446
; 	   
;  Current_Message_Parameter.length = (P63_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5447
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
L2689:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5452
; }
; #define P64_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_64_74_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5454
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5454
	clr R20
	clr R21
	.dbline 5454
	.dbline 5455
;  char version_number = 2;
	.dbline 5456
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5460
;  
;  int value[P64_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5462
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5463
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5464
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5465
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5466
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5467
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5468
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5469
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5470
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5471
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5472
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5473
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5474
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5475
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5476
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5477
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5479
;   
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5480
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5481
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5482
;  *(Current_Message + 3) = P64_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5483
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5484
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5485
;  i = 0;
	clr R12
	clr R13
	xjmp L2730
L2729:
	.dbline 5486
;  while (j < P64_ENTRIES){
	.dbline 5488
;  	  
; 	  WDR();
	wdr
	.dbline 5489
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
	.dbline 5490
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
	.dbline 5491
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5492
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5493
; 	  }
L2730:
	.dbline 5486
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X677
	xjmp L2729
X677:
X676:
	.dbline 5495
; 	   
;  Current_Message_Parameter.length = (P64_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5496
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
L2710:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5501
; }
; #define P65_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_65_75_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5503
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5503
	clr R20
	clr R21
	.dbline 5503
	.dbline 5504
;  char version_number = 2;
	.dbline 5505
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5509
;  
;  int value[P65_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5511
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5512
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5513
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5514
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5515
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5516
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5517
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5518
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5519
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5520
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5521
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5522
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5523
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5524
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5525
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5526
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5528
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5529
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5530
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5531
;  *(Current_Message + 3) = P65_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5532
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5533
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5534
;  i = 0;
	clr R12
	clr R13
	xjmp L2753
L2752:
	.dbline 5535
;  while (j < P65_ENTRIES){
	.dbline 5537
;  	  
; 	  WDR();
	wdr
	.dbline 5538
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
	.dbline 5539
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
	.dbline 5540
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5541
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5542
; 	  }
L2753:
	.dbline 5535
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X679
	xjmp L2752
X679:
X678:
	.dbline 5544
; 	   
;  Current_Message_Parameter.length = (P65_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5545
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
L2733:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5550
; }
; #define P66_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_66_76_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5552
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5552
	clr R20
	clr R21
	.dbline 5552
	.dbline 5553
;  char version_number = 2;
	.dbline 5554
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5558
;  
;  int value[P66_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5560
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5561
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5562
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5563
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5564
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5565
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5566
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5567
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5568
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5569
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5570
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5571
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5572
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5573
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5574
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5575
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5577
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5578
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5579
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5580
;  *(Current_Message + 3) = P66_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5581
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5582
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5583
;  i = 0;
	clr R12
	clr R13
	xjmp L2776
L2775:
	.dbline 5584
;  while (j < P66_ENTRIES){
	.dbline 5586
;  	  
; 	  WDR();
	wdr
	.dbline 5587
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
	.dbline 5588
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
	.dbline 5589
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5590
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5591
; 	  }
L2776:
	.dbline 5584
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X681
	xjmp L2775
X681:
X680:
	.dbline 5593
; 	   
;  Current_Message_Parameter.length = (P66_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5594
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
L2756:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5599
; }
; #define P67_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_67_77_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5601
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5601
	clr R20
	clr R21
	.dbline 5601
	.dbline 5602
;  char version_number = 2;
	.dbline 5603
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5607
;  
;  int value[P67_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5609
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5610
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5611
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5612
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5613
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5614
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5615
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5616
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5617
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5618
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5619
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5620
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5621
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5622
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5623
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5624
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5626
;   
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5627
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5628
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5629
;  *(Current_Message + 3) = P67_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5630
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5631
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5632
;  i = 0;
	clr R12
	clr R13
	xjmp L2799
L2798:
	.dbline 5633
;  while (j < P67_ENTRIES){
	.dbline 5635
;  	  
; 	  WDR();
	wdr
	.dbline 5636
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
	.dbline 5637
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
	.dbline 5638
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5639
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5640
; 	  }
L2799:
	.dbline 5633
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X683
	xjmp L2798
X683:
X682:
	.dbline 5642
; 	   
;  Current_Message_Parameter.length = (P67_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5643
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
L2779:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5648
; }
; #define P68_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_68_78_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5650
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5650
	clr R20
	clr R21
	.dbline 5650
	.dbline 5651
;  char version_number = 2;
	.dbline 5652
;  char *p = "Channel";
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5656
;  
;  int value[P68_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5658
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5659
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5660
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5661
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5662
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5663
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5664
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5665
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5666
;  value[8] = 8;
	ldi R24,8
	std y+19,R25
	std y+18,R24
	.dbline 5667
;  value[9] = 9;
	ldi R24,9
	std y+21,R25
	std y+20,R24
	.dbline 5668
;  value[10] = 10;
	ldi R24,10
	std y+23,R25
	std y+22,R24
	.dbline 5669
;  value[11] = 11;
	ldi R24,11
	std y+25,R25
	std y+24,R24
	.dbline 5670
;  value[12] = 12;
	ldi R24,12
	std y+27,R25
	std y+26,R24
	.dbline 5671
;  value[13] = 13;
	ldi R24,13
	std y+29,R25
	std y+28,R24
	.dbline 5672
;  value[14] = 14;
	ldi R24,14
	std y+31,R25
	std y+30,R24
	.dbline 5673
;  value[15] = 15;
	ldi R24,15
	std y+33,R25
	std y+32,R24
	.dbline 5675
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5676
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5677
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5678
;  *(Current_Message + 3) = P68_ENTRIES;
	ldi R24,14
	sts _Current_Message+3,R24
	.dbline 5679
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5680
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5681
;  i = 0;
	clr R12
	clr R13
	xjmp L2822
L2821:
	.dbline 5682
;  while (j < P68_ENTRIES){
	.dbline 5684
;  	  
; 	  WDR();
	wdr
	.dbline 5685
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
	.dbline 5686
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
	.dbline 5687
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5688
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5689
; 	  }
L2822:
	.dbline 5682
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brlt L2821
X684:
	.dbline 5691
; 	   
;  Current_Message_Parameter.length = (P68_ENTRIES*2) +4;
	ldi R24,32
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5692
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
L2802:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym l value 2 A[28:14]I
	.dbsym r offset 10 I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,30
	.dbline -1
	.dbline 5697
; }
; #define P69_ENTRIES P61_ENTRIES*1
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_69_79_RESPONSE(unsigned char OID1, unsigned char OID2)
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
	ldi R24,<L2620
	ldi R25,>L2620
	.dbline 5705
;  
;  int value[P69_ENTRIES];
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
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 5726
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5727
;  *(Current_Message + 3) = P69_ENTRIES;
	ldi R24,14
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
	xjmp L2845
L2844:
	.dbline 5731
;  while (j < P69_ENTRIES){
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
L2845:
	.dbline 5731
	cpi R20,14
	ldi R30,0
	cpc R21,R30
	brge X686
	xjmp L2844
X686:
X685:
	.dbline 5740
; 	   
;  Current_Message_Parameter.length = (P69_ENTRIES*2) +4;
	ldi R24,32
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
L2825:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[28:14]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 40 c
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
	.dbline 6317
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
	.dbline 6318
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6319
;  char *p = "Card Info";
	ldi R24,<L2849
	ldi R25,>L2849
	movw R10,R24
	.dbline 6321
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6323
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6324
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6325
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6326
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2854
L2853:
	.dbline 6328
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6329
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
	.dbline 6330
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6331
; 	   }
L2854:
	.dbline 6328
	cp R22,R20
	cpc R23,R21
	brlt L2853
X687:
	.dbline 6332
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6334
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6335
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
L2848:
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
	.dbline 6341
;  
; }
; /******************************************************************************						
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 6342
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6343
;  char *p = "Input Signal";
	ldi R24,<L2861
	ldi R25,>L2861
	movw R10,R24
	.dbline 6345
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6347
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6348
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6349
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 6350
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2866
L2865:
	.dbline 6352
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6353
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
	.dbline 6354
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6355
; 	   }
L2866:
	.dbline 6352
	cp R22,R20
	cpc R23,R21
	brlt L2865
X688:
	.dbline 6356
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6358
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6359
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
L2860:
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
	.dbline 6365
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 6366
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6367
;  char *p = "Metadata";
	ldi R24,<L2873
	ldi R25,>L2873
	movw R10,R24
	.dbline 6369
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6371
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6372
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6373
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 6374
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2878
L2877:
	.dbline 6376
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6377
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
	.dbline 6378
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6379
; 	   }
L2878:
	.dbline 6376
	cp R22,R20
	cpc R23,R21
	brlt L2877
X689:
	.dbline 6380
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6382
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6383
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
L2872:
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
	.dbline 6388
; }
; /******************************************************************************
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};*/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 6389
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6390
;  char *p = "Status";
	ldi R24,<L2885
	ldi R25,>L2885
	movw R10,R24
	.dbline 6392
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6394
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6395
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6396
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6397
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2890
L2889:
	.dbline 6399
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6400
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
	.dbline 6401
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6402
; 	   }
L2890:
	.dbline 6399
	cp R22,R20
	cpc R23,R21
	brlt L2889
X690:
	.dbline 6403
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6405
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6406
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
L2884:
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
	.dbline 6411
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 6412
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6413
;  char *p = "Control";
	ldi R24,<L2897
	ldi R25,>L2897
	movw R10,R24
	.dbline 6415
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6417
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6418
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 6419
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6420
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2902
L2901:
	.dbline 6422
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6423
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
	.dbline 6424
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6425
; 	   }
L2902:
	.dbline 6422
	cp R22,R20
	cpc R23,R21
	brlt L2901
X691:
	.dbline 6426
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6428
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6429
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
L2896:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_80 _MESSAGE_CREATOR_PARAMETER_80 fV
; version_number -> R10
; string_length_parameter -> R12,R13
;        objtype -> R10,R11
;              p -> R14,R15
;          value -> y+42
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R10,R11
;              j -> R22,R23
;  running_total -> R20,R21
;              i -> y+82
;   fragment_LSB -> y+100
;   fragment_MSB -> y+98
;           OID2 -> y+96
;           OID1 -> y+94
	.even
_MESSAGE_CREATOR_PARAMETER_80::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,63
	sbiw R28,21  ; offset = 84
	.dbline -1
	.dbline 6569
; }
; /******************************************************************************
; #define P41_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_41(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Raw Data 1";
;  
;  //int string_length_entries[P41_ENTRIES];
;  //int value[P41_ENTRIES];
;  //char *p_entries[P41_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x04;
;  *(Current_Message + 2) = 0x01;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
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
; #define P42_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_42(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Raw Data 2";
;  
;  //int string_length_entries[P42_ENTRIES];
;  //int value[P42_ENTRIES];
;  //char *p_entries[P42_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x04;
;  *(Current_Message + 2) = 0x02;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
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
; #define P43_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_43(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Raw Data 3";
;  
;  int string_length_entries[P43_ENTRIES];
;  int value[P43_ENTRIES];
;  char *p_entries[P43_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x04;
;  *(Current_Message + 2) = 0x03;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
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
; /*******************************************************************************/
; #define P80_ENTRIES 	20
; #define NO_OF_ENTRIES	20
; #define NO_OF_FRAGMENTS	3
; /*******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_80(unsigned char OID1, unsigned char OID2, unsigned char fragment_MSB, unsigned char fragment_LSB)
; {
	.dbline 6571
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	std z+1,R1
	std z+0,R0
	.dbline 6571
	clr R22
	clr R23
	.dbline 6571
	clr R20
	clr R21
	.dbline 6572
;  char version_number = 2;
	.dbline 6573
;  char *p = "PGM 1";
	ldi R24,<L2502
	ldi R25,>L2502
	movw R14,R24
	.dbline 6578
;  
;  int string_length_entries;
;  char *p_entries[P80_ENTRIES];
;  int value[P80_ENTRIES];
;  int objtype = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6580
;  
;  string_length_parameter = strlen(p);
	movw R16,R14
	xcall _strlen
	movw R12,R16
	.dbline 6582
;  
;  /*else*/ if (fragment_LSB == 0){
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	ldd R0,z+0
	tst R0
	breq X699
	xjmp L2909
X699:
X692:
	.dbline 6582
	.dbline 6583
;  p_entries[0] = "CM";
	ldi R24,<L2911
	ldi R25,>L2911
	std y+3,R25
	std y+2,R24
	.dbline 6584
;  value[0] = 0x0201;
	ldi R24,513
	ldi R25,2
	std y+43,R25
	std y+42,R24
	.dbline 6585
;  p_entries[1] = "ME";
	ldi R24,<L2913
	ldi R25,>L2913
	std y+5,R25
	std y+4,R24
	.dbline 6586
;  value[1] = 0x0202;
	ldi R24,514
	ldi R25,2
	std y+45,R25
	std y+44,R24
	.dbline 6587
;  p_entries[2] = "VI";
	ldi R24,<L2916
	ldi R25,>L2916
	std y+7,R25
	std y+6,R24
	.dbline 6588
;  value[2] = 0x0203;
	ldi R24,515
	ldi R25,2
	std y+47,R25
	std y+46,R24
	.dbline 6589
;  p_entries[3] = "HI";
	ldi R24,<L2919
	ldi R25,>L2919
	std y+9,R25
	std y+8,R24
	.dbline 6590
;  value[3] = 0x0204;
	ldi R24,516
	ldi R25,2
	std y+49,R25
	std y+48,R24
	.dbline 6591
;  p_entries[4] = "D";
	ldi R24,<L2922
	ldi R25,>L2922
	std y+11,R25
	std y+10,R24
	.dbline 6592
;  value[4] = 0x0205;
	ldi R24,517
	ldi R25,2
	std y+51,R25
	std y+50,R24
	.dbline 6593
;  p_entries[5] = "C";
	ldi R24,<L2925
	ldi R25,>L2925
	std y+13,R25
	std y+12,R24
	.dbline 6594
;  value[5] = 0x0206;
	ldi R24,518
	ldi R25,2
	std y+53,R25
	std y+52,R24
	.dbline 6595
;  p_entries[6] = "E";
	ldi R24,<L2928
	ldi R25,>L2928
	std y+15,R25
	std y+14,R24
	.dbline 6596
;  value[6] = 0x0207;
	ldi R24,519
	ldi R25,2
	std y+55,R25
	std y+54,R24
	.dbline 6597
;  p_entries[7] = "VO";
	ldi R24,<L2931
	ldi R25,>L2931
	std y+17,R25
	std y+16,R24
	.dbline 6598
;  value[7] = 0x0208;
	ldi R24,520
	ldi R25,2
	std y+57,R25
	std y+56,R24
	.dbline 6599
;  p_entries[8] = "Karaoke";
	ldi R24,<L2934
	ldi R25,>L2934
	std y+19,R25
	std y+18,R24
	.dbline 6600
;  value[8] = 0x0209;
	ldi R24,521
	ldi R25,2
	std y+59,R25
	std y+58,R24
	.dbline 6602
;  
;  p_entries[9] = "1/0";
	ldi R24,<L2937
	ldi R25,>L2937
	std y+21,R25
	std y+20,R24
	.dbline 6603
;  value[9] = 0x0301;
	ldi R24,769
	ldi R25,3
	std y+61,R25
	std y+60,R24
	.dbline 6604
;  p_entries[10] = "2/0";
	ldi R24,<L2940
	ldi R25,>L2940
	std y+23,R25
	std y+22,R24
	.dbline 6605
;  value[10] = 0x0302;
	ldi R24,770
	ldi R25,3
	std y+63,R25
	std y+62,R24
	.dbline 6606
;  p_entries[11] = "3/0";
	ldi R24,<L2943
	ldi R25,>L2943
	std y+25,R25
	std y+24,R24
	.dbline 6607
;  value[11] = 0x0303;
	ldi R24,771
	ldi R25,3
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6608
;  p_entries[12] = "2/1";
	ldi R24,<L2946
	ldi R25,>L2946
	std y+27,R25
	std y+26,R24
	.dbline 6609
;  value[12] = 0x0304;
	ldi R24,772
	ldi R25,3
	movw R30,R28
	subi R30,190  ; addi 66
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6610
;  p_entries[13] = "3/1";
	ldi R24,<L2949
	ldi R25,>L2949
	std y+29,R25
	std y+28,R24
	.dbline 6611
;  value[13] = 0x0305;
	ldi R24,773
	ldi R25,3
	movw R30,R28
	subi R30,188  ; addi 68
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6612
;  p_entries[14] = "2/2";
	ldi R24,<L2952
	ldi R25,>L2952
	std y+31,R25
	std y+30,R24
	.dbline 6613
;  value[14] = 0x0306;
	ldi R24,774
	ldi R25,3
	movw R30,R28
	subi R30,186  ; addi 70
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6614
;  p_entries[15] = "3/2";
	ldi R24,<L2955
	ldi R25,>L2955
	std y+33,R25
	std y+32,R24
	.dbline 6615
;  value[15] = 0x0307;
	ldi R24,775
	ldi R25,3
	movw R30,R28
	subi R30,184  ; addi 72
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6617
;  
;  p_entries[16] = "Not Indicated";
	ldi R24,<L2958
	ldi R25,>L2958
	std y+35,R25
	std y+34,R24
	.dbline 6618
;  value[16] = 0x0401;
	ldi R24,1025
	ldi R25,4
	movw R30,R28
	subi R30,182  ; addi 74
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6619
;  p_entries[17] = "Not Dolby Surround Encoded";
	ldi R24,<L2961
	ldi R25,>L2961
	std y+37,R25
	std y+36,R24
	.dbline 6620
;  value[17] = 0x0402;
	ldi R24,1026
	ldi R25,4
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6621
;  p_entries[18] = "Dolby Surround Encoded";
	ldi R24,<L2964
	ldi R25,>L2964
	std y+39,R25
	std y+38,R24
	.dbline 6622
;  value[18] = 0x0403;
	ldi R24,1027
	ldi R25,4
	movw R30,R28
	subi R30,178  ; addi 78
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6623
;  p_entries[19] = "Reserved";
	ldi R24,<L2967
	ldi R25,>L2967
	std y+41,R25
	std y+40,R24
	.dbline 6624
;  value[19] = 0x0404;
	ldi R24,1028
	ldi R25,4
	movw R30,R28
	subi R30,176  ; addi 80
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6625
;  }
	xjmp L2910
L2909:
	.dbline 6626
;  else if (fragment_LSB == 1){
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	ldd R24,z+0
	cpi R24,1
	breq X700
	xjmp L2969
X700:
X693:
	.dbline 6626
	.dbline 6627
;  p_entries[0] = "32 kbps";
	ldi R24,<L2971
	ldi R25,>L2971
	std y+3,R25
	std y+2,R24
	.dbline 6628
;  value[0] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+43,R25
	std y+42,R24
	.dbline 6629
;  p_entries[1] = "40 kbps";
	ldi R24,<L2973
	ldi R25,>L2973
	std y+5,R25
	std y+4,R24
	.dbline 6630
;  value[1] = 0x0101;
	ldi R24,257
	ldi R25,1
	std y+45,R25
	std y+44,R24
	.dbline 6631
;  p_entries[2] = "48 kbps";
	ldi R24,<L2976
	ldi R25,>L2976
	std y+7,R25
	std y+6,R24
	.dbline 6632
;  value[2] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+47,R25
	std y+46,R24
	.dbline 6633
;  p_entries[3] = "56 kbps";
	ldi R24,<L2979
	ldi R25,>L2979
	std y+9,R25
	std y+8,R24
	.dbline 6634
;  value[3] = 0x0103;
	ldi R24,259
	ldi R25,1
	std y+49,R25
	std y+48,R24
	.dbline 6635
;  p_entries[4] = "64 kbps";
	ldi R24,<L2982
	ldi R25,>L2982
	std y+11,R25
	std y+10,R24
	.dbline 6636
;  value[4] = 0x0104;
	ldi R24,260
	ldi R25,1
	std y+51,R25
	std y+50,R24
	.dbline 6637
;  p_entries[5] = "80 kbps";
	ldi R24,<L2985
	ldi R25,>L2985
	std y+13,R25
	std y+12,R24
	.dbline 6638
;  value[5] = 0x0105;
	ldi R24,261
	ldi R25,1
	std y+53,R25
	std y+52,R24
	.dbline 6639
;  p_entries[6] = "96 kbps";
	ldi R24,<L2988
	ldi R25,>L2988
	std y+15,R25
	std y+14,R24
	.dbline 6640
;  value[6] = 0x0106;
	ldi R24,262
	ldi R25,1
	std y+55,R25
	std y+54,R24
	.dbline 6641
;  p_entries[7] = "112 kbps";
	ldi R24,<L2991
	ldi R25,>L2991
	std y+17,R25
	std y+16,R24
	.dbline 6642
;  value[7] = 0x0107;
	ldi R24,263
	ldi R25,1
	std y+57,R25
	std y+56,R24
	.dbline 6643
;  p_entries[8] = "128 kbps";
	ldi R24,<L2994
	ldi R25,>L2994
	std y+19,R25
	std y+18,R24
	.dbline 6644
;  value[8] = 0x0108;
	ldi R24,264
	ldi R25,1
	std y+59,R25
	std y+58,R24
	.dbline 6645
;  p_entries[9] = "160 kbps";
	ldi R24,<L2997
	ldi R25,>L2997
	std y+21,R25
	std y+20,R24
	.dbline 6646
;  value[9] = 0x0109;
	ldi R24,265
	ldi R25,1
	std y+61,R25
	std y+60,R24
	.dbline 6647
;  p_entries[10] = "192 kbps";
	ldi R24,<L3000
	ldi R25,>L3000
	std y+23,R25
	std y+22,R24
	.dbline 6648
;  value[10] = 0x010A;
	ldi R24,266
	ldi R25,1
	std y+63,R25
	std y+62,R24
	.dbline 6649
;  p_entries[11] = "224 kbps";
	ldi R24,<L3003
	ldi R25,>L3003
	std y+25,R25
	std y+24,R24
	.dbline 6650
;  value[11] = 0x010B;
	ldi R24,267
	ldi R25,1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6651
;  p_entries[12] = "256 kbps";
	ldi R24,<L3006
	ldi R25,>L3006
	std y+27,R25
	std y+26,R24
	.dbline 6652
;  value[12] = 0x010C;
	ldi R24,268
	ldi R25,1
	movw R30,R28
	subi R30,190  ; addi 66
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6653
;  p_entries[13] = "320 kbps";
	ldi R24,<L3009
	ldi R25,>L3009
	std y+29,R25
	std y+28,R24
	.dbline 6654
;  value[13] = 0x010D;
	ldi R24,269
	ldi R25,1
	movw R30,R28
	subi R30,188  ; addi 68
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6655
;  p_entries[14] = "384 kbps";
	ldi R24,<L3012
	ldi R25,>L3012
	std y+31,R25
	std y+30,R24
	.dbline 6656
;  value[14] = 0x010E;
	ldi R24,270
	ldi R25,1
	movw R30,R28
	subi R30,186  ; addi 70
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6657
;  p_entries[15] = "448 kbps";
	ldi R24,<L3015
	ldi R25,>L3015
	std y+33,R25
	std y+32,R24
	.dbline 6658
;  value[15] = 0x010F;
	ldi R24,271
	ldi R25,1
	movw R30,R28
	subi R30,184  ; addi 72
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6659
;  p_entries[16] = "512 kbps";
	ldi R24,<L3018
	ldi R25,>L3018
	std y+35,R25
	std y+34,R24
	.dbline 6660
;  value[16] = 0x0110;
	ldi R24,272
	ldi R25,1
	movw R30,R28
	subi R30,182  ; addi 74
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6661
;  p_entries[17] = "576 kbps";
	ldi R24,<L3021
	ldi R25,>L3021
	std y+37,R25
	std y+36,R24
	.dbline 6662
;  value[17] = 0x0111;
	ldi R24,273
	ldi R25,1
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6663
;  p_entries[18] = "640 kbps";
	ldi R24,<L3024
	ldi R25,>L3024
	std y+39,R25
	std y+38,R24
	.dbline 6664
;  value[18] = 0x0112;
	ldi R24,274
	ldi R25,1
	movw R30,R28
	subi R30,178  ; addi 78
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6665
;  p_entries[19] = "Not Specified";
	ldi R24,<L3027
	ldi R25,>L3027
	std y+41,R25
	std y+40,R24
	.dbline 6666
;  value[19] = 0x0113;
	ldi R24,275
	ldi R25,1
	movw R30,R28
	subi R30,176  ; addi 80
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6667
;  }
	xjmp L2970
L2969:
	.dbline 6668
;  else if (fragment_LSB == 2){
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	ldd R24,z+0
	cpi R24,2
	breq X701
	xjmp L3029
X701:
X694:
	.dbline 6668
	.dbline 6669
;  p_entries[0] = "Large Room";
	ldi R24,<L3031
	ldi R25,>L3031
	std y+3,R25
	std y+2,R24
	.dbline 6670
;  value[0] = 0x0501;
	ldi R24,1281
	ldi R25,5
	std y+43,R25
	std y+42,R24
	.dbline 6671
;  p_entries[1] = "Small Room";
	ldi R24,<L3033
	ldi R25,>L3033
	std y+5,R25
	std y+4,R24
	.dbline 6672
;  value[1] = 0x0502;
	ldi R24,1282
	ldi R25,5
	std y+45,R25
	std y+44,R24
	.dbline 6674
;  
;  p_entries[2] = "Lt/Rt Downmix";
	ldi R24,<L3036
	ldi R25,>L3036
	std y+7,R25
	std y+6,R24
	.dbline 6675
;  value[2] = 0x0601;
	ldi R24,1537
	ldi R25,6
	std y+47,R25
	std y+46,R24
	.dbline 6676
;  p_entries[3] = "Lo/Ro Downmix";
	ldi R24,<L3039
	ldi R25,>L3039
	std y+9,R25
	std y+8,R24
	.dbline 6677
;  value[3] = 0x0602;
	ldi R24,1538
	ldi R25,6
	std y+49,R25
	std y+48,R24
	.dbline 6679
;  
;  p_entries[4] = "+3.0 dB";
	ldi R24,<L3042
	ldi R25,>L3042
	std y+11,R25
	std y+10,R24
	.dbline 6680
;  value[4] = 0x0701;
	ldi R24,1793
	ldi R25,7
	std y+51,R25
	std y+50,R24
	.dbline 6681
;  p_entries[5] = "+1.5 dB";
	ldi R24,<L3045
	ldi R25,>L3045
	std y+13,R25
	std y+12,R24
	.dbline 6682
;  value[5] = 0x0702;
	ldi R24,1794
	ldi R25,7
	std y+53,R25
	std y+52,R24
	.dbline 6683
;  p_entries[6] = "0.0 dB";
	ldi R24,<L3048
	ldi R25,>L3048
	std y+15,R25
	std y+14,R24
	.dbline 6684
;  value[6] = 0x0703;
	ldi R24,1795
	ldi R25,7
	std y+55,R25
	std y+54,R24
	.dbline 6685
;  p_entries[7] = "-1.5 dB";
	ldi R24,<L3051
	ldi R25,>L3051
	std y+17,R25
	std y+16,R24
	.dbline 6686
;  value[7] = 0x0704;
	ldi R24,1796
	ldi R25,7
	std y+57,R25
	std y+56,R24
	.dbline 6687
;  p_entries[8] = "-3.0 dB";
	ldi R24,<L3054
	ldi R25,>L3054
	std y+19,R25
	std y+18,R24
	.dbline 6688
;  value[8] = 0x0705;
	ldi R24,1797
	ldi R25,7
	std y+59,R25
	std y+58,R24
	.dbline 6689
;  p_entries[9] = "-4.5 dB";
	ldi R24,<L3057
	ldi R25,>L3057
	std y+21,R25
	std y+20,R24
	.dbline 6690
;  value[9] = 0x0706;
	ldi R24,1798
	ldi R25,7
	std y+61,R25
	std y+60,R24
	.dbline 6691
;  p_entries[10] = "-6.0 dB";
	ldi R24,<L3060
	ldi R25,>L3060
	std y+23,R25
	std y+22,R24
	.dbline 6692
;  value[10] = 0x0707;
	ldi R24,1799
	ldi R25,7
	std y+63,R25
	std y+62,R24
	.dbline 6693
;  p_entries[11] = "-inf dB";
	ldi R24,<L3063
	ldi R25,>L3063
	std y+25,R25
	std y+24,R24
	.dbline 6694
;  value[11] = 0x0708;
	ldi R24,1800
	ldi R25,7
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6696
;  
;  p_entries[12] = "NO";
	ldi R24,<L3066
	ldi R25,>L3066
	std y+27,R25
	std y+26,R24
	.dbline 6697
;  value[12] = 0x0801;
	ldi R24,2049
	ldi R25,8
	movw R30,R28
	subi R30,190  ; addi 66
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6698
;  p_entries[13] = "YES";
	ldi R24,<L3069
	ldi R25,>L3069
	std y+29,R25
	std y+28,R24
	.dbline 6699
;  value[13] = 0x0802;
	ldi R24,2050
	ldi R25,8
	movw R30,R28
	subi R30,188  ; addi 68
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6700
;  p_entries[14] = "2/2";
	ldi R24,<L2952
	ldi R25,>L2952
	std y+31,R25
	std y+30,R24
	.dbline 6701
;  value[14] = 0x0806;
	ldi R24,2054
	ldi R25,8
	movw R30,R28
	subi R30,186  ; addi 70
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6702
;  p_entries[15] = "3/2";
	ldi R24,<L2955
	ldi R25,>L2955
	std y+33,R25
	std y+32,R24
	.dbline 6703
;  value[15] = 0x0807;
	ldi R24,2055
	ldi R25,8
	movw R30,R28
	subi R30,184  ; addi 72
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6704
;  p_entries[16] = "NO";
	ldi R24,<L3066
	ldi R25,>L3066
	std y+35,R25
	std y+34,R24
	.dbline 6705
;  value[16] = 0x0801;
	ldi R24,2049
	ldi R25,8
	movw R30,R28
	subi R30,182  ; addi 74
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6706
;  p_entries[17] = "YES";
	ldi R24,<L3069
	ldi R25,>L3069
	std y+37,R25
	std y+36,R24
	.dbline 6707
;  value[17] = 0x0802;
	ldi R24,2050
	ldi R25,8
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6708
;  p_entries[18] = "Dolby Surround Encoded";
	ldi R24,<L2964
	ldi R25,>L2964
	std y+39,R25
	std y+38,R24
	.dbline 6709
;  value[18] = 0x0803;
	ldi R24,2051
	ldi R25,8
	movw R30,R28
	subi R30,178  ; addi 78
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6710
;  p_entries[19] = "Reserved";
	ldi R24,<L2967
	ldi R25,>L2967
	std y+41,R25
	std y+40,R24
	.dbline 6711
;  value[19] = 0x0804;
	ldi R24,2052
	ldi R25,8
	movw R30,R28
	subi R30,176  ; addi 80
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6712
;  }
L3029:
L2970:
L2910:
	.dbline 6714
;  
;  *(p + 4) = 0x30+(OID2-1);
	movw R30,R28
	subi R30,160  ; addi 96
	sbci R31,255
	ldd R24,z+0
	subi R24,1
	subi R24,208    ; addi 48
	movw R30,R14
	std z+4,R24
	.dbline 6716
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6717
;  *(Current_Message + 1) = OID1;
	movw R30,R28
	subi R30,162  ; addi 94
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+1,R0
	.dbline 6718
;  *(Current_Message + 2) = OID2;
	movw R30,R28
	subi R30,160  ; addi 96
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+2,R0
	.dbline 6719
;  *(Current_Message + 3) = fragment_MSB;
	movw R30,R28
	subi R30,158  ; addi 98
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+3,R0
	.dbline 6720
;  *(Current_Message + 4) = fragment_LSB;
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+4,R0
	.dbline 6721
;  *(Current_Message + 5) = fragment_MSB;
	movw R30,R28
	subi R30,158  ; addi 98
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+5,R0
	.dbline 6722
;  if (fragment_LSB < (NO_OF_FRAGMENTS-1))
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	ldd R24,z+0
	cpi R24,2
	brsh L3088
X695:
	.dbline 6723
;  *(Current_Message + 6) = fragment_LSB+1;
	subi R24,255    ; addi 1
	sts _Current_Message+6,R24
	xjmp L3089
L3088:
	.dbline 6725
;  else
;  *(Current_Message + 6) = 0;
	clr R2
	sts _Current_Message+6,R2
L3089:
	.dbline 6727
;  
;  if (fragment_LSB == 0){
	movw R30,R28
	subi R30,156  ; addi 100
	sbci R31,255
	ldd R0,z+0
	tst R0
	brne L3092
X696:
	.dbline 6727
	.dbline 6728
;  *(Current_Message + 8) = (objtype & 0xFF00) >> 8;  
	movw R24,R10
	andi R24,0
	mov R24,R25
	clr R25
	sts _Current_Message+8,R24
	.dbline 6729
;  *(Current_Message + 9) = (objtype & 0x00FF);  
	movw R24,R10
	andi R25,0
	sts _Current_Message+9,R24
	.dbline 6730
;  *(Current_Message + 10) = CHOICE_CONSTRAINT;  
	ldi R24,2
	sts _Current_Message+10,R24
	.dbline 6731
;  *(Current_Message + 11) = 0;  
	clr R2
	sts _Current_Message+11,R2
	.dbline 6732
;  *(Current_Message + 12) = NO_OF_ENTRIES;  
	ldi R24,20
	sts _Current_Message+12,R24
	.dbline 6733
;  offset = 12;
	ldi R24,12
	ldi R25,0
	movw R10,R24
	.dbline 6734
;  }
	xjmp L3093
L3092:
	.dbline 6735
;  else{
	.dbline 6736
;  offset = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 6737
;  } 
L3093:
	.dbline 6738
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6739
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L3100
L3099:
	.dbline 6740
;  while (j < P80_ENTRIES){
	.dbline 6741
;  	  WDR();
	wdr
	.dbline 6742
; 	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6743
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,42
	movw R26,R22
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
	.dbline 6744
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,42
	movw R26,R22
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 6745
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R14
	adiw R24,1
	std z+2,R24
	.dbline 6746
;  	  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L3103
L3102:
	.dbline 6747
; 	  while (i < string_length_entries){
	.dbline 6748
;  	   		WDR();
	wdr
	.dbline 6749
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R26,R28
	subi R26,174  ; addi 82
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R22
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	push R30
	push R31
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6750
; 	   		i++;
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 6751
; 	   		}
L3103:
	.dbline 6747
	movw R30,R28
	subi R30,174  ; addi 82
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	cp R0,R14
	cpc R1,R15
	brge X702
	xjmp L3102
X702:
X697:
	.dbline 6752
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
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
	.dbline 6753
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6754
; 	  j++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6755
;  	  }
L3100:
	.dbline 6740
	cpi R22,20
	ldi R30,0
	cpc R23,R30
	brge X703
	xjmp L3099
X703:
X698:
	.dbline 6757
; 	   
;  *(Current_Message + 7) = running_total +3;
	movw R24,R20
	adiw R24,3
	sts _Current_Message+7,R24
	.dbline 6759
;  
;  Current_Message_Parameter.length = *(Current_Message + 7) + 9;
	clr R25
	adiw R24,9
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6760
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
L2908:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,21  ; offset = 84
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 10 c
	.dbsym r string_length_parameter 12 I
	.dbsym r objtype 10 I
	.dbsym r p 14 pc
	.dbsym l value 42 A[40:20]I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[40:20]pc
	.dbsym r offset 10 I
	.dbsym r j 22 I
	.dbsym r running_total 20 I
	.dbsym l i 82 I
	.dbsym l fragment_LSB 100 c
	.dbsym l fragment_MSB 98 c
	.dbsym l OID2 96 c
	.dbsym l OID1 94 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_81 _MESSAGE_CREATOR_PARAMETER_81 fV
; version_number -> R10
; string_length_parameter -> R12,R13
;        objtype -> R10,R11
;              p -> R14,R15
;          value -> y+30
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R10,R11
;              j -> R22,R23
;  running_total -> R20,R21
;              i -> y+58
;   fragment_LSB -> y+76
;   fragment_MSB -> y+74
;           OID2 -> y+72
;           OID1 -> y+70
	.even
_MESSAGE_CREATOR_PARAMETER_81::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,60
	.dbline -1
	.dbline 6768
; }
; /*******************************************************************************/
; #define P81_ENTRIES 		14
; #define NO_OF_ENTRIES_81  	14
; #define NO_OF_FRAGMENTS_81	2
; 
; void MESSAGE_CREATOR_PARAMETER_81(unsigned char OID1, unsigned char OID2, unsigned char fragment_MSB, unsigned char fragment_LSB)
; {
	.dbline 6770
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+59,R1
	std y+58,R0
	.dbline 6770
	clr R22
	clr R23
	.dbline 6770
	clr R20
	clr R21
	.dbline 6771
;  char version_number = 2;
	.dbline 6772
;  char *p = "TITLE";
	ldi R24,<L3109
	ldi R25,>L3109
	movw R14,R24
	.dbline 6777
;  
;  int string_length_entries;
;  char *p_entries[P81_ENTRIES];
;  int value[P81_ENTRIES];
;  int objtype = 1;
	ldi R24,1
	ldi R25,0
	movw R10,R24
	.dbline 6779
;  
;  string_length_parameter = strlen(p);
	movw R16,R14
	xcall _strlen
	movw R12,R16
	.dbline 6781
;  
;  if (fragment_LSB == 0){
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	ldd R0,z+0
	tst R0
	breq X710
	xjmp L3110
X710:
X704:
	.dbline 6781
	.dbline 6782
;  p_entries[0] = "ac3_datarate";
	ldi R24,<L3112
	ldi R25,>L3112
	std y+3,R25
	std y+2,R24
	.dbline 6783
;  value[0] = 0;
	clr R2
	clr R3
	std y+31,R3
	std y+30,R2
	.dbline 6784
;  p_entries[1] = "ac3_acmod";
	ldi R24,<L3114
	ldi R25,>L3114
	std y+5,R25
	std y+4,R24
	.dbline 6785
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+33,R25
	std y+32,R24
	.dbline 6786
;  p_entries[2] = "ac3_cmix";
	ldi R24,<L3117
	ldi R25,>L3117
	std y+7,R25
	std y+6,R24
	.dbline 6787
;  value[2] = 2;
	ldi R24,2
	ldi R25,0
	std y+35,R25
	std y+34,R24
	.dbline 6788
;  p_entries[3] = "ac3_smix";
	ldi R24,<L3120
	ldi R25,>L3120
	std y+9,R25
	std y+8,R24
	.dbline 6789
;  value[3] = 2;
	ldi R24,2
	ldi R25,0
	std y+37,R25
	std y+36,R24
	.dbline 6790
;  p_entries[4] = "ac3_dsurmod";
	ldi R24,<L3123
	ldi R25,>L3123
	std y+11,R25
	std y+10,R24
	.dbline 6791
;  value[4] = 4;
	ldi R24,4
	ldi R25,0
	std y+39,R25
	std y+38,R24
	.dbline 6792
;  p_entries[5] = "ac3_LFEon";
	ldi R24,<L3126
	ldi R25,>L3126
	std y+13,R25
	std y+12,R24
	.dbline 6793
;  value[5] = 5;
	ldi R24,5
	ldi R25,0
	std y+41,R25
	std y+40,R24
	.dbline 6794
;  p_entries[6] = "ac3_dialnorm";
	ldi R24,<L3129
	ldi R25,>L3129
	std y+15,R25
	std y+14,R24
	.dbline 6795
;  value[6] = 6;
	ldi R24,6
	ldi R25,0
	std y+43,R25
	std y+42,R24
	.dbline 6796
;  p_entries[7] = "ac3_mixlevel";
	ldi R24,<L3132
	ldi R25,>L3132
	std y+17,R25
	std y+16,R24
	.dbline 6797
;  value[7] = 7;
	ldi R24,7
	ldi R25,0
	std y+45,R25
	std y+44,R24
	.dbline 6798
;  p_entries[8] = "ac3_roomtype";
	ldi R24,<L3135
	ldi R25,>L3135
	std y+19,R25
	std y+18,R24
	.dbline 6799
;  value[8] = 8;
	ldi R24,8
	ldi R25,0
	std y+47,R25
	std y+46,R24
	.dbline 6800
;  p_entries[9] = "ac3_copyrightb";
	ldi R24,<L3138
	ldi R25,>L3138
	std y+21,R25
	std y+20,R24
	.dbline 6801
;  value[9] = 9;
	ldi R24,9
	ldi R25,0
	std y+49,R25
	std y+48,R24
	.dbline 6802
;  p_entries[10] = "Extended Bitstream";
	ldi R24,<L3141
	ldi R25,>L3141
	std y+23,R25
	std y+22,R24
	.dbline 6803
;  value[10] = 10;
	ldi R24,10
	ldi R25,0
	std y+51,R25
	std y+50,R24
	.dbline 6804
;  p_entries[11] = "Pref. Downmix";
	ldi R24,<L3144
	ldi R25,>L3144
	std y+25,R25
	std y+24,R24
	.dbline 6805
;  value[11] = 11;
	ldi R24,11
	ldi R25,0
	std y+53,R25
	std y+52,R24
	.dbline 6806
;  p_entries[12] = "LtRt C MixLevel";
	ldi R24,<L3147
	ldi R25,>L3147
	std y+27,R25
	std y+26,R24
	.dbline 6807
;  value[12] = 12;
	ldi R24,12
	ldi R25,0
	std y+55,R25
	std y+54,R24
	.dbline 6808
;  p_entries[13] = "LtRt S MixLevel";
	ldi R24,<L3150
	ldi R25,>L3150
	std y+29,R25
	std y+28,R24
	.dbline 6809
;  value[13] = 13;
	ldi R24,13
	ldi R25,0
	std y+57,R25
	std y+56,R24
	.dbline 6810
;  }
	xjmp L3111
L3110:
	.dbline 6811
;  else if (fragment_LSB == 1){
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	ldd R24,z+0
	cpi R24,1
	breq X711
	xjmp L3152
X711:
X705:
	.dbline 6811
	.dbline 6812
;  p_entries[0] = "LoRo C MixLevel";
	ldi R24,<L3154
	ldi R25,>L3154
	std y+3,R25
	std y+2,R24
	.dbline 6813
;  value[0] = 14;
	ldi R24,14
	ldi R25,0
	std y+31,R25
	std y+30,R24
	.dbline 6814
;  p_entries[1] = "LoRo S MixLevel";
	ldi R24,<L3156
	ldi R25,>L3156
	std y+5,R25
	std y+4,R24
	.dbline 6815
;  value[1] = 15;
	ldi R24,15
	ldi R25,0
	std y+33,R25
	std y+32,R24
	.dbline 6816
;  p_entries[2] = "48 kbps";
	ldi R24,<L2976
	ldi R25,>L2976
	std y+7,R25
	std y+6,R24
	.dbline 6817
;  value[2] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+35,R25
	std y+34,R24
	.dbline 6818
;  p_entries[3] = "56 kbps";
	ldi R24,<L2979
	ldi R25,>L2979
	std y+9,R25
	std y+8,R24
	.dbline 6819
;  value[3] = 0x0103;
	ldi R24,259
	ldi R25,1
	std y+37,R25
	std y+36,R24
	.dbline 6820
;  p_entries[4] = "64 kbps";
	ldi R24,<L2982
	ldi R25,>L2982
	std y+11,R25
	std y+10,R24
	.dbline 6821
;  value[4] = 0x0104;
	ldi R24,260
	ldi R25,1
	std y+39,R25
	std y+38,R24
	.dbline 6822
;  p_entries[5] = "80 kbps";
	ldi R24,<L2985
	ldi R25,>L2985
	std y+13,R25
	std y+12,R24
	.dbline 6823
;  value[5] = 0x0105;
	ldi R24,261
	ldi R25,1
	std y+41,R25
	std y+40,R24
	.dbline 6824
;  p_entries[6] = "96 kbps";
	ldi R24,<L2988
	ldi R25,>L2988
	std y+15,R25
	std y+14,R24
	.dbline 6825
;  value[6] = 0x0106;
	ldi R24,262
	ldi R25,1
	std y+43,R25
	std y+42,R24
	.dbline 6826
;  p_entries[7] = "112 kbps";
	ldi R24,<L2991
	ldi R25,>L2991
	std y+17,R25
	std y+16,R24
	.dbline 6827
;  value[7] = 0x0107;
	ldi R24,263
	ldi R25,1
	std y+45,R25
	std y+44,R24
	.dbline 6828
;  p_entries[8] = "128 kbps";
	ldi R24,<L2994
	ldi R25,>L2994
	std y+19,R25
	std y+18,R24
	.dbline 6829
;  value[8] = 0x0108;
	ldi R24,264
	ldi R25,1
	std y+47,R25
	std y+46,R24
	.dbline 6830
;  p_entries[9] = "160 kbps";
	ldi R24,<L2997
	ldi R25,>L2997
	std y+21,R25
	std y+20,R24
	.dbline 6831
;  value[9] = 0x0109;
	ldi R24,265
	ldi R25,1
	std y+49,R25
	std y+48,R24
	.dbline 6832
;  p_entries[10] = "192 kbps";
	ldi R24,<L3000
	ldi R25,>L3000
	std y+23,R25
	std y+22,R24
	.dbline 6833
;  value[10] = 0x010A;
	ldi R24,266
	ldi R25,1
	std y+51,R25
	std y+50,R24
	.dbline 6834
;  p_entries[11] = "224 kbps";
	ldi R24,<L3003
	ldi R25,>L3003
	std y+25,R25
	std y+24,R24
	.dbline 6835
;  value[11] = 0x010B;
	ldi R24,267
	ldi R25,1
	std y+53,R25
	std y+52,R24
	.dbline 6836
;  p_entries[12] = "256 kbps";
	ldi R24,<L3006
	ldi R25,>L3006
	std y+27,R25
	std y+26,R24
	.dbline 6837
;  value[12] = 0x010C;
	ldi R24,268
	ldi R25,1
	std y+55,R25
	std y+54,R24
	.dbline 6838
;  p_entries[13] = "320 kbps";
	ldi R24,<L3009
	ldi R25,>L3009
	std y+29,R25
	std y+28,R24
	.dbline 6839
;  value[13] = 0x010D;
	ldi R24,269
	ldi R25,1
	std y+57,R25
	std y+56,R24
	.dbline 6840
;  }
L3152:
L3111:
	.dbline 6842
;  
;  *(p + 4) = 0x30+(OID2-1);
	movw R30,R28
	subi R30,184  ; addi 72
	sbci R31,255
	ldd R24,z+0
	subi R24,1
	subi R24,208    ; addi 48
	movw R30,R14
	std z+4,R24
	.dbline 6844
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6845
;  *(Current_Message + 1) = OID1;
	movw R30,R28
	subi R30,186  ; addi 70
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+1,R0
	.dbline 6846
;  *(Current_Message + 2) = OID2;
	movw R30,R28
	subi R30,184  ; addi 72
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+2,R0
	.dbline 6847
;  *(Current_Message + 3) = fragment_MSB;
	movw R30,R28
	subi R30,182  ; addi 74
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+3,R0
	.dbline 6848
;  *(Current_Message + 4) = fragment_LSB;
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+4,R0
	.dbline 6849
;  *(Current_Message + 5) = fragment_MSB;
	movw R30,R28
	subi R30,182  ; addi 74
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+5,R0
	.dbline 6850
;  if (fragment_LSB < (NO_OF_FRAGMENTS_81-1))
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	ldd R24,z+0
	cpi R24,1
	brsh L3187
X706:
	.dbline 6851
;  *(Current_Message + 6) = fragment_LSB+1;
	subi R24,255    ; addi 1
	sts _Current_Message+6,R24
	xjmp L3188
L3187:
	.dbline 6853
;  else
;  *(Current_Message + 6) = 0;
	clr R2
	sts _Current_Message+6,R2
L3188:
	.dbline 6855
;  
;  if (fragment_LSB == 0){
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	ldd R0,z+0
	tst R0
	brne L3191
X707:
	.dbline 6855
	.dbline 6856
;  *(Current_Message + 8) = (objtype & 0xFF00) >> 8;  
	movw R24,R10
	andi R24,0
	mov R24,R25
	clr R25
	sts _Current_Message+8,R24
	.dbline 6857
;  *(Current_Message + 9) = (objtype & 0x00FF);  
	movw R24,R10
	andi R25,0
	sts _Current_Message+9,R24
	.dbline 6858
;  *(Current_Message + 10) = CHOICE_CONSTRAINT;  
	ldi R24,2
	sts _Current_Message+10,R24
	.dbline 6859
;  *(Current_Message + 11) = 0;  
	clr R2
	sts _Current_Message+11,R2
	.dbline 6860
;  *(Current_Message + 12) = NO_OF_ENTRIES_81;  
	ldi R24,14
	sts _Current_Message+12,R24
	.dbline 6861
;  offset = 12;
	ldi R24,12
	ldi R25,0
	movw R10,R24
	.dbline 6862
;  }
	xjmp L3192
L3191:
	.dbline 6863
;  else{
	.dbline 6864
;  offset = 7;
	ldi R24,7
	ldi R25,0
	movw R10,R24
	.dbline 6865
;  } 
L3192:
	.dbline 6866
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6867
;  i = 0;
	clr R0
	clr R1
	std y+59,R1
	std y+58,R0
	xjmp L3199
L3198:
	.dbline 6868
;  while (j < P81_ENTRIES){
	.dbline 6869
;  	  WDR();
	wdr
	.dbline 6870
; 	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R22
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R14,R16
	.dbline 6871
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R28
	adiw R24,30
	movw R26,R22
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
	.dbline 6872
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	adiw R30,1
	movw R24,R28
	adiw R24,30
	movw R26,R22
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 6873
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R14
	adiw R24,1
	std z+2,R24
	.dbline 6874
;  	  i = 0;
	clr R0
	clr R1
	std y+59,R1
	std y+58,R0
	xjmp L3202
L3201:
	.dbline 6875
; 	  while (i < string_length_entries){
	.dbline 6876
;  	   		WDR();
	wdr
	.dbline 6877
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
	add R2,R24
	adc R3,R25
	movw R24,R20
	add R24,R2
	adc R25,R3
	adiw R24,3
	ldd R30,y+58
	ldd R31,y+59
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,2
	movw R26,R22
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+58
	ldd R27,y+59
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 6878
; 	   		i++;
	ldd R24,y+58
	ldd R25,y+59
	adiw R24,1
	std y+59,R25
	std y+58,R24
	.dbline 6879
; 	   		}
L3202:
	.dbline 6875
	ldd R0,y+58
	ldd R1,y+59
	cp R0,R14
	cpc R1,R15
	brlt L3201
X708:
	.dbline 6880
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R10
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
	.dbline 6881
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6882
; 	  j++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6883
;  	  }
L3199:
	.dbline 6868
	cpi R22,14
	ldi R30,0
	cpc R23,R30
	brge X712
	xjmp L3198
X712:
X709:
	.dbline 6885
; 	   
;  *(Current_Message + 7) = running_total +3;
	movw R24,R20
	adiw R24,3
	sts _Current_Message+7,R24
	.dbline 6887
;  
;  Current_Message_Parameter.length = *(Current_Message + 7) + 9;
	clr R25
	adiw R24,9
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6888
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
L3108:
	.dbline 0 ; func end
	adiw R28,60
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 10 c
	.dbsym r string_length_parameter 12 I
	.dbsym r objtype 10 I
	.dbsym r p 14 pc
	.dbsym l value 30 A[28:14]I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[28:14]pc
	.dbsym r offset 10 I
	.dbsym r j 22 I
	.dbsym r running_total 20 I
	.dbsym l i 58 I
	.dbsym l fragment_LSB 76 c
	.dbsym l fragment_MSB 74 c
	.dbsym l OID2 72 c
	.dbsym l OID1 70 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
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
_fragment_temp::
	.blkb 2
	.dbsym e fragment_temp _fragment_temp i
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3156:
	.blkb 16
	.area idata
	.byte 'L,'o,'R,'o,32,'S,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3154:
	.blkb 16
	.area idata
	.byte 'L,'o,'R,'o,32,'C,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3150:
	.blkb 16
	.area idata
	.byte 'L,'t,'R,'t,32,'S,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3147:
	.blkb 16
	.area idata
	.byte 'L,'t,'R,'t,32,'C,32,'M,'i,'x,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3144:
	.blkb 14
	.area idata
	.byte 'P,'r,'e,'f,46,32,'D,'o,'w,'n,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3141:
	.blkb 19
	.area idata
	.byte 'E,'x,'t,'e,'n,'d,'e,'d,32,'B,'i,'t,'s,'t,'r,'e
	.byte 'a,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3138:
	.blkb 15
	.area idata
	.byte 'a,'c,51,95,'c,'o,'p,'y,'r,'i,'g,'h,'t,'b,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3135:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'r,'o,'o,'m,'t,'y,'p,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3132:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'m,'i,'x,'l,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3129:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'d,'i,'a,'l,'n,'o,'r,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3126:
	.blkb 10
	.area idata
	.byte 'a,'c,51,95,'L,'F,'E,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3123:
	.blkb 12
	.area idata
	.byte 'a,'c,51,95,'d,'s,'u,'r,'m,'o,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3120:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'s,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3117:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'c,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3114:
	.blkb 10
	.area idata
	.byte 'a,'c,51,95,'a,'c,'m,'o,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3112:
	.blkb 13
	.area idata
	.byte 'a,'c,51,95,'d,'a,'t,'a,'r,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3109:
	.blkb 6
	.area idata
	.byte 'T,'I,'T,'L,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3069:
	.blkb 4
	.area idata
	.byte 'Y,'E,'S,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3066:
	.blkb 3
	.area idata
	.byte 'N,'O,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3063:
	.blkb 8
	.area idata
	.byte 45,'i,'n,'f,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3060:
	.blkb 8
	.area idata
	.byte 45,54,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3057:
	.blkb 8
	.area idata
	.byte 45,52,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3054:
	.blkb 8
	.area idata
	.byte 45,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3051:
	.blkb 8
	.area idata
	.byte 45,49,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3048:
	.blkb 7
	.area idata
	.byte 48,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3045:
	.blkb 8
	.area idata
	.byte 43,49,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3042:
	.blkb 8
	.area idata
	.byte 43,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3039:
	.blkb 14
	.area idata
	.byte 'L,'o,47,'R,'o,32,'D,'o,'w,'n,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3036:
	.blkb 14
	.area idata
	.byte 'L,'t,47,'R,'t,32,'D,'o,'w,'n,'m,'i,'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3033:
	.blkb 11
	.area idata
	.byte 'S,'m,'a,'l,'l,32,'R,'o,'o,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3031:
	.blkb 11
	.area idata
	.byte 'L,'a,'r,'g,'e,32,'R,'o,'o,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3027:
	.blkb 14
	.area idata
	.byte 'N,'o,'t,32,'S,'p,'e,'c,'i,'f,'i,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3024:
	.blkb 9
	.area idata
	.byte 54,52,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3021:
	.blkb 9
	.area idata
	.byte 53,55,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3018:
	.blkb 9
	.area idata
	.byte 53,49,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3015:
	.blkb 9
	.area idata
	.byte 52,52,56,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3012:
	.blkb 9
	.area idata
	.byte 51,56,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3009:
	.blkb 9
	.area idata
	.byte 51,50,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3006:
	.blkb 9
	.area idata
	.byte 50,53,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3003:
	.blkb 9
	.area idata
	.byte 50,50,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L3000:
	.blkb 9
	.area idata
	.byte 49,57,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2997:
	.blkb 9
	.area idata
	.byte 49,54,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2994:
	.blkb 9
	.area idata
	.byte 49,50,56,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2991:
	.blkb 9
	.area idata
	.byte 49,49,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2988:
	.blkb 8
	.area idata
	.byte 57,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2985:
	.blkb 8
	.area idata
	.byte 56,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2982:
	.blkb 8
	.area idata
	.byte 54,52,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2979:
	.blkb 8
	.area idata
	.byte 53,54,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2976:
	.blkb 8
	.area idata
	.byte 52,56,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2973:
	.blkb 8
	.area idata
	.byte 52,48,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2971:
	.blkb 8
	.area idata
	.byte 51,50,32,'k,'b,'p,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2967:
	.blkb 9
	.area idata
	.byte 'R,'e,'s,'e,'r,'v,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2964:
	.blkb 23
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'E
	.byte 'n,'c,'o,'d,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2961:
	.blkb 27
	.area idata
	.byte 'N,'o,'t,32,'D,'o,'l,'b,'y,32,'S,'u,'r,'r,'o,'u
	.byte 'n,'d,32,'E,'n,'c,'o,'d,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2958:
	.blkb 14
	.area idata
	.byte 'N,'o,'t,32,'I,'n,'d,'i,'c,'a,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2955:
	.blkb 4
	.area idata
	.byte 51,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2952:
	.blkb 4
	.area idata
	.byte 50,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2949:
	.blkb 4
	.area idata
	.byte 51,47,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2946:
	.blkb 4
	.area idata
	.byte 50,47,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2943:
	.blkb 4
	.area idata
	.byte 51,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2940:
	.blkb 4
	.area idata
	.byte 50,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2937:
	.blkb 4
	.area idata
	.byte 49,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2934:
	.blkb 8
	.area idata
	.byte 'K,'a,'r,'a,'o,'k,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2931:
	.blkb 3
	.area idata
	.byte 'V,'O,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2928:
	.blkb 2
	.area idata
	.byte 'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2925:
	.blkb 2
	.area idata
	.byte 'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2922:
	.blkb 2
	.area idata
	.byte 'D,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2919:
	.blkb 3
	.area idata
	.byte 'H,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2916:
	.blkb 3
	.area idata
	.byte 'V,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2913:
	.blkb 3
	.area idata
	.byte 'M,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2911:
	.blkb 3
	.area idata
	.byte 'C,'M,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2897:
	.blkb 8
	.area idata
	.byte 'C,'o,'n,'t,'r,'o,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2885:
	.blkb 7
	.area idata
	.byte 'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2873:
	.blkb 9
	.area idata
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2861:
	.blkb 13
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2849:
	.blkb 10
	.area idata
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2620:
	.blkb 8
	.area idata
	.byte 'C,'h,'a,'n,'n,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2592:
	.blkb 2
	.area idata
	.byte 32,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2525:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2502:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2479:
	.blkb 8
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2434:
	.blkb 11
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'A,'C,45,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2411:
	.blkb 9
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2375:
	.blkb 14
	.area idata
	.byte 'O,'r,'i,'g,'i,'n,'a,'t,'o,'r,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2339:
	.blkb 12
	.area idata
	.byte 'R,'e,'v,'i,'s,'i,'o,'n,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2305:
	.blkb 3
	.area idata
	.byte 51,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2303:
	.blkb 6
	.area idata
	.byte 50,57,46,57,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2302:
	.blkb 11
	.area idata
	.byte 'F,'r,'a,'m,'e,32,'R,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2268:
	.blkb 11
	.area idata
	.byte 55,46,49,32,'S,'c,'r,'e,'e,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2266:
	.blkb 4
	.area idata
	.byte 55,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2264:
	.blkb 4
	.area idata
	.byte 52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2262:
	.blkb 6
	.area idata
	.byte 50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2260:
	.blkb 4
	.area idata
	.byte 50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2258:
	.blkb 2
	.area idata
	.byte 52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2256:
	.blkb 4
	.area idata
	.byte 53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2254:
	.blkb 6
	.area idata
	.byte 50,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2252:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2250:
	.blkb 4
	.area idata
	.byte 51,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2248:
	.blkb 6
	.area idata
	.byte 52,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2246:
	.blkb 4
	.area idata
	.byte 52,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2244:
	.blkb 4
	.area idata
	.byte 53,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2242:
	.blkb 4
	.area idata
	.byte 56,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2240:
	.blkb 6
	.area idata
	.byte 50,43,53,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2238:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2236:
	.blkb 8
	.area idata
	.byte 51,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2234:
	.blkb 4
	.area idata
	.byte 52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2232:
	.blkb 6
	.area idata
	.byte 52,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2230:
	.blkb 8
	.area idata
	.byte 52,43,50,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2228:
	.blkb 6
	.area idata
	.byte 52,43,50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2226:
	.blkb 4
	.area idata
	.byte 52,43,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2224:
	.blkb 8
	.area idata
	.byte 53,46,49,43,49,43,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2222:
	.blkb 6
	.area idata
	.byte 53,46,49,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2221:
	.blkb 14
	.area idata
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2209:
	.blkb 23
	.area idata
	.byte 'E,'E,'P,'P,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2186:
	.blkb 15
	.area idata
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2150:
	.blkb 17
	.area idata
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2115:
	.blkb 9
	.area idata
	.byte 'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2113:
	.blkb 13
	.area idata
	.byte 'N,'o,'t,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2112:
	.blkb 5
	.area idata
	.byte 'V,'A,'N,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2075:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2041:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'A,'C,51
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2039:
	.blkb 15
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2037:
	.blkb 11
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'P,'C,'M,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2035:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L2000:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1997:
	.blkb 11
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1994:
	.blkb 14
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1991:
	.blkb 15
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1988:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1985:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1982:
	.blkb 7
	.area idata
	.byte 'S,'D,32,54,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1979:
	.blkb 7
	.area idata
	.byte 'S,'D,32,53,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1977:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1976:
	.blkb 4
	.area idata
	.byte 'S,'D,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1953:
	.blkb 5
	.area idata
	.byte 'N,'a,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1941:
	.blkb 50
	.area idata
	.byte 'M,'D,45,'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'o,'r,32
	.byte 'w,47,32,'V,'A,'N,'C,32,'D,'e,'t,'e,'c,'t,'i,'o
	.byte 'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1918:
	.blkb 13
	.area idata
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1903:
	.blkb 5
	.area idata
	.byte 49,46,48,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1880:
	.blkb 8
	.area idata
	.byte 'P,'r,'o,'d,'u,'c,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1868:
	.blkb 7
	.area idata
	.byte 'M,54,50,48,53,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1845:
	.blkb 9
	.area idata
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1833:
	.blkb 18
	.area idata
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1810:
	.blkb 8
	.area idata
	.byte 'W,'e,'b,'s,'i,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
L1798:
	.blkb 18
	.area idata
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard3.c
; }
; /*******************************************************************************/
; 			
