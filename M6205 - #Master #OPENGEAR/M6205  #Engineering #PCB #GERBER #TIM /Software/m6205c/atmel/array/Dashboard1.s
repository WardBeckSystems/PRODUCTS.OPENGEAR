	.module Dashboard1.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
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
	.byte 0,1
	.byte 0,8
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
	.byte 0,1
	.byte 1,19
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
	.byte 6,17
	.byte 6,18
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 5,3
	.byte 6,19
	.byte 6,20
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 5,1
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.dbsym e Menu2OID_Message _Menu2OID_Message A[70:70]kc
_Menu4OID_Message::
	.byte 0,1
	.byte 2,2
	.byte 7,1
	.byte 7,2
	.dbsym e Menu4OID_Message _Menu4OID_Message A[8:8]kc
_ParamOIDS_Message::
	.byte 0,0
	.byte 0,34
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
	.byte 2,20
	.byte 2,16
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 2,13
	.byte 2,15
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,5
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 6,4
	.byte 6,18
	.byte 6,6
	.byte 7,1
	.byte 7,2
	.byte 6,17
	.byte 6,7
	.byte 2,22
	.byte 2,21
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
	.byte 2,14
	.byte 6,20
	.byte 6,23
	.byte 6,22
	.byte 6,19
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[106:106]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e aes_lock2 _aes_lock2 c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e psdi_format _psdi_format c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e audio2 _audio2 c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e frame_tx _frame_tx c
_metadata_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e metadata_change _metadata_change c
_check_metadata_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbsym e check_metadata_change _check_metadata_change c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 352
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
; void MESSAGE_CREATOR_MENU_NAME4(void);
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
; void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2);
; 
; void MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2);
; 
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2);
; 
; void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2);
; 
; void CHECK_METADATA_PARAMETERS_CHANGED(void);
; 
; 
; unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
; struct Dolby_AC3_Program AC3_Program[MAX_PROGRAMS], pAC3_Program[MAX_PROGRAMS];
; unsigned char volume_upper, volume_lower;
; unsigned char aes_volume_upper, aes_volume_lower;
; 	
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x07, 0x02, 0x02, 0x02, 0x03};
; const char Menu2OID_Message[] = {0x00, 0x01, 0x01, 19,  5,6, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 
; 														5,2, 6,1, 6,2, 6,3, 6,4, 6,5, 6, 6, 6, 7, 6, 0x11, 6,0x12, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	    
; 	  	   					  		   		 	       5,3, 
; 													    6,0x13,    6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 
; 	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x02, 2, 7,1, 7,2};
; 
; #ifndef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 34, 
; 	  	   					0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 	  	   	   //5
; 							
; 							0x05, 0x01, 5, 2, 5,3, 5,4 , 5,5, 5,6, 5,7,  //12 
; 							
; 							0x02, 0x14, 2,    0x10,	0x02, 0x01,    //15
; 							
; 							0x02, 0x02, 0x02, 0x03, 
; 							0x02, 0x0D,	0x02, 0x0F,		   //+4
; 					
; 							6, 1,    6, 2,    6, 3,    6, 5,  
; 							6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 							6, 4,  6, 0x12, 6, 6,      	  	   //+13 
; 							
; 							7,1, 7,2,						   //+2
; 							
; 							6, 0x11, 6, 7,	
; 							
; 							
; /*							7, 1,    7, 2,    7, 3,    7, 4,    7, 5,  
; 							7, 0x11, 7, 0x12, 7, 0x13, 7, 0x15, 7, 0x16,  
; 							7, 0x17, 7, 0x18, 7, 0x19, 7, 6,    7, 7,
; 							7, 0x1A, 7, 0x1B, 7, 0x14, 
; */							2, 0x16,	2,    0x15,					
; 							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
; 							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
; 							
; 							
; 							
; 							0x02, 0x11, 0x02, 0x12, 0x02, 0x13, 0x02, 0x0E, 
; 							6, 0x14, 6, 0x17, 6, 0x16, 6, 0x13,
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
; 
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
; unsigned char metadata_change = 0, table[NO_OF_METADATA_PARAMETERS], check_metadata_change = YES;
; unsigned char dolbye_config, originator_id, revision_id, framerate;
; unsigned char pdolbye_config, poriginator_id, prevision_id, pframerate;
; 
; 		
; 							
; /******************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 353
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X19
	xjmp L5
X19:
X0:
	.dbline 353
	.dbline 354
;  	if (check_metadata_change)
	lds R2,_check_metadata_change
	tst R2
	breq L7
X1:
	.dbline 355
; 	   CHECK_METADATA_PARAMETERS_CHANGED();
	xcall _CHECK_METADATA_PARAMETERS_CHANGED
L7:
	.dbline 357
; 	
; 	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L9
X2:
	.dbline 357
	.dbline 358
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 359
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 360
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 362
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 363
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L11
X3:
	.dbline 363
	.dbline 364
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 365
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 366
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 368
; 	   //signal_status_change = YES;
; 	   }
	xjmp L12
L11:
	.dbline 369
;     else if ((psd != sd) || (phd != hd) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)){
	lds R2,_sd
	lds R3,_psd
	cp R3,R2
	brne L20
X4:
	lds R2,_hd
	lds R3,_phd
	cp R3,R2
	brne L20
X5:
	lds R2,_frame_rate_50
	lds R3,_pframe_rate_50
	cp R3,R2
	brne L20
X6:
	lds R2,_frame_rate_60
	lds R3,_pframe_rate_60
	cp R3,R2
	brne L20
X7:
	lds R2,_lock1080
	lds R3,_plock1080
	cp R3,R2
	brne L20
X8:
	lds R2,_lock720
	lds R3,_plock720
	cp R3,R2
	brne L20
X9:
	lds R2,_lock60_5994
	lds R3,_plock60_5994
	cp R3,R2
	breq L13
X10:
L20:
	.dbline 369
	.dbline 370
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 371
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 372
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 373
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 374
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 375
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 376
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 377
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 378
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 379
; 	   } 
	xjmp L14
L13:
	.dbline 380
; 	else if ((pline_number_LSB != line_number_LSB) || (pline_number_MSB != line_number_MSB)){
	lds R2,_line_number_LSB
	lds R3,_pline_number_LSB
	cp R3,R2
	brne L23
X11:
	lds R2,_line_number_MSB
	lds R3,_pline_number_MSB
	cp R3,R2
	breq L21
X12:
L23:
	.dbline 380
	.dbline 381
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 382
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 383
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 384
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 385
; 	   } 
	xjmp L22
L21:
	.dbline 386
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L24
X13:
	.dbline 386
	.dbline 387
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 388
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 389
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 390
; 	   }
	xjmp L25
L24:
	.dbline 391
; 	else if (metadata_change != 0){
	lds R2,_metadata_change
	tst R2
	breq L26
X14:
	.dbline 391
	.dbline 392
; 	   check_metadata_change = NO;
	clr R2
	sts _check_metadata_change,R2
	.dbline 393
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 394
; 	   parameter_refresh = table[metadata_change];
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _parameter_refresh,R2
	.dbline 395
; 	   metadata_change--;
	lds R24,_metadata_change
	subi R24,1
	sts _metadata_change,R24
	.dbline 396
; 	   if (metadata_change == NO)
	tst R24
	brne L27
X15:
	.dbline 397
; 	   	  check_metadata_change = YES;
	ldi R24,1
	sts _check_metadata_change,R24
	.dbline 398
; 	   }
	xjmp L27
L26:
	.dbline 399
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L30
X16:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L30
X17:
	.dbline 399
	.dbline 400
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,19
	brlo L32
X18:
	.dbline 401
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L33
L32:
	.dbline 403
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L33:
	.dbline 404
; 	   }
L30:
L27:
L25:
L22:
L14:
L12:
L10:
	.dbline 405
;  	}
L5:
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CHECK_METADATA_PARAMETERS_CHANGED _CHECK_METADATA_PARAMETERS_CHANGED fV
;              n -> R16
	.even
_CHECK_METADATA_PARAMETERS_CHANGED::
	.dbline -1
	.dbline 409
; }
; /***************************************************************/
; void CHECK_METADATA_PARAMETERS_CHANGED(void)
; {
	.dbline 412
;  unsigned char n;
;  
;  metadata_change = 0;
	clr R2
	sts _metadata_change,R2
	.dbline 414
;  
;  if (dolbye_config != pdolbye_config){
	lds R2,_pdolbye_config
	lds R3,_dolbye_config
	cp R3,R2
	breq L35
X20:
	.dbline 414
	.dbline 415
;  	table[metadata_change] = DOLBYE_CONFIG;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 416
; 	metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 417
; 	pdolbye_config = dolbye_config;
	lds R2,_dolbye_config
	sts _pdolbye_config,R2
	.dbline 418
; 	}
L35:
	.dbline 419
;  if (framerate != pframerate){
	lds R2,_pframerate
	lds R3,_framerate
	cp R3,R2
	breq L37
X21:
	.dbline 419
	.dbline 420
;  	table[metadata_change] = FRAMERATE;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,19
	std z+0,R24
	.dbline 421
; 	metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 422
; 	pframerate = framerate;
	lds R2,_framerate
	sts _pframerate,R2
	.dbline 423
; 	}
L37:
	.dbline 436
; /* if (originator_id != poriginator_id){
;  	table[metadata_change] = ORIGINATOR_ID;
; 	metadata_change++;
; 	poriginator_id = originator_id;
; 	}
;  if (revision_id != prevision_id){
;  	table[metadata_change] = REVISION_ID;
; 	metadata_change++;
; 	prevision_id = revision_id;
; 	}*/
;  
;  
;  n = 0;
	clr R16
	xjmp L40
L39:
	.dbline 437
;  while (n < MAX_PROGRAMS){
	.dbline 438
;  	 if (AC3_Program[n].datarate != pAC3_Program[n].datarate){
	ldi R24,18
	mul R24,R16
	ldi R24,<_pAC3_Program+1
	ldi R25,>_pAC3_Program+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+1
	ldi R25,>_AC3_Program+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L42
X22:
	.dbline 438
	.dbline 439
; 	 	table[metadata_change] = DATARATE;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 440
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 441
; 		pAC3_Program[n].datarate = AC3_Program[n].datarate;
	ldi R24,18
	mul R24,R16
	ldi R24,<_AC3_Program+1
	ldi R25,>_AC3_Program+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+1
	ldi R25,>_pAC3_Program+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 442
; 		break;
	xjmp L41
L42:
	.dbline 444
; 		}
; 	 n++;
	inc R16
	.dbline 445
; 	 }
L40:
	.dbline 437
	cpi R16,8
	brsh X46
	xjmp L39
X46:
X23:
L41:
	.dbline 447
; 	 
;  n = 0;
	clr R16
	xjmp L49
L48:
	.dbline 448
;  while (n < MAX_PROGRAMS){
	.dbline 449
;  	 if (AC3_Program[n].acmod != pAC3_Program[n].acmod){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+2
	ldi R25,>_pAC3_Program+2
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+2
	ldi R25,>_AC3_Program+2
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L51
X24:
	.dbline 449
	.dbline 450
; 	 	table[metadata_change] = ACMOD;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 451
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 452
; 		pAC3_Program[n].acmod = AC3_Program[n].acmod;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+2
	ldi R25,>_AC3_Program+2
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+2
	ldi R25,>_pAC3_Program+2
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 453
; 		break;
	xjmp L50
L51:
	.dbline 455
; 		}
; 	 n++;
	inc R16
	.dbline 456
; 	 }
L49:
	.dbline 448
	cpi R16,8
	brsh X47
	xjmp L48
X47:
X25:
L50:
	.dbline 458
; 	 
;  n = 0;
	clr R16
	xjmp L58
L57:
	.dbline 459
;  while (n < MAX_PROGRAMS){
	.dbline 460
;  	 if (AC3_Program[n].lfeon != pAC3_Program[n].lfeon){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+7
	ldi R25,>_pAC3_Program+7
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+7
	ldi R25,>_AC3_Program+7
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L60
X26:
	.dbline 460
	.dbline 461
; 	 	table[metadata_change] = LFEON;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 462
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 463
; 		pAC3_Program[n].lfeon = AC3_Program[n].lfeon;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+7
	ldi R25,>_AC3_Program+7
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+7
	ldi R25,>_pAC3_Program+7
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 464
; 		break;
	xjmp L59
L60:
	.dbline 466
; 		}
; 	 n++;
	inc R16
	.dbline 467
; 	 }
L58:
	.dbline 459
	cpi R16,8
	brsh X48
	xjmp L57
X48:
X27:
L59:
	.dbline 469
; 
;  n = 0;
	clr R16
	xjmp L67
L66:
	.dbline 470
;  while (n < MAX_PROGRAMS){
	.dbline 471
;  	 if (AC3_Program[n].clev != pAC3_Program[n].clev){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+4
	ldi R25,>_pAC3_Program+4
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+4
	ldi R25,>_AC3_Program+4
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L69
X28:
	.dbline 471
	.dbline 472
; 	 	table[metadata_change] = CLEV;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 473
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 474
; 		pAC3_Program[n].clev = AC3_Program[n].clev;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+4
	ldi R25,>_AC3_Program+4
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+4
	ldi R25,>_pAC3_Program+4
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 475
; 		break;
	xjmp L68
L69:
	.dbline 477
; 		}
; 	 n++;
	inc R16
	.dbline 478
; 	 }
L67:
	.dbline 470
	cpi R16,8
	brsh X49
	xjmp L66
X49:
X29:
L68:
	.dbline 480
;   
;  n = 0;
	clr R16
	xjmp L76
L75:
	.dbline 481
;  while (n < MAX_PROGRAMS){
	.dbline 482
;  	 if (AC3_Program[n].slev != pAC3_Program[n].slev){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+5
	ldi R25,>_pAC3_Program+5
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+5
	ldi R25,>_AC3_Program+5
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L78
X30:
	.dbline 482
	.dbline 483
; 	 	table[metadata_change] = SLEV;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 484
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 485
; 		pAC3_Program[n].slev = AC3_Program[n].slev;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+5
	ldi R25,>_AC3_Program+5
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+5
	ldi R25,>_pAC3_Program+5
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 486
; 		break;
	xjmp L77
L78:
	.dbline 488
; 		}
; 	 n++;
	inc R16
	.dbline 489
; 	 }
L76:
	.dbline 481
	cpi R16,8
	brsh X50
	xjmp L75
X50:
X31:
L77:
	.dbline 491
;  
;  n = 0;
	clr R16
	xjmp L85
L84:
	.dbline 492
;  while (n < MAX_PROGRAMS){
	.dbline 493
;  	 if (AC3_Program[n].dialnorm != pAC3_Program[n].dialnorm){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+8
	ldi R25,>_pAC3_Program+8
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+8
	ldi R25,>_AC3_Program+8
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L87
X32:
	.dbline 493
	.dbline 494
; 	 	table[metadata_change] = DIALNORM;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 495
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 496
; 		pAC3_Program[n].dialnorm = AC3_Program[n].dialnorm;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+8
	ldi R25,>_AC3_Program+8
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+8
	ldi R25,>_pAC3_Program+8
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 497
; 		break;
	xjmp L86
L87:
	.dbline 499
; 		}
; 	 n++;
	inc R16
	.dbline 500
; 	 }
L85:
	.dbline 492
	cpi R16,8
	brsh X51
	xjmp L84
X51:
X33:
L86:
	.dbline 502
;  
;  n = 0;
	clr R16
	xjmp L94
L93:
	.dbline 503
;  while (n < MAX_PROGRAMS){
	.dbline 504
;  	 if (AC3_Program[n].xbsi1e != pAC3_Program[n].xbsi1e){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+12
	ldi R25,>_pAC3_Program+12
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+12
	ldi R25,>_AC3_Program+12
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L96
X34:
	.dbline 504
	.dbline 505
; 	 	table[metadata_change] = EXTENDED_BIT;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,12
	std z+0,R24
	.dbline 506
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 507
; 		pAC3_Program[n].xbsi1e = AC3_Program[n].xbsi1e;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+12
	ldi R25,>_AC3_Program+12
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+12
	ldi R25,>_pAC3_Program+12
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 508
; 		break;
	xjmp L95
L96:
	.dbline 510
; 		}
; 	 n++;
	inc R16
	.dbline 511
; 	 }
L94:
	.dbline 503
	cpi R16,8
	brsh X52
	xjmp L93
X52:
X35:
L95:
	.dbline 513
;  
;  n = 0;
	clr R16
	xjmp L103
L102:
	.dbline 514
;  while (n < MAX_PROGRAMS){
	.dbline 515
;  	 if (AC3_Program[n].dmixmod != pAC3_Program[n].dmixmod){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+13
	ldi R25,>_pAC3_Program+13
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+13
	ldi R25,>_AC3_Program+13
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L105
X36:
	.dbline 515
	.dbline 516
; 	 	table[metadata_change] = PREFERRED_DOWN;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,13
	std z+0,R24
	.dbline 517
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 518
; 		pAC3_Program[n].dmixmod = AC3_Program[n].dmixmod;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+13
	ldi R25,>_AC3_Program+13
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+13
	ldi R25,>_pAC3_Program+13
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 519
; 		break;
	xjmp L104
L105:
	.dbline 521
; 		}
; 	 n++;
	inc R16
	.dbline 522
; 	 }
L103:
	.dbline 514
	cpi R16,8
	brsh X53
	xjmp L102
X53:
X37:
L104:
	.dbline 524
; 	 
;  n = 0;
	clr R16
	xjmp L112
L111:
	.dbline 525
;  while (n < MAX_PROGRAMS){
	.dbline 526
;  	 if (AC3_Program[n].ltrt_clev != pAC3_Program[n].ltrt_clev){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+14
	ldi R25,>_pAC3_Program+14
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+14
	ldi R25,>_AC3_Program+14
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L114
X38:
	.dbline 526
	.dbline 527
; 	 	table[metadata_change] = LTRT_CLEV;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,14
	std z+0,R24
	.dbline 528
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 529
; 		pAC3_Program[n].ltrt_clev = AC3_Program[n].ltrt_clev;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+14
	ldi R25,>_AC3_Program+14
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+14
	ldi R25,>_pAC3_Program+14
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 530
; 		break;
	xjmp L113
L114:
	.dbline 532
; 		}
; 	 n++;
	inc R16
	.dbline 533
; 	 }
L112:
	.dbline 525
	cpi R16,8
	brsh X54
	xjmp L111
X54:
X39:
L113:
	.dbline 535
; 
;  n = 0;
	clr R16
	xjmp L121
L120:
	.dbline 536
;  while (n < MAX_PROGRAMS){
	.dbline 537
;  	 if (AC3_Program[n].ltrt_slev != pAC3_Program[n].ltrt_slev){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+15
	ldi R25,>_pAC3_Program+15
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+15
	ldi R25,>_AC3_Program+15
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L123
X40:
	.dbline 537
	.dbline 538
; 	 	table[metadata_change] = LTRT_SLEV;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,15
	std z+0,R24
	.dbline 539
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 540
; 		pAC3_Program[n].ltrt_slev = AC3_Program[n].ltrt_slev;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+15
	ldi R25,>_AC3_Program+15
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+15
	ldi R25,>_pAC3_Program+15
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 541
; 		break;
	xjmp L122
L123:
	.dbline 543
; 		}
; 	 n++;
	inc R16
	.dbline 544
; 	 }
L121:
	.dbline 536
	cpi R16,8
	brsh X55
	xjmp L120
X55:
X41:
L122:
	.dbline 546
;  
;  n = 0;
	clr R16
	xjmp L130
L129:
	.dbline 547
;  while (n < MAX_PROGRAMS){
	.dbline 548
;  	 if (AC3_Program[n].loro_clev != pAC3_Program[n].loro_clev){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+16
	ldi R25,>_pAC3_Program+16
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+16
	ldi R25,>_AC3_Program+16
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L132
X42:
	.dbline 548
	.dbline 549
; 	 	table[metadata_change] = LORO_CLEV;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 550
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 551
; 		pAC3_Program[n].loro_clev = AC3_Program[n].loro_clev;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+16
	ldi R25,>_AC3_Program+16
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+16
	ldi R25,>_pAC3_Program+16
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 552
; 		break;
	xjmp L131
L132:
	.dbline 554
; 		}
; 	 n++;
	inc R16
	.dbline 555
; 	 }
L130:
	.dbline 547
	cpi R16,8
	brsh X56
	xjmp L129
X56:
X43:
L131:
	.dbline 557
;  
;  n = 0;
	clr R16
	xjmp L139
L138:
	.dbline 558
;  while (n < MAX_PROGRAMS){
	.dbline 559
;  	 if (AC3_Program[n].loro_slev != pAC3_Program[n].loro_slev){
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_pAC3_Program+17
	ldi R25,>_pAC3_Program+17
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_AC3_Program+17
	ldi R25,>_AC3_Program+17
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	cp R3,R2
	breq L141
X44:
	.dbline 559
	.dbline 560
; 	 	table[metadata_change] = LORO_SLEV;
	ldi R24,<_table
	ldi R25,>_table
	lds R30,_metadata_change
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,17
	std z+0,R24
	.dbline 561
; 		metadata_change++;
	lds R24,_metadata_change
	subi R24,255    ; addi 1
	sts _metadata_change,R24
	.dbline 562
; 		pAC3_Program[n].loro_slev = AC3_Program[n].loro_slev;
	ldi R24,18
	mul R24,R16
	movw R18,R0
	ldi R24,<_AC3_Program+17
	ldi R25,>_AC3_Program+17
	movw R30,R18
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_pAC3_Program+17
	ldi R25,>_pAC3_Program+17
	movw R30,R18
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 563
; 		break;
	xjmp L140
L141:
	.dbline 565
; 		}
; 	 n++;
	inc R16
	.dbline 566
; 	 }
L139:
	.dbline 558
	cpi R16,8
	brsh X57
	xjmp L138
X57:
X45:
L140:
	.dbline -2
L34:
	.dbline 0 ; func end
	ret
	.dbsym r n 16 c
	.dbend
	.dbfunc e DATA_SETUP _DATA_SETUP fV
;           temp -> R20
	.even
_DATA_SETUP::
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 573
;  
;  } 
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 615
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
; /*   *(Response47_Message + 0) = 0x00;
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
	.dbline 616
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 617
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
	.dbline 619
; 
;    WDR();
	wdr
	.dbline 621
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 622
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 623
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
	.dbline 625
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,70
	.dbline 626
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 627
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
	.dbline 629
; 
;    temp = sizeof(Menu4OID_Message);
	ldi R20,8
	.dbline 630
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 631
;    Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu4OID
	lds R19,_Menu4OID+1
	ldi R16,<_Menu4OID_Message
	ldi R17,>_Menu4OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu4OID+2+1,R11
	sts _Menu4OID+2,R10
	.dbline 649
; 
;   
; #ifndef RAW_DATA   
;    temp = sizeof(Menu3OID_Message);
;    Menu3OID.length = temp;
;    Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);
; 
;     temp = sizeof(Menu5OID_Message);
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
	ldi R20,106
	.dbline 650
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 651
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
	.dbline 653
;    
;    WDR();
	wdr
	.dbline 661
;    
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;    
;    WDR();
	wdr
	.dbline 667
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 784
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
	.dbline 785
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 786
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
	.dbline 792
; 
; /*   temp = sizeof(Response52_Message);
;    Response52.length = temp;
;    Response52.CRC = getMessageCrc(Response52_Message, Response52.length, 0);
; */
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 793
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 794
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
	.dbline 796
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 797
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 798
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
	.dbline 800
; 
;    temp = sizeof(Response55_Message);
	.dbline 801
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 802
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
	.dbline 804
; 
;    temp = sizeof(Response56_Message);
	ldi R20,12
	.dbline 805
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 806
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
	.dbline 808
; 
;    temp = sizeof(Response57_Message);
	ldi R20,10
	.dbline 809
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 810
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
L147:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	st -y,R10
	sbiw R28,5
	.dbline -1
	.dbline 815
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 816
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X126
	xjmp L160
X126:
X58:
	.dbline 816
	.dbline 817
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 818
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L162
X59:
	lds R2,_start_parameter_dump
	tst R2
	brne L162
X60:
	.dbline 818
	.dbline 820
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 821
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 823
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 824
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 825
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
	.dbline 827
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
	.dbline 830
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 831
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 832
; 	   	  }
	xjmp L161
L162:
	.dbline 833
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X127
	xjmp L165
X127:
X61:
	.dbline 833
	.dbline 834
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 835
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 837
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 838
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X128
	xjmp L167
X128:
X62:
	.dbline 838
	.dbline 839
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 841
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 842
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
	.dbline 844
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
	.dbline 845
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
	.dbline 847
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
	.dbline 849
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L176
X63:
	.dbline 849
	.dbline 850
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
	.dbline 851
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
	.dbline 852
; 			   	  	 }
	xjmp L168
L176:
	.dbline 853
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L182
X64:
	.dbline 853
	.dbline 854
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
	.dbline 855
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
	.dbline 856
; 			   	  	   }
	xjmp L168
L182:
	.dbline 857
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L188
X65:
	.dbline 857
	.dbline 858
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
	.dbline 859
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
	.dbline 860
; 			   	  	   }
	xjmp L168
L188:
	.dbline 861
; 			   	  else{
	.dbline 862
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
	.dbline 863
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
	.dbline 864
; 			   	  	   }
	.dbline 865
; 			   }
	xjmp L168
L167:
	.dbline 867
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X129
	xjmp L198
X129:
X66:
	.dbline 867
	.dbline 868
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 869
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 870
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
	.dbline 872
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
	.dbline 873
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
	.dbline 875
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
	.dbline 877
; 		 	   // value
; 		 	   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L207
X67:
	.dbline 877
	.dbline 878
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
	.dbline 879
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
	.dbline 880
; 			   	  	 }
	xjmp L199
L207:
	.dbline 881
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L213
X68:
	.dbline 881
	.dbline 882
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
	.dbline 883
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
	.dbline 884
; 			   	  	   }
	xjmp L199
L213:
	.dbline 885
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L219
X69:
	.dbline 885
	.dbline 886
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
	.dbline 887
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
	.dbline 888
; 			   	  	   }
	xjmp L199
L219:
	.dbline 889
; 			   	  else{
	.dbline 890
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
	.dbline 891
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
	.dbline 892
; 			   	  	   }
	.dbline 893
; 			   }
	xjmp L199
L198:
	.dbline 1083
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
	breq X130
	xjmp L229
X130:
X70:
	.dbline 1083
	.dbline 1084
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1085
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1086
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
	.dbline 1088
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
	.dbline 1089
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
	.dbline 1091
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
	.dbline 1093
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
	.dbline 1094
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
	.dbline 1095
; 			   }
	xjmp L230
L229:
	.dbline 1096
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X131
	xjmp L242
X131:
X71:
	.dbline 1096
	.dbline 1097
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1098
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1099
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
	.dbline 1101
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
	.dbline 1102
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
	.dbline 1104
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
	.dbline 1106
; 		 	   // value
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L251
X72:
	.dbline 1106
	.dbline 1107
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
	.dbline 1108
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // DOLBY E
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
	.dbline 1109
; 			   	  }
	xjmp L243
L251:
	.dbline 1110
; 			   else{ 
	.dbline 1111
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
	.dbline 1112
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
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
	.dbline 1113
; 			   	  }
	.dbline 1114
; 			   }
	xjmp L243
L242:
	.dbline 1116
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X132
	xjmp L261
X132:
X73:
	.dbline 1116
	.dbline 1117
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1118
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1119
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
	.dbline 1121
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
	.dbline 1122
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
	.dbline 1124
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
	.dbline 1126
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L270
X74:
	.dbline 1126
	.dbline 1128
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
	.dbline 1129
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
	.dbline 1135
; 				  	/* }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L262
L270:
	.dbline 1136
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X133
	xjmp L276
X133:
X75:
	.dbline 1136
	.dbline 1142
; /*			   	  if (sdi_alarm == NO){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X134
	xjmp L278
X134:
X76:
	.dbline 1142
	.dbline 1143
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L280
X77:
	.dbline 1143
	.dbline 1144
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
	.dbline 1145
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
	.dbline 1146
; 				  	 	}
	xjmp L262
L280:
	.dbline 1147
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L286
X78:
	lds R2,_lock60_5994
	tst R2
	brne L286
X79:
	.dbline 1147
	.dbline 1148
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
	.dbline 1149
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
	.dbline 1150
; 				  	 	  }
	xjmp L262
L286:
	.dbline 1151
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X135
	xjmp L262
X135:
X80:
	lds R24,_lock60_5994
	cpi R24,1
	breq X136
	xjmp L262
X136:
X81:
	.dbline 1151
	.dbline 1152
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
	.dbline 1153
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
	.dbline 1154
; 				  	 	  }
	.dbline 1155
; 			   	  	 }
	xjmp L262
L278:
	.dbline 1156
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X137
	xjmp L298
X137:
X82:
	.dbline 1156
	.dbline 1157
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L300
X83:
	lds R2,_lock60_5994
	tst R2
	brne L300
X84:
	.dbline 1157
	.dbline 1158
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
	.dbline 1159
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
	.dbline 1160
; 				  	 	}
	xjmp L262
L300:
	.dbline 1161
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X138
	xjmp L262
X138:
X85:
	lds R24,_lock60_5994
	cpi R24,1
	breq X139
	xjmp L262
X139:
X86:
	.dbline 1161
	.dbline 1162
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
	.dbline 1163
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
	.dbline 1164
; 				  	 	}
	.dbline 1165
; 			   	  	 }
	xjmp L262
L298:
	.dbline 1166
; 				  else{
	.dbline 1167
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
	.dbline 1168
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
	.dbline 1169
; 				  	 }	
	.dbline 1171
; 				  //}
; 				  }
	xjmp L262
L276:
	.dbline 1172
; 			   else{
	.dbline 1174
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
	.dbline 1175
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
	.dbline 1181
; 				 /* 	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 1182
; 			   }
	xjmp L262
L261:
	.dbline 1212
; /*		    else if (parameter_refresh == SIGNAL_STATUS){
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
; 	   		   	 length = 6;
; 		 		 frame_count = 0;
; 		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 		 // OID for which the value will be provided
; 		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x04; //0x02
; 				 // data field length  = 2
; 		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
; 			   	 	}
; 				 else if (aes1_lock == NO_LOCK){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
; 			   	 	}
; 				 else if (aes2_lock == NO_LOCK){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
; 			   	 	}
; 				 else{
; 			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
; 			   	 	}
; 			     }*/
; 			
; 			else if (parameter_refresh == DATARATE){ 
	lds R24,_parameter_refresh
	cpi R24,8
	breq X140
	xjmp L320
X140:
X87:
	.dbline 1212
	.dbline 1213
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1214
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1215
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1216
; 			   MOb_buffer[mob_temp].buffer[2] = 4;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1218
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L326
X88:
	.dbline 1218
	.dbline 1219
; 			   	  MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
	.dbline 1220
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1221
; 			   	  }
L326:
	.dbline 1223
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	sts _frame_count,R16
	.dbline 1224
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X141
	xjmp L321
X141:
X89:
	.dbline 1225
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1226
; 		 	   }
	xjmp L321
L320:
	.dbline 1228
; 			
; 			else if (parameter_refresh == ACMOD){ 
	lds R24,_parameter_refresh
	cpi R24,6
	breq X142
	xjmp L330
X142:
X90:
	.dbline 1228
	.dbline 1229
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1230
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1231
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1232
; 			   MOb_buffer[mob_temp].buffer[2] = 2;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1234
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L336
X91:
	.dbline 1234
	.dbline 1235
; 			   	  MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
	.dbline 1236
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1237
; 			   	  }
L336:
	.dbline 1239
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	sts _frame_count,R16
	.dbline 1240
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X143
	xjmp L331
X143:
X92:
	.dbline 1241
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1242
; 		 	   }
	xjmp L331
L330:
	.dbline 1244
; 			
; 			else if (parameter_refresh == LFEON){ 
	lds R24,_parameter_refresh
	cpi R24,7
	breq X144
	xjmp L340
X144:
X93:
	.dbline 1244
	.dbline 1245
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1246
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1247
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1248
; 			   MOb_buffer[mob_temp].buffer[2] = 3;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1250
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L346
X94:
	.dbline 1250
	.dbline 1251
; 			   	  MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
	.dbline 1252
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1253
; 			   	  }
L346:
	.dbline 1255
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1256
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X145
	xjmp L341
X145:
X95:
	.dbline 1257
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1258
; 		 	   }
	xjmp L341
L340:
	.dbline 1259
; 			else if (parameter_refresh == CLEV){ 
	lds R24,_parameter_refresh
	cpi R24,9
	breq X146
	xjmp L350
X146:
X96:
	.dbline 1259
	.dbline 1260
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1261
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1262
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1263
; 			   MOb_buffer[mob_temp].buffer[2] = 5;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,5
	std z+0,R24
	.dbline 1265
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L356
X97:
	.dbline 1265
	.dbline 1266
; 			   	  MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
	.dbline 1267
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1268
; 			   	  }
L356:
	.dbline 1270
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1271
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X147
	xjmp L351
X147:
X98:
	.dbline 1272
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1273
; 		 	   }
	xjmp L351
L350:
	.dbline 1275
; 			
; 			else if (parameter_refresh == SLEV){ 
	lds R24,_parameter_refresh
	cpi R24,10
	breq X148
	xjmp L360
X148:
X99:
	.dbline 1275
	.dbline 1276
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1277
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1278
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1279
; 			   MOb_buffer[mob_temp].buffer[2] = 6;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1281
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L366
X100:
	.dbline 1281
	.dbline 1282
; 			   	  MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
	.dbline 1283
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1284
; 			   	  }
L366:
	.dbline 1286
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1287
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X149
	xjmp L361
X149:
X101:
	.dbline 1288
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1289
; 		 	   }
	xjmp L361
L360:
	.dbline 1290
; 			else if (parameter_refresh == DIALNORM){ 
	lds R24,_parameter_refresh
	cpi R24,11
	breq X150
	xjmp L370
X150:
X102:
	.dbline 1290
	.dbline 1291
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1292
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1293
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1294
; 			   MOb_buffer[mob_temp].buffer[2] = 7;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 1296
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L376
X103:
	.dbline 1296
	.dbline 1297
; 			   	  MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
	.dbline 1298
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1299
; 			   	  }
L376:
	.dbline 1301
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1302
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X151
	xjmp L371
X151:
X104:
	.dbline 1303
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1304
; 		 	   }
	xjmp L371
L370:
	.dbline 1305
; 			else if (parameter_refresh == EXTENDED_BIT){ 
	lds R24,_parameter_refresh
	cpi R24,12
	breq X152
	xjmp L380
X152:
X105:
	.dbline 1305
	.dbline 1306
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1307
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1308
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1309
; 			   MOb_buffer[mob_temp].buffer[2] = 0x11;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,17
	std z+0,R24
	.dbline 1311
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L386
X106:
	.dbline 1311
	.dbline 1312
; 			   	  MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11);
	ldi R18,17
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
	.dbline 1313
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1314
; 			   	  }
L386:
	.dbline 1316
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1317
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X153
	xjmp L381
X153:
X107:
	.dbline 1318
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1319
; 		 	   }
	xjmp L381
L380:
	.dbline 1320
; 			else if (parameter_refresh == PREFERRED_DOWN){ 
	lds R24,_parameter_refresh
	cpi R24,13
	breq X154
	xjmp L390
X154:
X108:
	.dbline 1320
	.dbline 1321
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1322
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1323
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1324
; 			   MOb_buffer[mob_temp].buffer[2] = 0x12;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 1326
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L396
X109:
	.dbline 1326
	.dbline 1327
; 			   	  MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x12);
	ldi R18,18
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
	.dbline 1328
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1329
; 			   	  }
L396:
	.dbline 1331
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1332
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X155
	xjmp L391
X155:
X110:
	.dbline 1333
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1334
; 		 	   }
	xjmp L391
L390:
	.dbline 1335
; 			else if (parameter_refresh == LTRT_CLEV){ 
	lds R24,_parameter_refresh
	cpi R24,14
	breq X156
	xjmp L400
X156:
X111:
	.dbline 1335
	.dbline 1336
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1337
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1338
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1339
; 			   MOb_buffer[mob_temp].buffer[2] = 0x18;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,24
	std z+0,R24
	.dbline 1341
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L406
X112:
	.dbline 1341
	.dbline 1342
; 			   	  MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18);
	ldi R18,24
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
	.dbline 1343
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1344
; 			   	  }
L406:
	.dbline 1346
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1347
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X157
	xjmp L401
X157:
X113:
	.dbline 1348
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1349
; 		 	   }
	xjmp L401
L400:
	.dbline 1351
; 			
; 			else if (parameter_refresh == LTRT_SLEV){ 
	lds R24,_parameter_refresh
	cpi R24,15
	breq X158
	xjmp L410
X158:
X114:
	.dbline 1351
	.dbline 1352
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1353
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1354
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1355
; 			   MOb_buffer[mob_temp].buffer[2] = 0x19;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,25
	std z+0,R24
	.dbline 1357
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L416
X115:
	.dbline 1357
	.dbline 1358
; 			   	  MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19);
	ldi R18,25
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
	.dbline 1359
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1360
; 			   	  }
L416:
	.dbline 1362
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1363
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X159
	xjmp L411
X159:
X116:
	.dbline 1364
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1365
; 		 	   }
	xjmp L411
L410:
	.dbline 1367
; 			
; 			else if (parameter_refresh == LORO_CLEV){ 
	lds R24,_parameter_refresh
	cpi R24,16
	breq X160
	xjmp L420
X160:
X117:
	.dbline 1367
	.dbline 1368
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1369
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1370
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1371
; 			   MOb_buffer[mob_temp].buffer[2] = 0x1A;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,26
	std z+0,R24
	.dbline 1373
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L426
X118:
	.dbline 1373
	.dbline 1374
; 			   	  MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A);
	ldi R18,26
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
	.dbline 1375
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1376
; 			   	  }
L426:
	.dbline 1378
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1379
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X161
	xjmp L421
X161:
X119:
	.dbline 1380
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1381
; 		 	   }
	xjmp L421
L420:
	.dbline 1383
; 			
; 			else if (parameter_refresh == LORO_SLEV){ 
	lds R24,_parameter_refresh
	cpi R24,17
	breq X162
	xjmp L430
X162:
X120:
	.dbline 1383
	.dbline 1384
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1385
; 	   		   mob_temp = NO_MOb_buffers-1;
	ldi R24,14
	sts _mob_temp,R24
	.dbline 1386
; 			   MOb_buffer[mob_temp].buffer[1] = 6;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1387
; 			   MOb_buffer[mob_temp].buffer[2] = 0x1B;
	lds R2,_mob_temp
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 1389
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L436
X121:
	.dbline 1389
	.dbline 1390
; 			   	  MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B);
	ldi R18,27
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
	.dbline 1391
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1392
; 			   	  }
L436:
	.dbline 1394
; 			
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1395
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X163
	xjmp L431
X163:
X122:
	.dbline 1396
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1397
; 		 	   }
	xjmp L431
L430:
	.dbline 1399
; 			
; 			else if (parameter_refresh == DOLBYE_CONFIG){ 
	lds R24,_parameter_refresh
	cpi R24,18
	breq X164
	xjmp L440
X164:
X123:
	.dbline 1399
	.dbline 1400
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1401
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1402
; 			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1404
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
	.dbline 1405
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x10;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 1407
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
	.dbline 1409
; 		 	   // value
; 		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1410
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = dolbye_config;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_dolbye_config
	std z+0,R2
	.dbline 1411
; 			   }
	xjmp L441
L440:
	.dbline 1413
; 			
; 			else if (parameter_refresh == FRAMERATE){ 
	lds R24,_parameter_refresh
	cpi R24,19
	breq X165
	xjmp L453
X165:
X124:
	.dbline 1413
	.dbline 1414
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1415
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1416
; 			   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1418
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
	.dbline 1419
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x14;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,20
	std z+0,R24
	.dbline 1421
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
	.dbline 1423
; 		 	   // value
; 		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1424
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = framerate;  // DOLBY AC3
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_framerate
	std z+0,R2
	.dbline 1425
; 			   }
L453:
L441:
L431:
L421:
L411:
L401:
L391:
L381:
L371:
L361:
L351:
L341:
L331:
L321:
L262:
L243:
L230:
L199:
L168:
	.dbline 1453
; 			
; /*			else if (parameter_refresh == ORIGINATOR_ID){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x16;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = originator_id;  // DOLBY AC3
; 			   }
; 			
; 			else if (parameter_refresh == REVISION_ID){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x15;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = revision_id;  // DOLBY AC3
; 			   }
; */			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1454
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1456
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
	.dbline 1458
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1459
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1462
; 	   
; 	   		
; 			}
	xjmp L161
L165:
	.dbline 1463
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L161
X125:
	.dbline 1463
	.dbline 1464
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1466
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1467
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1469
; 	   
; 			}
	.dbline 1471
; 	   
; 	}
	xjmp L161
L160:
	.dbline 1472
;  else{
	.dbline 1473
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1474
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1475
; 	 }
L161:
	.dbline -2
L159:
	.dbline 0 ; func end
	adiw R28,5
	ld R10,y+
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L2383:
	.word `L2294
	.word `L469
	.word `L472
	.word `L479
	.word `L487
	.word `L469
	.word `L889
	.word `L1964
	.word `L469
	.word `L2290
	.word `L2292
	.word `L469
	.word `L469
	.word `L2180
	.word `L2198
	.word `L2222
	.word `L2264
	.word `L469
	.word `L469
	.word `L2296
	.word `L2298
	.word `L2300
	.word `L469
	.word `L2302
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
	.dbline 1479
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1483
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1484
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X584
	xjmp L469
X584:
X166:
	ldi R24,90
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X585
	xjmp L469
X585:
X167:
	ldi R24,<L2383
	ldi R25,>L2383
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
X168:
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
	.dbline 1484
L472:
	.dbline 1486
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1487
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1488
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1489
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1492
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
	.dbline 1494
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
	.dbline 1495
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
	.dbline 1498
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L470
L479:
	.dbline 1500
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1502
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
	brne L480
X169:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L480
X170:
	.dbline 1502
	.dbline 1503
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
	.dbline 1504
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1505
; 			}
	xjmp L470
L480:
	.dbline 1506
; 		 else{
	.dbline 1508
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1509
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1511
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
	.dbline 1512
; 		 	 }
	.dbline 1513
; 		 break;
	xjmp L470
L487:
	.dbline 1515
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1516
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
	breq X586
	xjmp L488
X586:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L488
X172:
	.dbline 1516
	.dbline 1517
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L494
X173:
	.dbline 1517
	.dbline 1518
; 			   MESSAGE_CREATOR_PARAMETER_22();
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 1519
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1520
; 			   }
L494:
	.dbline 1522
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
	.dbline 1523
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1524
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X587
	xjmp L470
X587:
X174:
	.dbline 1525
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1526
; 		 	}
	xjmp L470
L488:
	.dbline 1527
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
	breq X588
	xjmp L498
X588:
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L498
X176:
	.dbline 1527
	.dbline 1528
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L504
X177:
	.dbline 1528
	.dbline 1529
; 			   MESSAGE_CREATOR_PARAMETER_23();
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 1530
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1531
; 			   }
L504:
	.dbline 1533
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
	.dbline 1534
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1535
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X589
	xjmp L470
X589:
X178:
	.dbline 1536
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1537
; 		 	}
	xjmp L470
L498:
	.dbline 1538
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
	breq X590
	xjmp L508
X590:
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L508
X180:
	.dbline 1538
	.dbline 1539
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L514
X181:
	.dbline 1539
	.dbline 1540
; 			   MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 1541
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1542
; 			   }
L514:
	.dbline 1544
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
	.dbline 1545
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1546
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X591
	xjmp L470
X591:
X182:
	.dbline 1547
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1548
; 		 	}
	xjmp L470
L508:
	.dbline 1549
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
	breq X592
	xjmp L518
X592:
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	brne L518
X184:
	.dbline 1549
	.dbline 1550
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L524
X185:
	.dbline 1550
	.dbline 1551
; 			   MESSAGE_CREATOR_PARAMETER_210();
	xcall _MESSAGE_CREATOR_PARAMETER_210
	.dbline 1552
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1553
; 			   }
L524:
	.dbline 1555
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
	.dbline 1556
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1557
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X593
	xjmp L470
X593:
X186:
	.dbline 1558
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1559
; 		 	}
	xjmp L470
L518:
	.dbline 1560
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
	breq X594
	xjmp L528
X594:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L528
X188:
	.dbline 1560
	.dbline 1561
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L534
X189:
	.dbline 1561
	.dbline 1562
; 			   MESSAGE_CREATOR_PARAMETER_214();
	xcall _MESSAGE_CREATOR_PARAMETER_214
	.dbline 1563
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1564
; 			   }
L534:
	.dbline 1566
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
	.dbline 1567
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1568
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X595
	xjmp L470
X595:
X190:
	.dbline 1569
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1570
; 		 	}
	xjmp L470
L528:
	.dbline 1572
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
	breq X596
	xjmp L538
X596:
X191:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L538
X192:
	.dbline 1572
	.dbline 1573
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L544
X193:
	.dbline 1573
	.dbline 1574
; 			   MESSAGE_CREATOR_PARAMETER_215();
	xcall _MESSAGE_CREATOR_PARAMETER_215
	.dbline 1575
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1576
; 			   }
L544:
	.dbline 1578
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
	.dbline 1579
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1580
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X597
	xjmp L470
X597:
X194:
	.dbline 1581
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1582
; 		 	}
	xjmp L470
L538:
	.dbline 1596
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
; 		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_216();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	  }*/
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
	breq X598
	xjmp L548
X598:
X195:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L548
X196:
	.dbline 1596
	.dbline 1597
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L554
X197:
	.dbline 1597
	.dbline 1598
; 			  	 MESSAGE_CREATOR_PARAMETER_HEADER(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_HEADER
	.dbline 1599
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1600
; 				 }
L554:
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
	breq X599
	xjmp L470
X599:
X198:
	.dbline 1606
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1607
; 		 	  }
	xjmp L470
L548:
	.dbline 1608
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
	breq X600
	xjmp L558
X600:
X199:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L558
X200:
	.dbline 1608
	.dbline 1609
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L564
X201:
	.dbline 1609
	.dbline 1610
; 			  	 MESSAGE_CREATOR_PARAMETER_ACMOD(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_ACMOD
	.dbline 1611
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1612
; 				 }
L564:
	.dbline 1614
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
	.dbline 1615
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1617
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X601
	xjmp L470
X601:
X202:
	.dbline 1618
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1619
; 		 	}
	xjmp L470
L558:
	.dbline 1620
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
	breq X602
	xjmp L568
X602:
X203:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L568
X204:
	.dbline 1620
	.dbline 1621
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L574
X205:
	.dbline 1621
	.dbline 1622
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3LFEON(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3LFEON
	.dbline 1623
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1624
; 				 }
L574:
	.dbline 1626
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
	.dbline 1627
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1629
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X603
	xjmp L470
X603:
X206:
	.dbline 1630
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1631
; 		 	}
	xjmp L470
L568:
	.dbline 1632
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
	breq X604
	xjmp L578
X604:
X207:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L578
X208:
	.dbline 1632
	.dbline 1633
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L584
X209:
	.dbline 1633
	.dbline 1634
; 			  	 MESSAGE_CREATOR_PARAMETER_DATARATE(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_DATARATE
	.dbline 1635
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1636
; 				 }
L584:
	.dbline 1638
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
	.dbline 1639
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1641
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X605
	xjmp L470
X605:
X210:
	.dbline 1642
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1643
; 		 	}
	xjmp L470
L578:
	.dbline 1644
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
	breq X606
	xjmp L588
X606:
X211:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L588
X212:
	.dbline 1644
	.dbline 1645
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L594
X213:
	.dbline 1645
	.dbline 1646
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3CLEV(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3CLEV
	.dbline 1647
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1648
; 				 }
L594:
	.dbline 1650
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
	.dbline 1651
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1653
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X607
	xjmp L470
X607:
X214:
	.dbline 1654
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1655
; 		 	}
	xjmp L470
L588:
	.dbline 1656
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
	breq X608
	xjmp L598
X608:
X215:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L598
X216:
	.dbline 1656
	.dbline 1657
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L604
X217:
	.dbline 1657
	.dbline 1658
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3SLEV(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3SLEV
	.dbline 1659
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1660
; 				 }
L604:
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
	breq X609
	xjmp L470
X609:
X218:
	.dbline 1666
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1667
; 		 	}
	xjmp L470
L598:
	.dbline 1668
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
	breq X610
	xjmp L608
X610:
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L608
X220:
	.dbline 1668
	.dbline 1669
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L614
X221:
	.dbline 1669
	.dbline 1670
; 			  	 MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM
	.dbline 1671
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1672
; 				 }
L614:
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
	breq X611
	xjmp L470
X611:
X222:
	.dbline 1678
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1679
; 		 	}
	xjmp L470
L608:
	.dbline 1680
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
	breq X612
	xjmp L618
X612:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L618
X224:
	.dbline 1680
	.dbline 1681
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L624
X225:
	.dbline 1681
	.dbline 1682
; 			  	 MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(6,0x11);
	ldi R18,17
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM
	.dbline 1683
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1684
; 				 }
L624:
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
	breq X613
	xjmp L470
X613:
X226:
	.dbline 1690
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1691
; 		 	}
	xjmp L470
L618:
	.dbline 1692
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
	breq X614
	xjmp L628
X614:
X227:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L628
X228:
	.dbline 1692
	.dbline 1693
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L634
X229:
	.dbline 1693
	.dbline 1694
; 			  	 MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(6,0x12);
	ldi R18,18
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX
	.dbline 1695
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1696
; 				 }
L634:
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
	breq X615
	xjmp L470
X615:
X230:
	.dbline 1702
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1703
; 		 	}
	xjmp L470
L628:
	.dbline 1704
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
	breq X616
	xjmp L638
X616:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L638
X232:
	.dbline 1704
	.dbline 1705
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L644
X233:
	.dbline 1705
	.dbline 1706
; 			  	 MESSAGE_CREATOR_PARAMETER_615_715(6,0x15);
	ldi R18,21
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_615_715
	.dbline 1707
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1708
; 				 }
L644:
	.dbline 1710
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
	.dbline 1711
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1713
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X617
	xjmp L470
X617:
X234:
	.dbline 1714
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1715
; 		 	}
	xjmp L470
L638:
	.dbline 1716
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
	breq X618
	xjmp L648
X618:
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L648
X236:
	.dbline 1716
	.dbline 1717
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L654
X237:
	.dbline 1717
	.dbline 1718
; 			  	 MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(6,0x18);
	ldi R18,24
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV
	.dbline 1719
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1720
; 				 }
L654:
	.dbline 1722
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
	.dbline 1723
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1725
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X619
	xjmp L470
X619:
X238:
	.dbline 1726
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1727
; 		 	}
	xjmp L470
L648:
	.dbline 1728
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
	breq X620
	xjmp L658
X620:
X239:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L658
X240:
	.dbline 1728
	.dbline 1729
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L664
X241:
	.dbline 1729
	.dbline 1730
; 			  	 MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(6,0x19);
	ldi R18,25
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV
	.dbline 1731
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1732
; 				 }
L664:
	.dbline 1734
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
	.dbline 1735
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1737
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X621
	xjmp L470
X621:
X242:
	.dbline 1738
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1739
; 		 	}
	xjmp L470
L658:
	.dbline 1740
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
	breq X622
	xjmp L668
X622:
X243:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L668
X244:
	.dbline 1740
	.dbline 1741
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L674
X245:
	.dbline 1741
	.dbline 1742
; 			  	 MESSAGE_CREATOR_PARAMETER_LORO_CLEV(6,0x1A);
	ldi R18,26
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LORO_CLEV
	.dbline 1743
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1744
; 				 }
L674:
	.dbline 1746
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
	.dbline 1747
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1749
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X623
	xjmp L470
X623:
X246:
	.dbline 1750
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1751
; 		 	}
	xjmp L470
L668:
	.dbline 1752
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
	breq X624
	xjmp L678
X624:
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L678
X248:
	.dbline 1752
	.dbline 1753
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L684
X249:
	.dbline 1753
	.dbline 1754
; 			  	 MESSAGE_CREATOR_PARAMETER_LORO_SLEV(6,0x1B);
	ldi R18,27
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LORO_SLEV
	.dbline 1755
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1756
; 				 }
L684:
	.dbline 1758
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
	.dbline 1759
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1761
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X625
	xjmp L470
X625:
X250:
	.dbline 1762
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1763
; 		 	}
	xjmp L470
L678:
	.dbline 1764
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){ 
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
	breq X626
	xjmp L688
X626:
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L688
X252:
	.dbline 1764
	.dbline 1765
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L694
X253:
	.dbline 1765
	.dbline 1766
; 			  	 MESSAGE_CREATOR_PARAMETER_71(7,1);
	ldi R18,1
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_71
	.dbline 1767
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1768
; 				 }
L694:
	.dbline 1770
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
	.dbline 1771
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1773
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X627
	xjmp L470
X627:
X254:
	.dbline 1774
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1775
; 		 	}
	xjmp L470
L688:
	.dbline 1776
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){ 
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
	breq X628
	xjmp L698
X628:
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L698
X256:
	.dbline 1776
	.dbline 1777
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L704
X257:
	.dbline 1777
	.dbline 1778
; 			  	 MESSAGE_CREATOR_PARAMETER_72(7,2);
	ldi R18,2
	ldi R16,7
	xcall _MESSAGE_CREATOR_PARAMETER_72
	.dbline 1779
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1780
; 				 }
L704:
	.dbline 1782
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
	.dbline 1783
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1785
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X629
	xjmp L470
X629:
X258:
	.dbline 1786
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1787
; 		 	}
	xjmp L470
L698:
	.dbline 1788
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
	breq X630
	xjmp L708
X630:
X259:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L708
X260:
	.dbline 1788
	.dbline 1789
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L714
X261:
	.dbline 1789
	.dbline 1790
; 			   MESSAGE_CREATOR_PRODUCT();
	xcall _MESSAGE_CREATOR_PRODUCT
	.dbline 1791
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1792
; 			   }
L714:
	.dbline 1794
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
	.dbline 1795
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1796
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X631
	xjmp L470
X631:
X262:
	.dbline 1797
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1798
; 		 	}
	xjmp L470
L708:
	.dbline 1799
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
	breq X632
	xjmp L718
X632:
X263:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L718
X264:
	.dbline 1799
	.dbline 1800
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L724
X265:
	.dbline 1800
	.dbline 1801
; 			   MESSAGE_CREATOR_NAME();
	xcall _MESSAGE_CREATOR_NAME
	.dbline 1802
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1803
; 			   }
L724:
	.dbline 1805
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
	.dbline 1806
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1807
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X633
	xjmp L470
X633:
X266:
	.dbline 1808
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1809
; 		 	}
	xjmp L470
L718:
	.dbline 1810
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
	breq X634
	xjmp L728
X634:
X267:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L728
X268:
	.dbline 1810
	.dbline 1811
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L734
X269:
	.dbline 1811
	.dbline 1812
; 			   MESSAGE_CREATOR_SUPPLIER();
	xcall _MESSAGE_CREATOR_SUPPLIER
	.dbline 1813
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1814
; 			   }
L734:
	.dbline 1816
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
	.dbline 1817
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1818
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X635
	xjmp L470
X635:
X270:
	.dbline 1819
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1820
; 		 	}
	xjmp L470
L728:
	.dbline 1821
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
	breq X636
	xjmp L738
X636:
X271:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L738
X272:
	.dbline 1821
	.dbline 1822
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L744
X273:
	.dbline 1822
	.dbline 1823
; 			   MESSAGE_CREATOR_WEBSITE();
	xcall _MESSAGE_CREATOR_WEBSITE
	.dbline 1824
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1825
; 			   }
L744:
	.dbline 1827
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
	.dbline 1828
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1829
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X637
	xjmp L470
X637:
X274:
	.dbline 1830
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1831
; 		 	}
	xjmp L470
L738:
	.dbline 1832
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
	breq X638
	xjmp L748
X638:
X275:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L748
X276:
	.dbline 1832
	.dbline 1833
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L754
X277:
	.dbline 1833
	.dbline 1834
; 			   MESSAGE_CREATOR_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION
	.dbline 1835
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1836
; 			   }
L754:
	.dbline 1838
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
	.dbline 1839
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1840
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X639
	xjmp L470
X639:
X278:
	.dbline 1841
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1842
; 		 	}
	xjmp L470
L748:
	.dbline 1843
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
	breq X640
	xjmp L758
X640:
X279:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L758
X280:
	.dbline 1843
	.dbline 1844
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L764
X281:
	.dbline 1844
	.dbline 1845
; 			   MESSAGE_CREATOR_PARAMETER_2D();
	xcall _MESSAGE_CREATOR_PARAMETER_2D
	.dbline 1846
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1847
; 			   }
L764:
	.dbline 1849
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
	.dbline 1850
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1851
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X641
	xjmp L470
X641:
X282:
	.dbline 1852
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1853
; 		 	}
	xjmp L470
L758:
	.dbline 1854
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
	breq X642
	xjmp L768
X642:
X283:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L768
X284:
	.dbline 1854
	.dbline 1855
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L774
X285:
	.dbline 1855
	.dbline 1856
; 			   MESSAGE_CREATOR_PARAMETER_2E();
	xcall _MESSAGE_CREATOR_PARAMETER_2E
	.dbline 1857
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1858
; 			   }
L774:
	.dbline 1860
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
	.dbline 1861
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1862
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X643
	xjmp L470
X643:
X286:
	.dbline 1863
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1864
; 		 	}
	xjmp L470
L768:
	.dbline 1912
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
	breq X644
	xjmp L778
X644:
X287:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L778
X288:
	.dbline 1912
	.dbline 1913
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L784
X289:
	.dbline 1913
	.dbline 1914
; 			   MESSAGE_CREATOR_PARAMETER_41();
	xcall _MESSAGE_CREATOR_PARAMETER_41
	.dbline 1915
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1916
; 			   }
L784:
	.dbline 1918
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
	.dbline 1919
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1920
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X645
	xjmp L470
X645:
X290:
	.dbline 1921
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1922
; 		 	}
	xjmp L470
L778:
	.dbline 1923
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
	breq X646
	xjmp L788
X646:
X291:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L788
X292:
	.dbline 1923
	.dbline 1924
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L794
X293:
	.dbline 1924
	.dbline 1925
; 			   MESSAGE_CREATOR_PARAMETER_42();
	xcall _MESSAGE_CREATOR_PARAMETER_42
	.dbline 1926
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1927
; 			   }
L794:
	.dbline 1929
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
	.dbline 1930
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1931
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X647
	xjmp L470
X647:
X294:
	.dbline 1932
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1933
; 		 	}
	xjmp L470
L788:
	.dbline 1934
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
	breq X648
	xjmp L798
X648:
X295:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L798
X296:
	.dbline 1934
	.dbline 1935
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L804
X297:
	.dbline 1935
	.dbline 1936
; 			   MESSAGE_CREATOR_PARAMETER_43();
	xcall _MESSAGE_CREATOR_PARAMETER_43
	.dbline 1937
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1938
; 			   }
L804:
	.dbline 1940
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
	.dbline 1941
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1942
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X649
	xjmp L470
X649:
X298:
	.dbline 1943
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1944
; 		 	}
	xjmp L470
L798:
	.dbline 1963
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
	breq X650
	xjmp L808
X650:
X299:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L808
X300:
	.dbline 1963
	.dbline 1964
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L814
X301:
	.dbline 1964
	.dbline 1965
; 			   MESSAGE_CREATOR_PARAMETER_2F();
	xcall _MESSAGE_CREATOR_PARAMETER_2F
	.dbline 1966
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1967
; 			   }
L814:
	.dbline 1969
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
	.dbline 1970
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1971
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X651
	xjmp L470
X651:
X302:
	.dbline 1972
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1973
; 		 	}
	xjmp L470
L808:
	.dbline 1974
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
	breq X652
	xjmp L818
X652:
X303:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L818
X304:
	.dbline 1974
	.dbline 1975
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L824
X305:
	.dbline 1975
	.dbline 1976
; 			  	 MESSAGE_CREATOR_PARAMETER_51();
	xcall _MESSAGE_CREATOR_PARAMETER_51
	.dbline 1977
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1978
; 				 }
L824:
	.dbline 1980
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
	.dbline 1981
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1983
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X653
	xjmp L470
X653:
X306:
	.dbline 1984
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1985
; 		 	  }
	xjmp L470
L818:
	.dbline 1986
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
	breq X654
	xjmp L828
X654:
X307:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L828
X308:
	.dbline 1986
	.dbline 1987
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L834
X309:
	.dbline 1987
	.dbline 1988
; 			  	 MESSAGE_CREATOR_PARAMETER_52();
	xcall _MESSAGE_CREATOR_PARAMETER_52
	.dbline 1989
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1990
; 				 }
L834:
	.dbline 1992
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
	.dbline 1993
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1995
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X655
	xjmp L470
X655:
X310:
	.dbline 1996
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1997
; 		 	  }
	xjmp L470
L828:
	.dbline 1998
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
	breq X656
	xjmp L838
X656:
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L838
X312:
	.dbline 1998
	.dbline 1999
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L844
X313:
	.dbline 1999
	.dbline 2000
; 			  	 MESSAGE_CREATOR_PARAMETER_53();
	xcall _MESSAGE_CREATOR_PARAMETER_53
	.dbline 2001
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2002
; 				 }
L844:
	.dbline 2004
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
	.dbline 2005
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2007
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X657
	xjmp L470
X657:
X314:
	.dbline 2008
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2009
; 		 	 }
	xjmp L470
L838:
	.dbline 2010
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
	breq X658
	xjmp L848
X658:
X315:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L848
X316:
	.dbline 2010
	.dbline 2011
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L854
X317:
	.dbline 2011
	.dbline 2012
; 			  	 MESSAGE_CREATOR_PARAMETER_54();
	xcall _MESSAGE_CREATOR_PARAMETER_54
	.dbline 2013
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2014
; 				 }
L854:
	.dbline 2016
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
	.dbline 2017
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2019
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X659
	xjmp L470
X659:
X318:
	.dbline 2020
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2021
; 		 	}
	xjmp L470
L848:
	.dbline 2022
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
	breq X660
	xjmp L858
X660:
X319:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L858
X320:
	.dbline 2022
	.dbline 2023
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L864
X321:
	.dbline 2023
	.dbline 2024
; 			  	 MESSAGE_CREATOR_PARAMETER_55();
	xcall _MESSAGE_CREATOR_PARAMETER_55
	.dbline 2025
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2026
; 				 }
L864:
	.dbline 2028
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
	.dbline 2029
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2031
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X661
	xjmp L470
X661:
X322:
	.dbline 2032
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2033
; 		 	}
	xjmp L470
L858:
	.dbline 2034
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
	breq X662
	xjmp L868
X662:
X323:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L868
X324:
	.dbline 2034
	.dbline 2035
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L874
X325:
	.dbline 2035
	.dbline 2036
; 			  	 MESSAGE_CREATOR_PARAMETER_56();
	xcall _MESSAGE_CREATOR_PARAMETER_56
	.dbline 2037
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2038
; 				 }
L874:
	.dbline 2040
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
	.dbline 2041
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2043
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X663
	xjmp L470
X663:
X326:
	.dbline 2044
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2045
; 		 	}
	xjmp L470
L868:
	.dbline 2046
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
	breq X664
	xjmp L878
X664:
X327:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L878
X328:
	.dbline 2046
	.dbline 2047
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L884
X329:
	.dbline 2047
	.dbline 2048
; 			  	 MESSAGE_CREATOR_PARAMETER_57();
	xcall _MESSAGE_CREATOR_PARAMETER_57
	.dbline 2049
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2050
; 				 }
L884:
	.dbline 2052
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
	.dbline 2053
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2055
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X665
	xjmp L470
X665:
X330:
	.dbline 2056
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2057
; 		 	}
	xjmp L470
L878:
	.dbline 2059
;   
; 		 else{
	.dbline 2061
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2062
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2064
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
	.dbline 2065
; 		 	 }
	.dbline 2066
; 		 break;
	xjmp L470
L889:
	.dbline 2068
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2069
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
	breq X666
	xjmp L890
X666:
X331:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X667
	xjmp L890
X667:
X332:
	.dbline 2069
	.dbline 2070
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2071
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2072
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2074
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
	.dbline 2075
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2077
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2079
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L907
X333:
	.dbline 2079
	.dbline 2080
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
	.dbline 2081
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
	.dbline 2082
; 			   	  }
	xjmp L470
L907:
	.dbline 2083
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L913
X334:
	.dbline 2083
	.dbline 2084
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
	.dbline 2085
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
	.dbline 2086
; 			   		}
	xjmp L470
L913:
	.dbline 2087
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L919
X335:
	.dbline 2087
	.dbline 2088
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
	.dbline 2089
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
	.dbline 2090
; 			   		}
	xjmp L470
L919:
	.dbline 2091
; 			   else{
	.dbline 2092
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
	.dbline 2093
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
	.dbline 2094
; 			   		}
	.dbline 2095
; 			}
	xjmp L470
L890:
	.dbline 2096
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
	breq X668
	xjmp L929
X668:
X336:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X669
	xjmp L929
X669:
X337:
	.dbline 2096
	.dbline 2097
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2098
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2099
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2101
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2102
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2104
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2106
; 		 	// value
; 		 	if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L946
X338:
	.dbline 2106
	.dbline 2107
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
	.dbline 2108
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
	.dbline 2109
; 			   	  }
	xjmp L470
L946:
	.dbline 2110
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L952
X339:
	.dbline 2110
	.dbline 2111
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
	.dbline 2112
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
	.dbline 2113
; 			   		}
	xjmp L470
L952:
	.dbline 2114
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L958
X340:
	.dbline 2114
	.dbline 2115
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
	.dbline 2116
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
	.dbline 2117
; 			   		}
	xjmp L470
L958:
	.dbline 2118
; 			   else{
	.dbline 2119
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
	.dbline 2120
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
	.dbline 2121
; 			   		}
	.dbline 2122
; 			}
	xjmp L470
L929:
	.dbline 2123
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	xjmp L968
X670:
X341:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X671
	xjmp L968
X671:
X342:
	.dbline 2123
	.dbline 2124
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2125
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2126
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2128
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2129
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2131
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2133
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = volume_upper;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_volume_upper
	std z+0,R2
	.dbline 2134
; 			MOb_buffer[MOB_buffer_free].buffer[5] = volume_lower;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_volume_lower
	std z+0,R2
	.dbline 2135
; 			}
	xjmp L470
L968:
	.dbline 2136
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
	xjmp L989
X672:
X343:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X673
	xjmp L989
X673:
X344:
	.dbline 2136
	.dbline 2137
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2138
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2139
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2141
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2142
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2144
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2146
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = aes_volume_upper;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_aes_volume_upper
	std z+0,R2
	.dbline 2147
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes_volume_lower;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_aes_volume_lower
	std z+0,R2
	.dbline 2148
; 			}
	xjmp L470
L989:
	.dbline 2149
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
	breq X674
	xjmp L1010
X674:
X345:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X675
	xjmp L1010
X675:
X346:
	.dbline 2149
	.dbline 2150
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2151
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2152
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2154
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2155
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2157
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
	.dbline 2159
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L1027
X347:
	.dbline 2159
	.dbline 2160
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
	.dbline 2161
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
	.dbline 2162
; 			   }
	xjmp L470
L1027:
	.dbline 2163
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L1033
X348:
	.dbline 2163
	.dbline 2164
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
	.dbline 2165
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
	.dbline 2166
; 			   }
	xjmp L470
L1033:
	.dbline 2167
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L1039
X349:
	.dbline 2167
	.dbline 2168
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
	.dbline 2169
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
	.dbline 2170
; 			   }
	xjmp L470
L1039:
	.dbline 2171
; 			else{
	.dbline 2172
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
	.dbline 2173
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
	.dbline 2174
; 			   }
	.dbline 2179
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L470
L1010:
	.dbline 2180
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
	breq X676
	xjmp L1049
X676:
X350:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X677
	xjmp L1049
X677:
X351:
	.dbline 2180
	.dbline 2181
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2182
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2183
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2185
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2186
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2188
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2190
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L1066
X352:
	.dbline 2190
	.dbline 2191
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
	.dbline 2192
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
	.dbline 2193
; 			   }
	xjmp L470
L1066:
	.dbline 2194
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L1072
X353:
	.dbline 2194
	.dbline 2195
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
	.dbline 2196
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
	.dbline 2197
; 			   }
	xjmp L470
L1072:
	.dbline 2198
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L1078
X354:
	.dbline 2198
	.dbline 2199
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
	.dbline 2200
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
	.dbline 2201
; 			   }
	xjmp L470
L1078:
	.dbline 2202
; 			else{
	.dbline 2203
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
	.dbline 2204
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
	.dbline 2205
; 			   }
	.dbline 2206
; 			}
	xjmp L470
L1049:
	.dbline 2208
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
	breq X678
	xjmp L1088
X678:
X355:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X679
	xjmp L1088
X679:
X356:
	.dbline 2208
	.dbline 2209
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2210
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2211
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2213
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2214
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2216
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2218
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L1105
X357:
	.dbline 2218
	.dbline 2220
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
	.dbline 2221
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
	.dbline 2227
; 				  /*	 }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L470
L1105:
	.dbline 2228
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X680
	xjmp L1111
X680:
X358:
	.dbline 2228
	.dbline 2230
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
	.dbline 2231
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
	.dbline 2234
; 				 /* 	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X681
	xjmp L1117
X681:
X359:
	.dbline 2234
	.dbline 2235
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L1119
X360:
	.dbline 2235
	.dbline 2236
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
	.dbline 2237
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
	.dbline 2238
; 				  	 	}
	xjmp L470
L1119:
	.dbline 2239
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L1125
X361:
	lds R2,_lock60_5994
	tst R2
	brne L1125
X362:
	.dbline 2239
	.dbline 2240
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
	.dbline 2241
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
	.dbline 2242
; 				  	 	  }
	xjmp L470
L1125:
	.dbline 2243
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X682
	xjmp L470
X682:
X363:
	lds R24,_lock60_5994
	cpi R24,1
	breq X683
	xjmp L470
X683:
X364:
	.dbline 2243
	.dbline 2244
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
	.dbline 2245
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
	.dbline 2246
; 				  	 	  }
	.dbline 2247
; 			   	  	 }
	xjmp L470
L1117:
	.dbline 2248
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X684
	xjmp L1137
X684:
X365:
	.dbline 2248
	.dbline 2249
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L1139
X366:
	lds R2,_lock60_5994
	tst R2
	brne L1139
X367:
	.dbline 2249
	.dbline 2250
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
	.dbline 2251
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
	.dbline 2252
; 				  	 	}
	xjmp L470
L1139:
	.dbline 2253
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X685
	xjmp L470
X685:
X368:
	lds R24,_lock60_5994
	cpi R24,1
	breq X686
	xjmp L470
X686:
X369:
	.dbline 2253
	.dbline 2254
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
	.dbline 2255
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
	.dbline 2256
; 				  	 	}
	.dbline 2257
; 			   	  	 }
	xjmp L470
L1137:
	.dbline 2258
; 				  else{
	.dbline 2259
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
	.dbline 2260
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
	.dbline 2261
; 				  	 }	
	.dbline 2263
; 				  //}
; 				  }
	xjmp L470
L1111:
	.dbline 2264
; 			   else{
	.dbline 2266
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
	.dbline 2267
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
	.dbline 2273
; 				  /*	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 2274
; 			   }
	xjmp L470
L1088:
	.dbline 2276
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
	breq X687
	xjmp L1159
X687:
X370:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X688
	xjmp L1159
X688:
X371:
	.dbline 2276
	.dbline 2277
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2278
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2279
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2281
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2282
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2284
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2286
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L1176
X372:
	.dbline 2286
	.dbline 2287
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
	.dbline 2288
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
	.dbline 2289
; 			   }
	xjmp L470
L1176:
	.dbline 2290
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L1182
X373:
	.dbline 2290
	.dbline 2291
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
	.dbline 2292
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
	.dbline 2293
; 			   }
	xjmp L470
L1182:
	.dbline 2294
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L1188
X374:
	.dbline 2294
	.dbline 2295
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
	.dbline 2296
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
	.dbline 2297
; 			   }
	xjmp L470
L1188:
	.dbline 2298
; 			else{
	.dbline 2299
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
	.dbline 2300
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
	.dbline 2301
; 			   }
	.dbline 2302
; 			}
	xjmp L470
L1159:
	.dbline 2304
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
	breq X689
	xjmp L1198
X689:
X375:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X690
	xjmp L1198
X690:
X376:
	.dbline 2304
	.dbline 2305
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2306
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2307
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2309
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2310
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2312
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2314
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L1215
X377:
	.dbline 2314
	.dbline 2315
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
	.dbline 2316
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
	.dbline 2317
; 			   }
	xjmp L470
L1215:
	.dbline 2318
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L1221
X378:
	.dbline 2318
	.dbline 2319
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
	.dbline 2320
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
	.dbline 2321
; 			   }
	xjmp L470
L1221:
	.dbline 2322
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L1227
X379:
	.dbline 2322
	.dbline 2323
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
	.dbline 2324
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
	.dbline 2325
; 			   }
	xjmp L470
L1227:
	.dbline 2326
; 			else{
	.dbline 2327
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
	.dbline 2328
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
	.dbline 2329
; 			   }
	.dbline 2330
; 			}
	xjmp L470
L1198:
	.dbline 2331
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
	breq X691
	xjmp L1237
X691:
X380:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X692
	xjmp L1237
X692:
X381:
	.dbline 2331
	.dbline 2332
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2333
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2334
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2336
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2337
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2339
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2341
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L1254
X382:
	.dbline 2341
	.dbline 2342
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
	.dbline 2343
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
	.dbline 2344
; 			   }
	xjmp L470
L1254:
	.dbline 2345
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L1260
X383:
	.dbline 2345
	.dbline 2346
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
	.dbline 2347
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
	.dbline 2348
; 			   }
	xjmp L470
L1260:
	.dbline 2349
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L1266
X384:
	.dbline 2349
	.dbline 2350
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
	.dbline 2351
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
	.dbline 2352
; 			   }
	xjmp L470
L1266:
	.dbline 2353
; 			else{
	.dbline 2354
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
	.dbline 2355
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
	.dbline 2356
; 			   }
	.dbline 2357
; 			}
	xjmp L470
L1237:
	.dbline 2358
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
	breq X693
	xjmp L1276
X693:
X385:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X694
	xjmp L1276
X694:
X386:
	.dbline 2358
	.dbline 2359
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2360
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2361
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2363
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2364
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2366
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2368
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L1293
X387:
	.dbline 2368
	.dbline 2369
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
	.dbline 2370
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
	.dbline 2371
; 			   }
	xjmp L470
L1293:
	.dbline 2372
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L1299
X388:
	.dbline 2372
	.dbline 2373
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
	.dbline 2374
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
	.dbline 2375
; 			   }
	xjmp L470
L1299:
	.dbline 2376
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L1305
X389:
	.dbline 2376
	.dbline 2377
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
	.dbline 2378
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
	.dbline 2379
; 			   }
	xjmp L470
L1305:
	.dbline 2380
; 			else{
	.dbline 2381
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
	.dbline 2382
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
	.dbline 2383
; 			   }
	.dbline 2384
; 			}
	xjmp L470
L1276:
	.dbline 2386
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
	breq X695
	xjmp L1315
X695:
X390:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X696
	xjmp L1315
X696:
X391:
	.dbline 2386
	.dbline 2387
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2388
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2389
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2391
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2392
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2394
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2396
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L1332
X392:
	.dbline 2396
	.dbline 2397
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
	.dbline 2398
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
	.dbline 2399
; 			   }
	xjmp L470
L1332:
	.dbline 2400
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L1338
X393:
	.dbline 2400
	.dbline 2401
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
	.dbline 2402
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
	.dbline 2403
; 			   }
	xjmp L470
L1338:
	.dbline 2404
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L1344
X394:
	.dbline 2404
	.dbline 2405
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
	.dbline 2406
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
	.dbline 2407
; 			   }
	xjmp L470
L1344:
	.dbline 2408
; 			else{
	.dbline 2409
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
	.dbline 2410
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
	.dbline 2411
; 			   }
	.dbline 2412
; 			}
	xjmp L470
L1315:
	.dbline 2413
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
	breq X697
	xjmp L1354
X697:
X395:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X698
	xjmp L1354
X698:
X396:
	.dbline 2413
	.dbline 2414
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2415
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2416
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2418
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2419
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2421
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2423
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1371
X397:
	.dbline 2423
	.dbline 2424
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
	.dbline 2425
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
	.dbline 2426
; 			   }
	xjmp L470
L1371:
	.dbline 2427
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1377
X398:
	.dbline 2427
	.dbline 2428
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
	.dbline 2429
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
	.dbline 2430
; 			   }
	xjmp L470
L1377:
	.dbline 2431
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1383
X399:
	.dbline 2431
	.dbline 2432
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
	.dbline 2433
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
	.dbline 2434
; 			   }
	xjmp L470
L1383:
	.dbline 2435
; 			else{
	.dbline 2436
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
	.dbline 2437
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
	.dbline 2438
; 			   }
	.dbline 2439
; 			}
	xjmp L470
L1354:
	.dbline 2441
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
	breq X699
	xjmp L1393
X699:
X400:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X700
	xjmp L1393
X700:
X401:
	.dbline 2441
	.dbline 2442
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2443
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2444
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2446
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2447
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2449
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2451
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1410
X402:
	.dbline 2451
	.dbline 2452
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
	.dbline 2453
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
	.dbline 2454
; 			   }
	xjmp L470
L1410:
	.dbline 2455
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1416
X403:
	.dbline 2455
	.dbline 2456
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
	.dbline 2457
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
	.dbline 2458
; 			   }
	xjmp L470
L1416:
	.dbline 2459
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1422
X404:
	.dbline 2459
	.dbline 2460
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
	.dbline 2461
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
	.dbline 2462
; 			   }
	xjmp L470
L1422:
	.dbline 2463
; 			else{
	.dbline 2464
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
	.dbline 2465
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
	.dbline 2466
; 			   }
	.dbline 2467
; 			}
	xjmp L470
L1393:
	.dbline 2468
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
	breq X701
	xjmp L1432
X701:
X405:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X702
	xjmp L1432
X702:
X406:
	.dbline 2468
	.dbline 2469
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2470
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2471
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2473
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2474
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2476
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2478
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1449
X407:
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
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // DOLBY E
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
	.dbline 2481
; 			   }
	xjmp L470
L1449:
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
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = line_number_LSB;  // DOLBY AC3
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
	.dbline 2485
; 			   }
	.dbline 2486
; 			}
	xjmp L470
L1432:
	.dbline 2488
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
	breq X703
	xjmp L1459
X703:
X408:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X704
	xjmp L1459
X704:
X409:
	.dbline 2488
	.dbline 2489
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2490
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2491
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2493
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2494
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2496
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2498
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
	.dbline 2499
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
	.dbline 2500
; 			}
	xjmp L470
L1459:
	.dbline 2501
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
	breq X705
	xjmp L1480
X705:
X410:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1480
X411:
	.dbline 2501
	.dbline 2502
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1486
X412:
	.dbline 2502
	.dbline 2503
; 			  	 MESSAGE_CREATOR_PARAMETER_2F_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_2F_RESPONSE
	.dbline 2504
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2505
; 				 }
L1486:
	.dbline 2507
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
	.dbline 2508
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2510
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X706
	xjmp L470
X706:
X413:
	.dbline 2511
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2512
; 		 	  }
	xjmp L470
L1480:
	.dbline 2585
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
	brne L1490
X414:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1490
X415:
	.dbline 2585
	.dbline 2586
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
	.dbline 2587
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2588
; 			}
	xjmp L470
L1490:
	.dbline 2589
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
	breq X707
	xjmp L1496
X707:
X416:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1496
X417:
	.dbline 2589
	.dbline 2590
; 			if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1502
X418:
	.dbline 2590
	.dbline 2591
; 			   MESSAGE_CREATOR_PARAMETER_52_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_52_RESPONSE
	.dbline 2592
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2593
; 			   }
L1502:
	.dbline 2595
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
	.dbline 2596
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2597
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X708
	xjmp L470
X708:
X419:
	.dbline 2598
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2599
; 		 	}
	xjmp L470
L1496:
	.dbline 2600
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
	brne L1506
X420:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1506
X421:
	.dbline 2600
	.dbline 2601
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
	.dbline 2602
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2603
; 			}
	xjmp L470
L1506:
	.dbline 2604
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
	brne L1512
X422:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1512
X423:
	.dbline 2604
	.dbline 2605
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
	.dbline 2606
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2607
; 			}
	xjmp L470
L1512:
	.dbline 2608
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
	brne L1518
X424:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1518
X425:
	.dbline 2608
	.dbline 2609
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
	.dbline 2610
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2611
; 			}
	xjmp L470
L1518:
	.dbline 2612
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
	brne L1524
X426:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1524
X427:
	.dbline 2612
	.dbline 2613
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
	.dbline 2614
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2615
; 			}
	xjmp L470
L1524:
	.dbline 2616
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
	brne L1530
X428:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1530
X429:
	.dbline 2616
	.dbline 2617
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
	.dbline 2618
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2619
; 			}
	xjmp L470
L1530:
	.dbline 2621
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
	breq X709
	xjmp L1536
X709:
X430:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X710
	xjmp L1536
X710:
X431:
	.dbline 2621
	.dbline 2622
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2623
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2624
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2626
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2627
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2629
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2631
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
	.dbline 2632
; 			MOb_buffer[MOB_buffer_free].buffer[5] = dolbye_config;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_dolbye_config
	std z+0,R2
	.dbline 2633
; 			}
	xjmp L470
L1536:
	.dbline 2634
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
	breq X711
	xjmp L1557
X711:
X432:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X712
	xjmp L1557
X712:
X433:
	.dbline 2634
	.dbline 2635
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2636
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2637
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2639
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2640
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2642
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2644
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
	.dbline 2645
; 			MOb_buffer[MOB_buffer_free].buffer[5] = framerate;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_framerate
	std z+0,R2
	.dbline 2646
; 			}
	xjmp L470
L1557:
	.dbline 2648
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
	breq X713
	xjmp L1578
X713:
X434:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X714
	xjmp L1578
X714:
X435:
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = revision_id;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_revision_id
	std z+0,R2
	.dbline 2660
; 			}
	xjmp L470
L1578:
	.dbline 2661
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
	breq X715
	xjmp L1599
X715:
X436:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X716
	xjmp L1599
X716:
X437:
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = originator_id;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_originator_id
	std z+0,R2
	.dbline 2673
; 			}
	xjmp L470
L1599:
	.dbline 2675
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
	breq X717
	xjmp L1620
X717:
X438:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1620
X439:
	.dbline 2675
	.dbline 2676
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1626
X440:
	.dbline 2676
	.dbline 2677
; 			   MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(6,1);
	ldi R18,1
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE
	.dbline 2678
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2679
; 			   }
L1626:
	.dbline 2681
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
	.dbline 2682
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2683
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X718
	xjmp L470
X718:
X441:
	.dbline 2684
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2685
; 		 	}
	xjmp L470
L1620:
	.dbline 2686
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
	breq X719
	xjmp L1630
X719:
X442:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1630
X443:
	.dbline 2686
	.dbline 2687
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1636
X444:
	.dbline 2687
	.dbline 2688
; 			   MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(6,2);
	ldi R18,2
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE
	.dbline 2689
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2690
; 			   }
L1636:
	.dbline 2692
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
	.dbline 2693
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2694
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X720
	xjmp L470
X720:
X445:
	.dbline 2695
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2696
; 		 	}
	xjmp L470
L1630:
	.dbline 2697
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
	breq X721
	xjmp L1640
X721:
X446:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1640
X447:
	.dbline 2697
	.dbline 2698
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1646
X448:
	.dbline 2698
	.dbline 2699
; 			   MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(6,3);
	ldi R18,3
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE
	.dbline 2700
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2701
; 			   }
L1646:
	.dbline 2703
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
	.dbline 2704
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2705
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X722
	xjmp L470
X722:
X449:
	.dbline 2706
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2707
; 		 	}
	xjmp L470
L1640:
	.dbline 2708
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
	breq X723
	xjmp L1650
X723:
X450:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1650
X451:
	.dbline 2708
	.dbline 2709
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1656
X452:
	.dbline 2709
	.dbline 2710
; 			   MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(6,4);
	ldi R18,4
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE
	.dbline 2711
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2712
; 			   }
L1656:
	.dbline 2714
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
	.dbline 2715
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2716
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X724
	xjmp L470
X724:
X453:
	.dbline 2717
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2718
; 		 	}
	xjmp L470
L1650:
	.dbline 2719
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
	breq X725
	xjmp L1660
X725:
X454:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1660
X455:
	.dbline 2719
	.dbline 2720
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1666
X456:
	.dbline 2720
	.dbline 2721
; 			   MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(6,5);
	ldi R18,5
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE
	.dbline 2722
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2723
; 			   }
L1666:
	.dbline 2725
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
	.dbline 2726
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2727
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X726
	xjmp L470
X726:
X457:
	.dbline 2728
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2729
; 		 	}
	xjmp L470
L1660:
	.dbline 2730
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
	breq X727
	xjmp L1670
X727:
X458:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1670
X459:
	.dbline 2730
	.dbline 2731
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1676
X460:
	.dbline 2731
	.dbline 2732
; 			   MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(6,6);
	ldi R18,6
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE
	.dbline 2733
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2734
; 			   }
L1676:
	.dbline 2736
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
	.dbline 2737
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2738
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X728
	xjmp L470
X728:
X461:
	.dbline 2739
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2740
; 		 	}
	xjmp L470
L1670:
	.dbline 2741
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
	breq X729
	xjmp L1680
X729:
X462:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1680
X463:
	.dbline 2741
	.dbline 2742
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1686
X464:
	.dbline 2742
	.dbline 2743
; 			   MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(6,7);
	ldi R18,7
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE
	.dbline 2744
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2745
; 			   }
L1686:
	.dbline 2747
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
	.dbline 2748
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2749
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X730
	xjmp L470
X730:
X465:
	.dbline 2750
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2751
; 		 	}
	xjmp L470
L1680:
	.dbline 2752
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
	breq X731
	xjmp L1690
X731:
X466:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L1690
X467:
	.dbline 2752
	.dbline 2753
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1696
X468:
	.dbline 2753
	.dbline 2754
; 			   MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(6,0x11);
	ldi R18,17
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE
	.dbline 2755
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2756
; 			   }
L1696:
	.dbline 2758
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
	.dbline 2759
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2760
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X732
	xjmp L470
X732:
X469:
	.dbline 2761
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2762
; 		 	}
	xjmp L470
L1690:
	.dbline 2763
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
	breq X733
	xjmp L1700
X733:
X470:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L1700
X471:
	.dbline 2763
	.dbline 2764
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1706
X472:
	.dbline 2764
	.dbline 2765
; 			   MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(6,0x12);
	ldi R18,18
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE
	.dbline 2766
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2767
; 			   }
L1706:
	.dbline 2769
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
	.dbline 2770
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2771
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X734
	xjmp L470
X734:
X473:
	.dbline 2772
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2773
; 		 	}
	xjmp L470
L1700:
	.dbline 2774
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
	breq X735
	xjmp L1710
X735:
X474:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L1710
X475:
	.dbline 2774
	.dbline 2775
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1716
X476:
	.dbline 2775
	.dbline 2776
; 			   MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(6,0x15);
	ldi R18,21
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE
	.dbline 2777
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2778
; 			   }
L1716:
	.dbline 2780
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
	.dbline 2781
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2782
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X736
	xjmp L470
X736:
X477:
	.dbline 2783
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2784
; 		 	}
	xjmp L470
L1710:
	.dbline 2785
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
	breq X737
	xjmp L1720
X737:
X478:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L1720
X479:
	.dbline 2785
	.dbline 2786
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1726
X480:
	.dbline 2786
	.dbline 2787
; 			   MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(6,0x18);
	ldi R18,24
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE
	.dbline 2788
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2789
; 			   }
L1726:
	.dbline 2791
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
	.dbline 2792
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2793
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X738
	xjmp L470
X738:
X481:
	.dbline 2794
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2795
; 		 	}
	xjmp L470
L1720:
	.dbline 2796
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
	breq X739
	xjmp L1730
X739:
X482:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L1730
X483:
	.dbline 2796
	.dbline 2797
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1736
X484:
	.dbline 2797
	.dbline 2798
; 			   MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(6,0x19);
	ldi R18,25
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE
	.dbline 2799
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2800
; 			   }
L1736:
	.dbline 2802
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
	.dbline 2803
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2804
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X740
	xjmp L470
X740:
X485:
	.dbline 2805
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2806
; 		 	}
	xjmp L470
L1730:
	.dbline 2807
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
	breq X741
	xjmp L1740
X741:
X486:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L1740
X487:
	.dbline 2807
	.dbline 2808
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1746
X488:
	.dbline 2808
	.dbline 2809
; 			   MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(6,0x1A);
	ldi R18,26
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE
	.dbline 2810
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2811
; 			   }
L1746:
	.dbline 2813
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
	.dbline 2814
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2815
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X742
	xjmp L470
X742:
X489:
	.dbline 2816
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2817
; 		 	}
	xjmp L470
L1740:
	.dbline 2818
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
	breq X743
	xjmp L1750
X743:
X490:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L1750
X491:
	.dbline 2818
	.dbline 2819
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1756
X492:
	.dbline 2819
	.dbline 2820
; 			   MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(6,0x1B);
	ldi R18,27
	ldi R16,6
	xcall _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE
	.dbline 2821
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2822
; 			   }
L1756:
	.dbline 2824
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
	.dbline 2825
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2826
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X744
	xjmp L470
X744:
X493:
	.dbline 2827
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2828
; 		 	}
	xjmp L470
L1750:
	.dbline 2836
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
	breq X745
	xjmp L1760
X745:
X494:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X746
	xjmp L1760
X746:
X495:
	.dbline 2836
	.dbline 2837
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2838
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2839
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2841
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2842
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2844
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2846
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
	.dbline 2847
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
	.dbline 2848
; 			}
	xjmp L470
L1760:
	.dbline 2850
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
	breq X747
	xjmp L1781
X747:
X496:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X748
	xjmp L1781
X748:
X497:
	.dbline 2850
	.dbline 2851
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2852
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2853
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2855
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2856
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2858
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2860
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
	.dbline 2861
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
	.dbline 2862
; 			}
	xjmp L470
L1781:
	.dbline 2864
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
	breq X749
	xjmp L1802
X749:
X498:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X750
	xjmp L1802
X750:
X499:
	.dbline 2864
	.dbline 2865
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2866
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2867
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2869
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2870
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2872
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2874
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
	.dbline 2875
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
	.dbline 2876
; 			}
	xjmp L470
L1802:
	.dbline 2877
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
	breq X751
	xjmp L1823
X751:
X500:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X752
	xjmp L1823
X752:
X501:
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
	.dbline 2889
; 			}
	xjmp L470
L1823:
	.dbline 2918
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
	breq X753
	xjmp L1844
X753:
X502:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X754
	xjmp L1844
X754:
X503:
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
	.dbline 2929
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
	.dbline 2931
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L470
L1844:
	.dbline 2932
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
	breq X755
	xjmp L1867
X755:
X504:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X756
	xjmp L1867
X756:
X505:
	.dbline 2932
	.dbline 2933
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2934
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2935
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2937
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2938
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2940
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2942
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
	.dbline 2943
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
	.dbline 2945
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L470
L1867:
	.dbline 2946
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
	breq X757
	xjmp L1890
X757:
X506:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X758
	xjmp L1890
X758:
X507:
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
	.dbline 2957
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
	.dbline 2959
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L470
L1890:
	.dbline 2961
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
	breq X759
	xjmp L1913
X759:
X508:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1913
X509:
	.dbline 2961
	.dbline 2962
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1919
X510:
	.dbline 2962
	.dbline 2963
; 			  	 MESSAGE_CREATOR_PRODUCT_RESPONSE();
	xcall _MESSAGE_CREATOR_PRODUCT_RESPONSE
	.dbline 2964
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2965
; 				 }
L1919:
	.dbline 2967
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
	.dbline 2968
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2970
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X760
	xjmp L470
X760:
X511:
	.dbline 2971
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2972
; 		 	  }
	xjmp L470
L1913:
	.dbline 2974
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
	breq X761
	xjmp L1923
X761:
X512:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1923
X513:
	.dbline 2974
	.dbline 2975
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1929
X514:
	.dbline 2975
	.dbline 2976
; 			  	 MESSAGE_CREATOR_NAME_RESPONSE();
	xcall _MESSAGE_CREATOR_NAME_RESPONSE
	.dbline 2977
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2978
; 				 }
L1929:
	.dbline 2980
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
	.dbline 2981
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2983
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X762
	xjmp L470
X762:
X515:
	.dbline 2984
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2985
; 		 	  }
	xjmp L470
L1923:
	.dbline 2987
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
	breq X763
	xjmp L1933
X763:
X516:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1933
X517:
	.dbline 2987
	.dbline 2988
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1939
X518:
	.dbline 2988
	.dbline 2989
; 			  	 MESSAGE_CREATOR_SUPPLIER_RESPONSE();
	xcall _MESSAGE_CREATOR_SUPPLIER_RESPONSE
	.dbline 2990
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2991
; 				 }
L1939:
	.dbline 2993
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
	.dbline 2994
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2996
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X764
	xjmp L470
X764:
X519:
	.dbline 2997
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2998
; 		 	  }
	xjmp L470
L1933:
	.dbline 3000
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
	breq X765
	xjmp L1943
X765:
X520:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1943
X521:
	.dbline 3000
	.dbline 3001
; 		 	  if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1949
X522:
	.dbline 3001
	.dbline 3002
; 			  	 MESSAGE_CREATOR_WEBSITE_RESPONSE();
	xcall _MESSAGE_CREATOR_WEBSITE_RESPONSE
	.dbline 3003
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3004
; 				 }
L1949:
	.dbline 3006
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
	.dbline 3007
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3009
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X766
	xjmp L470
X766:
X523:
	.dbline 3010
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3011
; 		 	  }
	xjmp L470
L1943:
	.dbline 3018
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
	breq X767
	xjmp L1953
X767:
X524:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1953
X525:
	.dbline 3018
	.dbline 3019
; 		      if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1959
X526:
	.dbline 3019
	.dbline 3020
; 			  	 MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE
	.dbline 3021
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3022
; 				 }
L1959:
	.dbline 3024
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
	.dbline 3025
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3027
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X768
	xjmp L470
X768:
X527:
	.dbline 3028
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3029
; 		 	  }
	xjmp L470
L1953:
	.dbline 3040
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
	.dbline 3042
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3043
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3045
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
	.dbline 3046
; 		 	 }
	.dbline 3047
; 		 break;
	xjmp L470
L1964:
	.dbline 3049
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3050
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
	breq X769
	xjmp L1965
X769:
X528:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X770
	xjmp L1965
X770:
X529:
	.dbline 3050
	.dbline 3251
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
	.dbline 3252
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3253
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3255
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3256
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3258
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
	.dbline 3260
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
	.dbline 3261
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
	.dbline 3262
; 			}
	xjmp L470
L1965:
	.dbline 3263
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	breq X771
	xjmp L1990
X771:
X530:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X772
	xjmp L1990
X772:
X531:
	.dbline 3263
	.dbline 3264
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3265
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3266
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3268
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3269
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3271
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3273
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
	.dbline 3274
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
	.dbline 3275
; 			volume_upper = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _volume_upper,R2
	.dbline 3276
; 			volume_lower = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _volume_lower,R2
	.dbline 3277
; 			}
	xjmp L470
L1990:
	.dbline 3278
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
	breq X773
	xjmp L2019
X773:
X532:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X774
	xjmp L2019
X774:
X533:
	.dbline 3278
	.dbline 3279
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3280
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3281
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3283
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3284
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3286
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3288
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
	.dbline 3289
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
	.dbline 3290
; 			aes_volume_upper = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes_volume_upper,R2
	.dbline 3291
; 			aes_volume_lower = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes_volume_lower,R2
	.dbline 3292
; 			}
	xjmp L470
L2019:
	.dbline 3293
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
	breq X775
	xjmp L2048
X775:
X534:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X776
	xjmp L2048
X776:
X535:
	.dbline 3293
	.dbline 3294
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3295
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3296
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3298
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3299
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3301
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3303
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
	.dbline 3304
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
	.dbline 3305
; 			aes_volume_upper = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes_volume_upper,R2
	.dbline 3306
; 			aes_volume_lower = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes_volume_lower,R2
	.dbline 3307
; 			}
	xjmp L470
L2048:
	.dbline 3324
; 	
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
	breq X777
	xjmp L2077
X777:
X536:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X778
	xjmp L2077
X778:
X537:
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
	xjmp L470
L2077:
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
	breq X779
	xjmp L2104
X779:
X538:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X780
	xjmp L2104
X780:
X539:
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
	xjmp L470
L2104:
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
	breq X781
	xjmp L2129
X781:
X540:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X782
	xjmp L2129
X782:
X541:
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
	xjmp L470
L2129:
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
	breq X783
	xjmp L2154
X783:
X542:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X784
	xjmp L2154
X784:
X543:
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
	xjmp L470
L2154:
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
	xjmp L470
L2180:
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
	brne L2181
X544:
	.dbline 3421
	.dbline 3427
; /*		 	 length = 1;
; 		 	 frame_count = 0;  // reset count
; 		 	  // return code
; 		 	 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED; 
; */		 	 
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2185
X545:
	.dbline 3427
	.dbline 3428
; 			  	 MESSAGE_CREATOR_MENU_SET1();
	xcall _MESSAGE_CREATOR_MENU_SET1
	.dbline 3429
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3430
; 				 }
L2185:
	.dbline 3432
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
	.dbline 3433
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3435
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X785
	xjmp L470
X785:
X546:
	.dbline 3436
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3438
; 				 
; 		 	  }
	xjmp L470
L2181:
	.dbline 3439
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
	brne L2189
X547:
	.dbline 3439
	.dbline 3440
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2193
X548:
	.dbline 3440
	.dbline 3441
; 			  	 MESSAGE_CREATOR_MENU_SET2();
	xcall _MESSAGE_CREATOR_MENU_SET2
	.dbline 3442
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3443
; 				 }
L2193:
	.dbline 3445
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
	.dbline 3446
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3448
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X786
	xjmp L470
X786:
X549:
	.dbline 3449
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3450
; 		 	  }
	xjmp L470
L2189:
	.dbline 3452
; 		 
; 		 else{
	.dbline 3454
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3455
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3457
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
	.dbline 3458
; 			  }
	.dbline 3459
; 		 break;
	xjmp L470
L2198:
	.dbline 3461
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3462
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 3463
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3465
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
	brne L2199
X550:
	.dbline 3465
	.dbline 3467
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
	.dbline 3469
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
	.dbline 3471
; 			// submenu count
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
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
	.dbline 3472
; 			}
	xjmp L470
L2199:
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
	brne L2210
X551:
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
	.dbline 3479
; 			// submenu count
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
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
	.dbline 3480
; 	  		}
	xjmp L470
L2210:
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
	xjmp L470
L2222:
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
	breq X787
	xjmp L2223
X787:
X552:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2223
X553:
	.dbline 3493
	.dbline 3494
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2229
X554:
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
L2229:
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
	.dbline 3500
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3502
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X788
	xjmp L470
X788:
X555:
	.dbline 3503
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3504
; 		 	  }
	xjmp L470
L2223:
	.dbline 3505
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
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
	breq X789
	xjmp L2233
X789:
X556:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2233
X557:
	.dbline 3505
	.dbline 3506
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2239
X558:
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
L2239:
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
	.dbline 3512
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3514
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X790
	xjmp L470
X790:
X559:
	.dbline 3515
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3516
; 		 	  }
	xjmp L470
L2233:
	.dbline 3517
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	breq X791
	xjmp L2243
X791:
X560:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2243
X561:
	.dbline 3517
	.dbline 3518
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2249
X562:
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
L2249:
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
	.dbline 3524
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3526
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X792
	xjmp L470
X792:
X563:
	.dbline 3527
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3528
; 		 	  }
	xjmp L470
L2243:
	.dbline 3529
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	breq X793
	xjmp L2253
X793:
X564:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2253
X565:
	.dbline 3529
	.dbline 3530
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L2259
X566:
	.dbline 3530
	.dbline 3531
; 			  	 MESSAGE_CREATOR_MENU_NAME4();
	xcall _MESSAGE_CREATOR_MENU_NAME4
	.dbline 3532
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 3533
; 				 }
L2259:
	.dbline 3535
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
	.dbline 3536
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3538
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X794
	xjmp L470
X794:
X567:
	.dbline 3539
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 3540
; 		 	  }
	xjmp L470
L2253:
	.dbline 3542
; 		
; 	 	 else{
	.dbline 3544
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3545
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3547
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
	.dbline 3549
; 		 	 
; 			  }
	.dbline 3550
; 		 break;
	xjmp L470
L2264:
	.dbline 3552
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3553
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
	brne L2265
X568:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2265
X569:
	.dbline 3553
	.dbline 3554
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
	.dbline 3555
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3556
; 		 	}
	xjmp L470
L2265:
	.dbline 3557
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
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
	brne L2271
X570:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2271
X571:
	.dbline 3557
	.dbline 3558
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
	.dbline 3559
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3560
; 		 	}
	xjmp L470
L2271:
	.dbline 3561
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	brne L2277
X572:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2277
X573:
	.dbline 3561
	.dbline 3562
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
	.dbline 3563
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3564
; 		 	}
	xjmp L470
L2277:
	.dbline 3565
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	brne L2283
X574:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2283
X575:
	.dbline 3565
	.dbline 3566
; 		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu4OID_Message
	ldi R19,>_Menu4OID_Message
	ldi R24,<_Menu4OID
	ldi R25,>_Menu4OID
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
	.dbline 3567
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3568
; 		 	}
	xjmp L470
L2283:
	.dbline 3570
; 		 
; 		  else {
	.dbline 3572
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3573
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3575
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
	.dbline 3577
; 		 	 
; 			  } 
	.dbline 3578
; 		 break;
	xjmp L470
L2290:
	.dbline 3580
; 	case CANMSG_GET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3582
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3583
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3585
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
	.dbline 3586
; 		 break;
	xjmp L470
L2292:
	.dbline 3589
; 	
; 	case CANMSG_SET_ARRAY_ELEMENT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3591
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3592
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3594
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
	.dbline 3595
; 		 break;
	xjmp L470
L2294:
	.dbline 3598
; 	
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3599
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3600
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3602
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
	.dbline 3603
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 3604
; 		 break;
	xjmp L470
L2296:
	.dbline 3606
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3608
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3609
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3611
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
	.dbline 3612
; 		 break;
	xjmp L470
L2298:
	.dbline 3614
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3616
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3617
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3619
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
	.dbline 3620
; 		 break;
	xjmp L470
L2300:
	.dbline 3622
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3624
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3625
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3627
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
	.dbline 3628
; 		 break;
	xjmp L470
L2302:
	.dbline 3631
; 	
; 	case OGP_GET_MENU_STATE:
; 		if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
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
	breq X795
	xjmp L2303
X795:
X576:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X796
	xjmp L2303
X796:
X577:
	.dbline 3631
	.dbline 3632
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3633
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3634
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3636
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3637
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3639
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3640
; 		 	}
	xjmp L470
L2303:
	.dbline 3641
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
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
	breq X797
	xjmp L2320
X797:
X578:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X798
	xjmp L2320
X798:
X579:
	.dbline 3641
	.dbline 3642
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3643
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3644
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3646
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3647
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3649
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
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
; 		 	}
	xjmp L470
L2320:
	.dbline 3651
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	breq X799
	xjmp L2337
X799:
X580:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X800
	xjmp L2337
X800:
X581:
	.dbline 3651
	.dbline 3652
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3653
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3654
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3656
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3657
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3659
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3660
; 		 	}
	xjmp L470
L2337:
	.dbline 3661
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	breq X801
	xjmp L2354
X801:
X582:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X802
	xjmp L2354
X802:
X583:
	.dbline 3661
	.dbline 3662
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3663
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3664
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3666
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3667
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3669
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 3670
; 		 	}
	xjmp L470
L2354:
	.dbline 3671
; 		else{
	.dbline 3672
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3673
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3674
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3676
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3677
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3679
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3680
; 		 	}
	.dbline 3681
; 		break;
	xjmp L470
L469:
	.dbline 3683
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3685
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3686
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3688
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
	.dbline 3689
; 		}
L470:
	.dbline -2
L468:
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
	.dbline 3724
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
	.dbline 3725
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3726
;  char *p = "www.ward-beck.com";
	ldi R24,<L2385
	ldi R25,>L2385
	movw R10,R24
	.dbline 3728
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3730
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3731
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3732
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 3733
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2390
L2389:
	.dbline 3735
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3736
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
	.dbline 3737
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3738
; 	   }
L2390:
	.dbline 3735
	cp R22,R20
	cpc R23,R21
	brlt L2389
X803:
	.dbline 3739
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3741
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3742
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
L2384:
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
	.dbline 3751
;  
; }
; /***************************************************************************
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_WEBSITE(void)
; {
	.dbline 3752
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3753
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3754
;  char *p = "Website";
	ldi R24,<L2397
	ldi R25,>L2397
	movw R10,R24
	.dbline 3756
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3758
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3759
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3760
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 3761
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3762
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3763
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3764
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3765
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 3766
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3767
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2408
L2407:
	.dbline 3768
;  while (i < string_length){
	.dbline 3769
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
	.dbline 3770
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3771
; 	   }
L2408:
	.dbline 3768
	cp R22,R20
	cpc R23,R21
	brlt L2407
X804:
	.dbline 3772
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3773
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3774
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3775
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3777
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3778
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
L2396:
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
	.dbline 3785
; }
; /*******************************************************************
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; */							   
; void MESSAGE_CREATOR_SUPPLIER_RESPONSE(void)
; {
	.dbline 3786
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3787
;  char *p = "Ward-Beck Systems";
	ldi R24,<L2420
	ldi R25,>L2420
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
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2425
L2424:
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
L2425:
	.dbline 3796
	cp R22,R20
	cpc R23,R21
	brlt L2424
X805:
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
L2419:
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
	.dbline 3808
;  
; }
; /*********************************************************************/
; void MESSAGE_CREATOR_SUPPLIER(void)
; {
	.dbline 3809
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3810
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3811
;  char *p = "Supplier";
	ldi R24,<L2432
	ldi R25,>L2432
	movw R10,R24
	.dbline 3813
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3815
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3816
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3817
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 3818
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3819
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3820
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3821
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3822
;  *(Current_Message + 8) = string_length;
	sts _Current_Message+8,R20
	.dbline 3823
;  *(Current_Message + 9) = WIDGET_TEXT_ENTRY;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 3824
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2443
L2442:
	.dbline 3825
;  while (i < string_length){
	.dbline 3826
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
	.dbline 3827
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3828
; 	   }
L2443:
	.dbline 3825
	cp R22,R20
	cpc R23,R21
	brlt L2442
X806:
	.dbline 3829
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3830
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3831
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3832
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3834
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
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
L2431:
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
	.dbline 3841
; }
; /**************************************************************************
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; */
; void MESSAGE_CREATOR_PRODUCT_RESPONSE(void)
; {
	.dbline 3842
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3843
;  char *p = "M6205C";
	ldi R24,<L2455
	ldi R25,>L2455
	movw R10,R24
	.dbline 3845
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 3847
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3848
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3849
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 3850
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2460
L2459:
	.dbline 3852
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3853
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
	.dbline 3854
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3855
; 	   }
L2460:
	.dbline 3852
	cp R22,R20
	cpc R23,R21
	brlt L2459
X807:
	.dbline 3856
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3858
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3859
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
L2454:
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
	.dbline 3868
;  
; }
; /*******************************************************************
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_PRODUCT(void)
; {
	.dbline 3869
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3870
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3871
;  char *p = "Product";
	ldi R24,<L2467
	ldi R25,>L2467
	movw R10,R24
	.dbline 3873
;  
;  string_length = strlen("Product");
	ldi R16,<L2467
	ldi R17,>L2467
	xcall _strlen
	movw R20,R16
	.dbline 3875
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3876
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3877
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 3878
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3879
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3880
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3881
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3882
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3883
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 3884
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2478
L2477:
	.dbline 3885
;  while (i < string_length){
	.dbline 3886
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
	.dbline 3887
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3888
; 	   }
L2478:
	.dbline 3885
	cp R22,R20
	cpc R23,R21
	brlt L2477
X808:
	.dbline 3889
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3890
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3891
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3892
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3894
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3895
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
L2466:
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
	.dbline 3901
; }
; /***********************************************************************
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; */
; void MESSAGE_CREATOR_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 3902
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3903
;  char *p = "1.00";
	ldi R24,<L2490
	ldi R25,>L2490
	movw R10,R24
	.dbline 3905
;  
;  string_length = strlen("1.00");
	ldi R16,<L2490
	ldi R17,>L2490
	xcall _strlen
	movw R20,R16
	.dbline 3907
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3908
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3909
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 3910
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2495
L2494:
	.dbline 3912
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3913
;  	   if (i == 3)
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L2497
X809:
	.dbline 3914
; 	   	  *(Current_Message + 4 + i) = 0x30 + SOFTWARE_VERSION;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L2498
L2497:
	.dbline 3916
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
L2498:
	.dbline 3917
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3918
; 	   }
L2495:
	.dbline 3912
	cp R22,R20
	cpc R23,R21
	brlt L2494
X810:
	.dbline 3919
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3921
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3922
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
L2489:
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
	.dbline 3932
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
	.dbline 3933
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3934
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 3935
;  char *p = "Software Rev";
	ldi R24,<L2505
	ldi R25,>L2505
	movw R10,R24
	.dbline 3937
;  
;  string_length = strlen("Software Rev");
	ldi R16,<L2505
	ldi R17,>L2505
	xcall _strlen
	movw R20,R16
	.dbline 3939
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3940
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3941
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 3942
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 3943
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 3944
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 3945
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 3946
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 3947
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 3948
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2516
L2515:
	.dbline 3949
;  while (i < string_length){
	.dbline 3950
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
	.dbline 3951
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3952
; 	   }
L2516:
	.dbline 3949
	cp R22,R20
	cpc R23,R21
	brlt L2515
X811:
	.dbline 3953
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3954
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3955
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 3956
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 3958
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3959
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
L2504:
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
	.dbline 3971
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
	.dbline 3972
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 3973
;  char *p = "MD-SDI Embedded Audio Processor w/ VANC Detection";
	ldi R24,<L2528
	ldi R25,>L2528
	movw R10,R24
	.dbline 3975
;  
;  string_length = strlen("MD-SDI Embedded Audio Processor w/ VANC Detection");
	ldi R16,<L2528
	ldi R17,>L2528
	xcall _strlen
	movw R20,R16
	.dbline 3977
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 3978
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 3979
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 3980
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2533
L2532:
	.dbline 3982
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 3983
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
	.dbline 3984
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 3985
; 	   }
L2533:
	.dbline 3982
	cp R22,R20
	cpc R23,R21
	brlt L2532
X812:
	.dbline 3986
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 3988
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 3989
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
L2527:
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
	.dbline 3998
;  
; }
; /****************************************************************
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_NAME(void)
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
;  char *p = "Name";
	ldi R24,<L2540
	ldi R25,>L2540
	movw R10,R24
	.dbline 4003
;  
;  string_length = strlen("Name");
	ldi R16,<L2540
	ldi R17,>L2540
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
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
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
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 4014
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2551
L2550:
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
L2551:
	.dbline 4015
	cp R22,R20
	cpc R23,R21
	brlt L2550
X813:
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
L2539:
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
	.dbline 4030
; }
; /*******************************************************************************/
; #define P21_ENTRIES 9
; void MESSAGE_CREATOR_PARAMETER_21(void)
; {
	.dbline 4032
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	.dbline 4032
	std y+59,R1
	std y+58,R0
	.dbline 4032
	clr R20
	clr R21
	.dbline 4033
;  char version_number = 0;
	clr R14
	.dbline 4034
;  char *p = "SDI";
	ldi R24,<L2563
	ldi R25,>L2563
	movw R12,R24
	.dbline 4040
;  
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = strlen("SDI");
	ldi R16,<L2563
	ldi R17,>L2563
	xcall _strlen
	movw R22,R16
	.dbline 4042
;  
;  p_entries[0] = "Unlocked";
	ldi R24,<L2564
	ldi R25,>L2564
	std y+21,R25
	std y+20,R24
	.dbline 4043
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+39,R25
	std y+38,R24
	.dbline 4044
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+20
	ldd R17,y+21
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 4046
;  
;  p_entries[1] = "SD 525";
	ldi R24,<L2566
	ldi R25,>L2566
	std y+23,R25
	std y+22,R24
	.dbline 4047
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+41,R25
	std y+40,R24
	.dbline 4048
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+22
	ldd R17,y+23
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 4050
;  
;  p_entries[2] = "SD 625";
	ldi R24,<L2571
	ldi R25,>L2571
	std y+25,R25
	std y+24,R24
	.dbline 4051
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+43,R25
	std y+42,R24
	.dbline 4052
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+24
	ldd R17,y+25
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 4054
;  
;  p_entries[3] = "HD 1080i/50";
	ldi R24,<L2576
	ldi R25,>L2576
	std y+27,R25
	std y+26,R24
	.dbline 4055
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+45,R25
	std y+44,R24
	.dbline 4056
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+26
	ldd R17,y+27
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 4058
;  
;  p_entries[4] = "HD 1080i/59.94";
	ldi R24,<L2581
	ldi R25,>L2581
	std y+29,R25
	std y+28,R24
	.dbline 4059
;  value[4] = 0x0400;
	ldi R24,1024
	ldi R25,4
	std y+47,R25
	std y+46,R24
	.dbline 4060
;  string_length_entries[4] = strlen(p_entries[4]);
	ldd R16,y+28
	ldd R17,y+29
	xcall _strlen
	movw R10,R16
	std y+11,R11
	std y+10,R10
	.dbline 4062
;  
;  p_entries[5] = "HD 1080i/59.94";
	ldi R24,<L2581
	ldi R25,>L2581
	std y+31,R25
	std y+30,R24
	.dbline 4063
;  value[5] = 0x0500;
	ldi R24,1280
	ldi R25,5
	std y+49,R25
	std y+48,R24
	.dbline 4064
;  string_length_entries[5] = strlen(p_entries[5]);
	ldd R16,y+30
	ldd R17,y+31
	xcall _strlen
	movw R10,R16
	std y+13,R11
	std y+12,R10
	.dbline 4066
;  
;  p_entries[6] = "HD 720p/59.94";
	ldi R24,<L2590
	ldi R25,>L2590
	std y+33,R25
	std y+32,R24
	.dbline 4067
;  value[6] = 0x0600;
	ldi R24,1536
	ldi R25,6
	std y+51,R25
	std y+50,R24
	.dbline 4068
;  string_length_entries[6] = strlen(p_entries[6]);
	ldd R16,y+32
	ldd R17,y+33
	xcall _strlen
	movw R10,R16
	std y+15,R11
	std y+14,R10
	.dbline 4070
;  
;  p_entries[7] = "HD 720p/60";
	ldi R24,<L2595
	ldi R25,>L2595
	std y+35,R25
	std y+34,R24
	.dbline 4071
;  value[7] = 0x0700;
	ldi R24,1792
	ldi R25,7
	std y+53,R25
	std y+52,R24
	.dbline 4072
;  string_length_entries[7] = strlen(p_entries[7]);
	ldd R16,y+34
	ldd R17,y+35
	xcall _strlen
	movw R10,R16
	std y+17,R11
	std y+16,R10
	.dbline 4074
;  
;  p_entries[8] = "Locked";
	ldi R24,<L2600
	ldi R25,>L2600
	std y+37,R25
	std y+36,R24
	.dbline 4075
;  value[8] = 0x0800;
	ldi R24,2048
	ldi R25,8
	std y+55,R25
	std y+54,R24
	.dbline 4076
;  string_length_entries[8] = strlen(p_entries[8]);
	ldd R16,y+36
	ldd R17,y+37
	xcall _strlen
	movw R10,R16
	std y+19,R11
	std y+18,R10
	.dbline 4078
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4079
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4080
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4081
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4082
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4083
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4084
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4085
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4086
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4087
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4088
;  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L2614
L2613:
	.dbline 4089
;  while (i < string_length_parameter){
	.dbline 4090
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
	.dbline 4091
; 	   i++;
	ldd R24,y+56
	ldd R25,y+57
	adiw R24,1
	std y+57,R25
	std y+56,R24
	.dbline 4092
; 	   }
L2614:
	.dbline 4089
	ldd R0,y+56
	ldd R1,y+57
	cp R0,R22
	cpc R1,R23
	brlt L2613
X814:
	.dbline 4093
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4094
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 4095
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4096
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 4097
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4098
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4099
;  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L2625
L2624:
	.dbline 4100
;  while (j < P21_ENTRIES){
	.dbline 4102
;  	  
; 	  WDR();
	wdr
	.dbline 4103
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
	.dbline 4104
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
	.dbline 4105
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
	.dbline 4106
;  	  i = 0;
	clr R0
	clr R1
	std y+57,R1
	std y+56,R0
	xjmp L2628
L2627:
	.dbline 4107
; 	  while (i < string_length_entries[j]){
	.dbline 4108
;  	   		WDR();
	wdr
	.dbline 4109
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
	.dbline 4110
; 	   		i++;
	ldd R24,y+56
	ldd R25,y+57
	adiw R24,1
	std y+57,R25
	std y+56,R24
	.dbline 4111
; 	   		}
L2628:
	.dbline 4107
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
	brge X817
	xjmp L2627
X817:
X815:
	.dbline 4112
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
	.dbline 4113
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4114
; 	  j++;
	ldd R24,y+58
	ldd R25,y+59
	adiw R24,1
	std y+59,R25
	std y+58,R24
	.dbline 4115
;  	  }
L2625:
	.dbline 4100
	ldd R24,y+58
	ldd R25,y+59
	cpi R24,9
	ldi R30,0
	cpc R25,R30
	brge X818
	xjmp L2624
X818:
X816:
	.dbline 4117
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4118
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4120
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4121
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
L2562:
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
	.dbline 4126
; }
; /*************************************************************************************/
; #define P22_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_22(void)
; {
	.dbline 4128
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 4128
	std y+29,R1
	std y+28,R0
	.dbline 4128
	clr R20
	clr R21
	.dbline 4129
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4130
;  char *p = "External AES Input 1";
	ldi R24,<L2637
	ldi R25,>L2637
	movw R12,R24
	.dbline 4136
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4138
;  
;  p_entries[0] = "Locked";
	ldi R24,<L2600
	ldi R25,>L2600
	std y+11,R25
	std y+10,R24
	.dbline 4139
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 4140
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 4142
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L2639
	ldi R25,>L2639
	std y+13,R25
	std y+12,R24
	.dbline 4143
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 4144
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 4146
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L2644
	ldi R25,>L2644
	std y+15,R25
	std y+14,R24
	.dbline 4147
;  value[2] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 4148
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 4150
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L2649
	ldi R25,>L2649
	std y+17,R25
	std y+16,R24
	.dbline 4151
;  value[3] = 0x0003;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 4152
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 4155
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4156
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4157
;  *(Current_Message + 2) = 0x02;
	sts _Current_Message+2,R24
	.dbline 4158
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4159
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 4160
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4161
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4162
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4163
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4164
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4165
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L2663
L2662:
	.dbline 4166
;  while (i < string_length_parameter){
	.dbline 4167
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
	.dbline 4168
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 4169
; 	   }
L2663:
	.dbline 4166
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L2662
X819:
	.dbline 4170
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4171
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4172
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4173
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 4174
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4175
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4176
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L2674
L2673:
	.dbline 4177
;  while (j < P22_ENTRIES){
	.dbline 4179
;  	  
; 	  WDR();
	wdr
	.dbline 4180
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
	.dbline 4181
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
	.dbline 4182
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
	.dbline 4183
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L2677
L2676:
	.dbline 4184
; 	  while (i < string_length_entries[j]){
	.dbline 4185
;  	   		WDR();
	wdr
	.dbline 4186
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
	.dbline 4187
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 4188
; 	   		}
L2677:
	.dbline 4184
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
	brge X822
	xjmp L2676
X822:
X820:
	.dbline 4189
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
	.dbline 4190
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4191
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 4192
;  	  }
L2674:
	.dbline 4177
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X823
	xjmp L2673
X823:
X821:
	.dbline 4194
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4195
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4197
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4198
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
L2636:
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
	.dbline 4203
; }
; /*******************************************************************************/
; #define P23_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_23(void)
; {
	.dbline 4205
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 4205
	std y+29,R1
	std y+28,R0
	.dbline 4205
	clr R20
	clr R21
	.dbline 4206
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 4207
;  char *p = "External AES Input 2";
	ldi R24,<L2686
	ldi R25,>L2686
	movw R12,R24
	.dbline 4213
;  
;  int string_length_entries[P23_ENTRIES];
;  int value[P23_ENTRIES];
;  char *p_entries[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4215
;  
;  p_entries[0] = "Locked";
	ldi R24,<L2600
	ldi R25,>L2600
	std y+11,R25
	std y+10,R24
	.dbline 4216
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 4217
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 4219
;  
;  p_entries[1] = "Locked-PCM";
	ldi R24,<L2639
	ldi R25,>L2639
	std y+13,R25
	std y+12,R24
	.dbline 4220
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 4221
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 4223
;  
;  p_entries[2] = "Locked-Dolby E";
	ldi R24,<L2644
	ldi R25,>L2644
	std y+15,R25
	std y+14,R24
	.dbline 4224
;  value[2] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 4225
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 4227
;  
;  p_entries[3] = "Locked-Dolby AC3";
	ldi R24,<L2649
	ldi R25,>L2649
	std y+17,R25
	std y+16,R24
	.dbline 4228
;  value[3] = 0x0003;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 4229
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 4232
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4233
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4234
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 4235
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4236
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4237
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4238
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4239
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4240
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4241
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4242
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L2709
L2708:
	.dbline 4243
;  while (i < string_length_parameter){
	.dbline 4244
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
	.dbline 4245
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 4246
; 	   }
L2709:
	.dbline 4243
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L2708
X824:
	.dbline 4247
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4248
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4249
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4250
;  *(Current_Message + 11 + string_length_parameter + 3) = P23_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 4251
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4252
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4253
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L2720
L2719:
	.dbline 4254
;  while (j < P23_ENTRIES){
	.dbline 4256
;  	  
; 	  WDR();
	wdr
	.dbline 4257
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
	.dbline 4258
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
	.dbline 4259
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
	.dbline 4260
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L2723
L2722:
	.dbline 4261
; 	  while (i < string_length_entries[j]){
	.dbline 4262
;  	   		WDR();
	wdr
	.dbline 4263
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
	.dbline 4264
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 4265
; 	   		}
L2723:
	.dbline 4261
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
	brge X827
	xjmp L2722
X827:
X825:
	.dbline 4266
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
	.dbline 4267
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4268
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 4269
;  	  }
L2720:
	.dbline 4254
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X828
	xjmp L2719
X828:
X826:
	.dbline 4271
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4272
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4274
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4275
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
L2685:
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
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+44
	.even
_MESSAGE_CREATOR_PARAMETER_2D::
	xcall push_xgsetF0FC
	sbiw R28,46
	.dbline -1
	.dbline 4280
; }
; /*****************************************************************************/
; #define P2D_ENTRIES 21
; void MESSAGE_CREATOR_PARAMETER_2D(void)
; {
	.dbline 4282
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	.dbline 4282
	clr R10
	clr R11
	.dbline 4282
	clr R20
	clr R21
	.dbline 4283
;  char version_number = 0;
	clr R14
	.dbline 4284
;  char *p = "VANC Detected";
	ldi R24,<L2732
	ldi R25,>L2732
	movw R12,R24
	.dbline 4289
;  
;  int string_length_entries;
;  char *p_entries[P2D_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4291
;  
;  p_entries[0] = "Not Detected";
	ldi R24,<L2733
	ldi R25,>L2733
	std y+3,R25
	std y+2,R24
	.dbline 4292
;  p_entries[1] = "Line 1";
	ldi R24,<L2735
	ldi R25,>L2735
	std y+5,R25
	std y+4,R24
	.dbline 4293
;  p_entries[2] = "Line 2";
	ldi R24,<L2737
	ldi R25,>L2737
	std y+7,R25
	std y+6,R24
	.dbline 4294
;  p_entries[3] = "Line 3";
	ldi R24,<L2739
	ldi R25,>L2739
	std y+9,R25
	std y+8,R24
	.dbline 4295
;  p_entries[4] = "Line 4";
	ldi R24,<L2741
	ldi R25,>L2741
	std y+11,R25
	std y+10,R24
	.dbline 4296
;  p_entries[5] = "Line 5";
	ldi R24,<L2743
	ldi R25,>L2743
	std y+13,R25
	std y+12,R24
	.dbline 4297
;  p_entries[6] = "Line 6";
	ldi R24,<L2745
	ldi R25,>L2745
	std y+15,R25
	std y+14,R24
	.dbline 4298
;  p_entries[7] = "Line 7";
	ldi R24,<L2747
	ldi R25,>L2747
	std y+17,R25
	std y+16,R24
	.dbline 4299
;  p_entries[8] = "Line 8";
	ldi R24,<L2749
	ldi R25,>L2749
	std y+19,R25
	std y+18,R24
	.dbline 4300
;  p_entries[9] = "Line 9";
	ldi R24,<L2751
	ldi R25,>L2751
	std y+21,R25
	std y+20,R24
	.dbline 4301
;  p_entries[10] = "Line 10";
	ldi R24,<L2753
	ldi R25,>L2753
	std y+23,R25
	std y+22,R24
	.dbline 4302
;  p_entries[11] = "Line 11";
	ldi R24,<L2755
	ldi R25,>L2755
	std y+25,R25
	std y+24,R24
	.dbline 4303
;  p_entries[12] = "Line 12";
	ldi R24,<L2757
	ldi R25,>L2757
	std y+27,R25
	std y+26,R24
	.dbline 4304
;  p_entries[13] = "Line 13";
	ldi R24,<L2759
	ldi R25,>L2759
	std y+29,R25
	std y+28,R24
	.dbline 4305
;  p_entries[14] = "Line 14";
	ldi R24,<L2761
	ldi R25,>L2761
	std y+31,R25
	std y+30,R24
	.dbline 4306
;  p_entries[15] = "Line 15";
	ldi R24,<L2763
	ldi R25,>L2763
	std y+33,R25
	std y+32,R24
	.dbline 4307
;  p_entries[16] = "Line 16";
	ldi R24,<L2765
	ldi R25,>L2765
	std y+35,R25
	std y+34,R24
	.dbline 4308
;  p_entries[17] = "Line 17";
	ldi R24,<L2767
	ldi R25,>L2767
	std y+37,R25
	std y+36,R24
	.dbline 4309
;  p_entries[18] = "Line 18";
	ldi R24,<L2769
	ldi R25,>L2769
	std y+39,R25
	std y+38,R24
	.dbline 4310
;  p_entries[19] = "Line 19";
	ldi R24,<L2771
	ldi R25,>L2771
	std y+41,R25
	std y+40,R24
	.dbline 4311
;  p_entries[20] = "Line 20";
	ldi R24,<L2773
	ldi R25,>L2773
	std y+43,R25
	std y+42,R24
	.dbline 4313
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4314
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4315
;  *(Current_Message + 2) = 0x0D;
	ldi R24,13
	sts _Current_Message+2,R24
	.dbline 4316
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4317
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4318
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4319
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4320
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4321
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4322
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4323
;  i = 0;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	xjmp L2784
L2783:
	.dbline 4324
;  while (i < string_length_parameter){
	.dbline 4325
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+44
	ldd R31,y+45
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+44
	ldd R31,y+45
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4326
; 	   i++;
	ldd R24,y+44
	ldd R25,y+45
	adiw R24,1
	std y+45,R25
	std y+44,R24
	.dbline 4327
; 	   }
L2784:
	.dbline 4324
	ldd R0,y+44
	ldd R1,y+45
	cp R0,R22
	cpc R1,R23
	brlt L2783
X829:
	.dbline 4328
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4329
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4330
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4331
;  *(Current_Message + 11 + string_length_parameter + 3) = P2D_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,21
	std z+0,R24
	.dbline 4332
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4333
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4334
;  i = 0;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	xjmp L2795
L2794:
	.dbline 4335
;  while (j < P2D_ENTRIES){
	.dbline 4336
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
	.dbline 4337
;    	  WDR();
	wdr
	.dbline 4338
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
	.dbline 4339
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
	.dbline 4340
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
	.dbline 4341
;  	  i = 0;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	xjmp L2798
L2797:
	.dbline 4342
; 	  while (i < string_length_entries){
	.dbline 4343
;  	   		WDR();
	wdr
	.dbline 4344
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
	ldd R30,y+44
	ldd R31,y+45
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
	ldd R26,y+44
	ldd R27,y+45
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 4345
; 	   		i++;
	ldd R24,y+44
	ldd R25,y+45
	adiw R24,1
	std y+45,R25
	std y+44,R24
	.dbline 4346
; 	   		}
L2798:
	.dbline 4342
	ldd R0,y+44
	ldd R1,y+45
	cp R0,R14
	cpc R1,R15
	brlt L2797
X830:
	.dbline 4347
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
	.dbline 4348
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4349
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4350
;  	  }
L2795:
	.dbline 4335
	movw R24,R10
	cpi R24,21
	ldi R30,0
	cpc R25,R30
	brge X832
	xjmp L2794
X832:
X831:
	.dbline 4352
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4353
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4355
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4356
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
L2731:
	.dbline 0 ; func end
	adiw R28,46
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[42:21]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 44 I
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
	.dbline 4361
; }
; /******************************************************************************/
; #define P2E_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_2E(void)
; {
	.dbline 4363
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 4363
	.dbline 4363
	.dbline 4364
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 4365
;  char *p = "VANC Line Number";
	ldi R24,<L2807
	ldi R25,>L2807
	movw R14,R24
	.dbline 4372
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
	.dbline 4374
;  
;  lower = 0x0000;
	clr R12
	clr R13
	.dbline 4375
;  upper = 0x07FF;
	ldi R24,2047
	ldi R25,7
	movw R10,R24
	.dbline 4376
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4378
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4379
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4380
;  *(Current_Message + 2) = 0x0E;
	ldi R24,14
	sts _Current_Message+2,R24
	.dbline 4381
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 4382
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4383
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4384
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4385
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4386
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4387
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4388
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L2818
L2817:
	.dbline 4389
;  while (i < string_length_parameter){
	.dbline 4390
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
	.dbline 4391
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 4392
; 	   }
L2818:
	.dbline 4389
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L2817
X833:
	.dbline 4393
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4394
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4395
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4396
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
	.dbline 4397
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4398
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
	.dbline 4399
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4400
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
	.dbline 4401
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4403
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4405
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4406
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
L2806:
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
	.dbline 4417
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
	.dbline 4418
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4419
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4420
;  char *p = "Embedded Audio";
	ldi R24,<L2843
	ldi R25,>L2843
	movw R10,R24
	.dbline 4422
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4424
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4425
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4426
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 4427
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4428
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4429
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4430
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 4431
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4432
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 4433
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L2854
L2853:
	.dbline 4434
;  while (i < string_length){
	.dbline 4435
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
	.dbline 4436
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4437
; 	   }
L2854:
	.dbline 4434
	cp R22,R20
	cpc R23,R21
	brlt L2853
X834:
	.dbline 4438
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4439
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4440
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4441
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4443
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4444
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
L2842:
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
	.dbline 4452
; }
; /*****************************************************************************
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; */
; void MESSAGE_CREATOR_PARAMETER_2F_RESPONSE(void)
; {
	.dbline 4453
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4454
;  char *p = "EEPP  ----  ----  ----";
	ldi R24,<L2866
	ldi R25,>L2866
	movw R10,R24
	.dbline 4456
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4458
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4459
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4460
;  *(Current_Message + 2) = 0x0F;
	ldi R24,15
	sts _Current_Message+2,R24
	.dbline 4461
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L2871
L2870:
	.dbline 4463
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4464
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
	.dbline 4465
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4466
; 	   }
L2871:
	.dbline 4463
	cp R22,R20
	cpc R23,R21
	brlt L2870
X835:
	.dbline 4467
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4469
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4470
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
L2865:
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
	.dbline 4476
;  
; }
; /******************************************************************************/
; #define P210_ENTRIES 24
; void MESSAGE_CREATOR_PARAMETER_210(void)
; {
	.dbline 4478
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	.dbline 4478
	clr R10
	clr R11
	.dbline 4478
	clr R20
	clr R21
	.dbline 4479
;  char version_number = 0;
	clr R14
	.dbline 4480
;  char *p = "Configuration";
	ldi R24,<L2878
	ldi R25,>L2878
	movw R12,R24
	.dbline 4485
;  
;  int string_length_entries;
;  char *p_entries[P210_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4487
;  
;  p_entries[0] = "5.1+2";
	ldi R24,<L2879
	ldi R25,>L2879
	std y+3,R25
	std y+2,R24
	.dbline 4488
;  p_entries[1] = "5.1+2x1";
	ldi R24,<L2881
	ldi R25,>L2881
	std y+5,R25
	std y+4,R24
	.dbline 4489
;  p_entries[2] = "4+4";
	ldi R24,<L2883
	ldi R25,>L2883
	std y+7,R25
	std y+6,R24
	.dbline 4490
;  p_entries[3] = "4+2+2";
	ldi R24,<L2885
	ldi R25,>L2885
	std y+9,R25
	std y+8,R24
	.dbline 4491
;  p_entries[4] = "4+2+2x1";
	ldi R24,<L2887
	ldi R25,>L2887
	std y+11,R25
	std y+10,R24
	.dbline 4492
;  p_entries[5] = "4+4x1";
	ldi R24,<L2889
	ldi R25,>L2889
	std y+13,R25
	std y+12,R24
	.dbline 4493
;  p_entries[6] = "4x2";
	ldi R24,<L2891
	ldi R25,>L2891
	std y+15,R25
	std y+14,R24
	.dbline 4494
;  p_entries[7] = "3x2+2x1";
	ldi R24,<L2893
	ldi R25,>L2893
	std y+17,R25
	std y+16,R24
	.dbline 4495
;  p_entries[8] = "2x2+4x2";
	ldi R24,<L2895
	ldi R25,>L2895
	std y+19,R25
	std y+18,R24
	.dbline 4496
;  p_entries[9] = "2+6x1";
	ldi R24,<L2897
	ldi R25,>L2897
	std y+21,R25
	std y+20,R24
	.dbline 4497
;  p_entries[10] = "8x1";
	ldi R24,<L2899
	ldi R25,>L2899
	std y+23,R25
	std y+22,R24
	.dbline 4498
;  p_entries[11] = "5.1";
	ldi R24,<L2901
	ldi R25,>L2901
	std y+25,R25
	std y+24,R24
	.dbline 4499
;  p_entries[12] = "4+2";
	ldi R24,<L2903
	ldi R25,>L2903
	std y+27,R25
	std y+26,R24
	.dbline 4500
;  p_entries[13] = "4+2x1";
	ldi R24,<L2905
	ldi R25,>L2905
	std y+29,R25
	std y+28,R24
	.dbline 4501
;  p_entries[14] = "3x2";
	ldi R24,<L2907
	ldi R25,>L2907
	std y+31,R25
	std y+30,R24
	.dbline 4502
;  p_entries[15] = "2x2+2x1";
	ldi R24,<L2909
	ldi R25,>L2909
	std y+33,R25
	std y+32,R24
	.dbline 4503
;  p_entries[16] = "2+4x1";
	ldi R24,<L2911
	ldi R25,>L2911
	std y+35,R25
	std y+34,R24
	.dbline 4504
;  p_entries[17] = "6x1";
	ldi R24,<L2913
	ldi R25,>L2913
	std y+37,R25
	std y+36,R24
	.dbline 4505
;  p_entries[18] = "4";
	ldi R24,<L2915
	ldi R25,>L2915
	std y+39,R25
	std y+38,R24
	.dbline 4506
;  p_entries[19] = "2+2";
	ldi R24,<L2917
	ldi R25,>L2917
	std y+41,R25
	std y+40,R24
	.dbline 4507
;  p_entries[20] = "2+2x1";
	ldi R24,<L2919
	ldi R25,>L2919
	std y+43,R25
	std y+42,R24
	.dbline 4508
;  p_entries[21] = "4x1";
	ldi R24,<L2921
	ldi R25,>L2921
	std y+45,R25
	std y+44,R24
	.dbline 4509
;  p_entries[22] = "7.1";
	ldi R24,<L2923
	ldi R25,>L2923
	std y+47,R25
	std y+46,R24
	.dbline 4510
;  p_entries[23] = "7.1 Screen";
	ldi R24,<L2925
	ldi R25,>L2925
	std y+49,R25
	std y+48,R24
	.dbline 4512
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4513
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4514
;  *(Current_Message + 2) = 0x10;
	ldi R24,16
	sts _Current_Message+2,R24
	.dbline 4515
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4516
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4517
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4518
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4519
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4520
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4521
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4522
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2936
L2935:
	.dbline 4523
;  while (i < string_length_parameter){
	.dbline 4524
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
	.dbline 4525
; 	   i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 4526
; 	   }
L2936:
	.dbline 4523
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R22
	cpc R1,R23
	brlt L2935
X836:
	.dbline 4527
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4528
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4529
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4530
;  *(Current_Message + 11 + string_length_parameter + 3) = P210_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,24
	std z+0,R24
	.dbline 4531
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4532
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4533
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2947
L2946:
	.dbline 4534
;  while (j < P210_ENTRIES){
	.dbline 4535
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
	.dbline 4536
;    	  WDR();
	wdr
	.dbline 4537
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
	.dbline 4538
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
	.dbline 4539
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
	.dbline 4540
;  	  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L2950
L2949:
	.dbline 4541
; 	  while (i < string_length_entries){
	.dbline 4542
;  	   		WDR();
	wdr
	.dbline 4543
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
	.dbline 4544
; 	   		i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 4545
; 	   		}
L2950:
	.dbline 4541
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R14
	cpc R1,R15
	brlt L2949
X837:
	.dbline 4546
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
	.dbline 4547
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4548
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4549
;  	  }
L2947:
	.dbline 4534
	movw R24,R10
	cpi R24,24
	ldi R30,0
	cpc R25,R30
	brge X839
	xjmp L2946
X839:
X838:
	.dbline 4551
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4552
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4554
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4555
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
L2877:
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
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+34
	.even
_MESSAGE_CREATOR_PARAMETER_214::
	xcall push_xgsetF0FC
	sbiw R28,36
	.dbline -1
	.dbline 4560
; }
; /**********************************************************************************/
; #define P214_ENTRIES 16
; void MESSAGE_CREATOR_PARAMETER_214(void)
; {
	.dbline 4562
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	.dbline 4562
	clr R10
	clr R11
	.dbline 4562
	clr R20
	clr R21
	.dbline 4563
;  char version_number = 0;
	clr R14
	.dbline 4564
;  char *p = "Frame Rate";
	ldi R24,<L2959
	ldi R25,>L2959
	movw R12,R24
	.dbline 4569
;  
;  int string_length_entries;
;  char *p_entries[P214_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 4571
;  
;  p_entries[0] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+3,R25
	std y+2,R24
	.dbline 4572
;  p_entries[1] = "23.98 Hz";
	ldi R24,<L2962
	ldi R25,>L2962
	std y+5,R25
	std y+4,R24
	.dbline 4573
;  p_entries[2] = "24 Hz";
	ldi R24,<L2964
	ldi R25,>L2964
	std y+7,R25
	std y+6,R24
	.dbline 4574
;  p_entries[3] = "25 Hz";
	ldi R24,<L2966
	ldi R25,>L2966
	std y+9,R25
	std y+8,R24
	.dbline 4575
;  p_entries[4] = "29.97 Hz";
	ldi R24,<L2968
	ldi R25,>L2968
	std y+11,R25
	std y+10,R24
	.dbline 4576
;  p_entries[5] = "30 Hz";
	ldi R24,<L2970
	ldi R25,>L2970
	std y+13,R25
	std y+12,R24
	.dbline 4577
;  p_entries[6] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+15,R25
	std y+14,R24
	.dbline 4578
;  p_entries[7] = "Reserved";
	std y+17,R25
	std y+16,R24
	.dbline 4579
;  p_entries[8] = "Reserved";
	std y+19,R25
	std y+18,R24
	.dbline 4580
;  p_entries[9] = "Reserved";
	std y+21,R25
	std y+20,R24
	.dbline 4581
;  p_entries[10] = "Reserved";
	std y+23,R25
	std y+22,R24
	.dbline 4582
;  p_entries[11] = "Reserved";
	std y+25,R25
	std y+24,R24
	.dbline 4583
;  p_entries[12] = "Reserved";
	std y+27,R25
	std y+26,R24
	.dbline 4584
;  p_entries[13] = "Reserved";
	std y+29,R25
	std y+28,R24
	.dbline 4585
;  p_entries[14] = "Reserved";
	std y+31,R25
	std y+30,R24
	.dbline 4586
;  p_entries[15] = "Reserved";
	std y+33,R25
	std y+32,R24
	.dbline 4588
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4589
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4590
;  *(Current_Message + 2) = 0x14;
	ldi R24,20
	sts _Current_Message+2,R24
	.dbline 4591
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 4592
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4593
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4594
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4595
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4596
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4597
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4598
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L2991
L2990:
	.dbline 4599
;  while (i < string_length_parameter){
	.dbline 4600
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
	.dbline 4601
; 	   i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 4602
; 	   }
L2991:
	.dbline 4599
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R22
	cpc R1,R23
	brlt L2990
X840:
	.dbline 4603
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4604
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 4605
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4606
;  *(Current_Message + 11 + string_length_parameter + 3) = P214_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 4607
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 4608
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 4609
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3002
L3001:
	.dbline 4610
;  while (j < P214_ENTRIES){
	.dbline 4611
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
	.dbline 4612
;  	  WDR();
	wdr
	.dbline 4613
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
	.dbline 4614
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
	.dbline 4615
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
	.dbline 4616
;  	  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3005
L3004:
	.dbline 4617
; 	  while (i < string_length_entries){
	.dbline 4618
;  	   		WDR();
	wdr
	.dbline 4619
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
	.dbline 4620
; 	   		i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 4621
; 	   		}
L3005:
	.dbline 4617
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R14
	cpc R1,R15
	brlt L3004
X841:
	.dbline 4622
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
	.dbline 4623
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 4624
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 4625
;  	  }
L3002:
	.dbline 4610
	movw R24,R10
	cpi R24,16
	ldi R30,0
	cpc R25,R30
	brge X843
	xjmp L3001
X843:
X842:
	.dbline 4627
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 4628
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 4630
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4631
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
L2958:
	.dbline 0 ; func end
	adiw R28,36
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[32:16]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 34 I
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
	.dbline 4643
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
	.dbline 4645
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 4645
	.dbline 4645
	.dbline 4646
;  char version_number = 2;
	ldi R24,2
	std y+16,R24
	.dbline 4647
;  char *p = "Revision id";
	ldi R24,<L3014
	ldi R25,>L3014
	movw R14,R24
	.dbline 4654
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
	.dbline 4656
;  
;  lower = 0;
	clr R12
	clr R13
	.dbline 4657
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 4658
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 4660
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4661
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 4662
;  *(Current_Message + 2) = 0x15;
	ldi R24,21
	sts _Current_Message+2,R24
	.dbline 4663
;  *(Current_Message + 4) = version_number;
	ldd R0,y+16
	sts _Current_Message+4,R0
	.dbline 4664
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 4665
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 4666
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4667
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4668
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 4669
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 4670
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L3025
L3024:
	.dbline 4671
;  while (i < string_length_parameter){
	.dbline 4672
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
	.dbline 4673
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 4674
; 	   }
L3025:
	.dbline 4671
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R20
	cpc R1,R21
	brlt L3024
X844:
	.dbline 4675
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4676
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 4677
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 4678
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
	.dbline 4679
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 4680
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
	.dbline 4681
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 4682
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
	.dbline 4683
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 4685
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 4687
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4688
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
L3013:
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
	.dbline 4743
; }
; /****************************************************************************
; #define P216_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_216(void)
; {
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
;  char version_number = 2;
;  char *p = "Originator id";
;  
;  int string_length_entries[P216_ENTRIES];
;  int value[P216_ENTRIES];
;  char *p_entries[P216_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
;  
;  lower = 0;
;  upper = 15;
;  step = 1;
;   
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = 0x02;
;  *(Current_Message + 2) = 0x16;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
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
; /***********************************************************************************/
; #define P51_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_51(void)
; {
	.dbline 4744
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4745
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4746
;  char *p = "Raw Data";
	ldi R24,<L3050
	ldi R25,>L3050
	movw R10,R24
	.dbline 4748
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4750
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4751
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4752
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 4753
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4754
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4755
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4756
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4757
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4758
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4759
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3061
L3060:
	.dbline 4760
;  while (i < string_length){
	.dbline 4761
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
	.dbline 4762
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4763
; 	   }
L3061:
	.dbline 4760
	cp R22,R20
	cpc R23,R21
	brlt L3060
X845:
	.dbline 4764
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4765
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4766
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4767
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4769
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4770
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
L3049:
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
	.dbline 4775
; }
; /***************************************************************************************/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52(void)
; {
	.dbline 4776
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4777
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4778
;  char *p = "Metadata";
	ldi R24,<L3073
	ldi R25,>L3073
	movw R10,R24
	.dbline 4780
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4782
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4783
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4784
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4785
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4786
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4787
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4788
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4789
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4790
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 4791
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3084
L3083:
	.dbline 4792
;  while (i < string_length){
	.dbline 4793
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
	.dbline 4794
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4795
; 	   }
L3084:
	.dbline 4792
	cp R22,R20
	cpc R23,R21
	brlt L3083
X846:
	.dbline 4796
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4797
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4798
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4799
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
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
L3072:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_52_RESPONSE _MESSAGE_CREATOR_PARAMETER_52_RESPONSE fV
; version_number -> R20
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_52_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 4808
; }
; /******************************************************************************
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_52_RESPONSE(void)
; {
	.dbline 4809
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4810
;  char version_number = 2;
	.dbline 4811
;  char *p = "Dolby AC-3";
	ldi R24,<L3096
	ldi R25,>L3096
	movw R10,R24
	.dbline 4813
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4815
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4816
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4817
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 4818
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3101
L3100:
	.dbline 4820
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4821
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
	.dbline 4822
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4823
; 	   }
L3101:
	.dbline 4820
	cp R22,R20
	cpc R23,R21
	brlt L3100
X847:
	.dbline 4824
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4826
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4827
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
L3095:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r version_number 20 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE _MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE fV
; version_number -> R20
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
;           OID2 -> R12
;           OID1 -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 4833
;  }
; /******************************************************************************
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};*/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_615_715_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 4834
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4835
;  char version_number = 2;
	.dbline 4836
;  char *p = "Dolby AC-3";
	ldi R24,<L3096
	ldi R25,>L3096
	movw R10,R24
	.dbline 4838
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4840
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4841
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 4842
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R12
	.dbline 4843
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L3112
L3111:
	.dbline 4845
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 4846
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
	.dbline 4847
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4848
; 	   }
L3112:
	.dbline 4845
	cp R22,R20
	cpc R23,R21
	brlt L3111
X848:
	.dbline 4849
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4851
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4852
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
L3107:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r version_number 20 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r OID2 12 c
	.dbsym r OID1 14 c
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
	.dbline 4861
;  }
; /******************************************************************************
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
; */
; #define P53_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_53(void)
; {
	.dbline 4862
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4863
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4864
;  char *p = "Dolby E";
	ldi R24,<L3119
	ldi R25,>L3119
	movw R10,R24
	.dbline 4866
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4868
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4869
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4870
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 4871
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4872
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4873
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4874
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4875
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4876
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4877
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3130
L3129:
	.dbline 4878
;  while (i < string_length){
	.dbline 4879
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
	.dbline 4880
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4881
; 	   }
L3130:
	.dbline 4878
	cp R22,R20
	cpc R23,R21
	brlt L3129
X849:
	.dbline 4882
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4883
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4884
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4885
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4887
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4888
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
L3118:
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
	.dbline 4897
; }
; /**************************************************************************
; // Product ID 
; const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P54_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_54(void)
; {
	.dbline 4898
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4899
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4900
;  char *p = "PGM 1";
	ldi R24,<L3142
	ldi R25,>L3142
	movw R10,R24
	.dbline 4902
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4904
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4905
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4906
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 4907
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4908
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4909
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4910
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4911
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4912
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4913
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3153
L3152:
	.dbline 4914
;  while (i < string_length){
	.dbline 4915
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
	.dbline 4916
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4917
; 	   }
L3153:
	.dbline 4914
	cp R22,R20
	cpc R23,R21
	brlt L3152
X850:
	.dbline 4918
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4919
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4920
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4921
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4923
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4924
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
L3141:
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
	.dbline 4933
; }
; /******************************************************************************
; // Product ID 
; const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P55_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_55(void)
; {
	.dbline 4934
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4935
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4936
;  char *p = "PGM 2";
	ldi R24,<L3165
	ldi R25,>L3165
	movw R10,R24
	.dbline 4938
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4940
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4941
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4942
;  *(Current_Message + 2) = 0x05;
	sts _Current_Message+2,R24
	.dbline 4943
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4944
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4945
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4946
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4947
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4948
;  *(Current_Message + 9) = WIDGET_PAGE_TAB;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 4949
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3176
L3175:
	.dbline 4950
;  while (i < string_length){
	.dbline 4951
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
	.dbline 4952
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4953
; 	   }
L3176:
	.dbline 4950
	cp R22,R20
	cpc R23,R21
	brlt L3175
X851:
	.dbline 4954
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4955
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4956
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4957
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4959
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4960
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
L3164:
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
	.dbline 4969
; }
; /*****************************************************************************
; // Product ID 
; const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; */
; #define P56_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_56(void)
; {
	.dbline 4970
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 4971
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 4972
;  char *p = "Dolby E";
	ldi R24,<L3119
	ldi R25,>L3119
	movw R10,R24
	.dbline 4974
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 4976
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 4977
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 4978
;  *(Current_Message + 2) = 0x06;
	ldi R24,6
	sts _Current_Message+2,R24
	.dbline 4979
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 4980
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 4981
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 4982
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 4983
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 4984
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 4985
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3198
L3197:
	.dbline 4986
;  while (i < string_length){
	.dbline 4987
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
	.dbline 4988
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 4989
; 	   }
L3198:
	.dbline 4986
	cp R22,R20
	cpc R23,R21
	brlt L3197
X852:
	.dbline 4990
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 4991
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4992
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 4993
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 4995
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 4996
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
L3187:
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
	.dbline 5005
; }
; /******************************************************************************
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; */
; #define P57_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_57(void)
; {
	.dbline 5006
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 5007
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 5008
;  char *p = "Dolby E";
	ldi R24,<L3119
	ldi R25,>L3119
	movw R10,R24
	.dbline 5010
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 5012
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5013
;  *(Current_Message + 1) = 0x05;
	ldi R24,5
	sts _Current_Message+1,R24
	.dbline 5014
;  *(Current_Message + 2) = 0x07;
	ldi R24,7
	sts _Current_Message+2,R24
	.dbline 5015
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 5016
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 5017
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 5018
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5019
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5020
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 5021
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L3220
L3219:
	.dbline 5022
;  while (i < string_length){
	.dbline 5023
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
	.dbline 5024
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 5025
; 	   }
L3220:
	.dbline 5022
	cp R22,R20
	cpc R23,R21
	brlt L3219
X853:
	.dbline 5026
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5027
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5028
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5029
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 5031
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5032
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
L3209:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_HEADER _MESSAGE_CREATOR_PARAMETER_HEADER fV
;          value -> y+18
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+34
;           OID2 -> y+48
;           OID1 -> y+46
	.even
_MESSAGE_CREATOR_PARAMETER_HEADER::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,36
	.dbline -1
	.dbline 5037
; }
; /*********************************************************************************/
; #define P61_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_HEADER(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5039
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	.dbline 5039
	clr R10
	clr R11
	.dbline 5039
	clr R20
	clr R21
	.dbline 5040
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5041
;  char *p = " ";
	ldi R24,<L3232
	ldi R25,>L3232
	movw R12,R24
	.dbline 5047
;  
;  int string_length_entries;
;  int value[P61_ENTRIES];
;  char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5049
;  
;  p_entries[0] = "PGM 1";
	ldi R24,<L3142
	ldi R25,>L3142
	std y+3,R25
	std y+2,R24
	.dbline 5050
;  p_entries[1] = "PGM 2";
	ldi R24,<L3165
	ldi R25,>L3165
	std y+5,R25
	std y+4,R24
	.dbline 5051
;  p_entries[2] = "PGM 3";
	ldi R24,<L3235
	ldi R25,>L3235
	std y+7,R25
	std y+6,R24
	.dbline 5052
;  p_entries[3] = "PGM 4";
	ldi R24,<L3237
	ldi R25,>L3237
	std y+9,R25
	std y+8,R24
	.dbline 5053
;  p_entries[4] = "PGM 5";
	ldi R24,<L3239
	ldi R25,>L3239
	std y+11,R25
	std y+10,R24
	.dbline 5054
;  p_entries[5] = "PGM 6";
	ldi R24,<L3241
	ldi R25,>L3241
	std y+13,R25
	std y+12,R24
	.dbline 5055
;  p_entries[6] = "PGM 7";
	ldi R24,<L3243
	ldi R25,>L3243
	std y+15,R25
	std y+14,R24
	.dbline 5056
;  p_entries[7] = "PGM 8";
	ldi R24,<L3245
	ldi R25,>L3245
	std y+17,R25
	std y+16,R24
	.dbline 5058
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5059
;  *(Current_Message + 1) = OID1;
	ldd R0,y+46
	sts _Current_Message+1,R0
	.dbline 5060
;  *(Current_Message + 2) = OID2;
	ldd R0,y+48
	sts _Current_Message+2,R0
	.dbline 5061
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5062
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5063
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5064
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 5065
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5066
;  *(Current_Message + 9) = WIDGET_ARRAY_HEADER_HORIZONTAL;
	sts _Current_Message+9,R24
	.dbline 5067
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5068
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3256
L3255:
	.dbline 5069
;  while (i < string_length_parameter){
	.dbline 5070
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
	.dbline 5071
; 	   i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 5072
; 	   }
L3256:
	.dbline 5069
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R22
	cpc R1,R23
	brlt L3255
X854:
	.dbline 5073
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5074
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5075
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5076
;  *(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 5077
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5078
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5079
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3267
L3266:
	.dbline 5080
;  while (j < P61_ENTRIES){
	.dbline 5081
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
	.dbline 5082
;  	  WDR();
	wdr
	.dbline 5083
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
	.dbline 5084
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
	.dbline 5085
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
	.dbline 5086
;  	  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L3270
L3269:
	.dbline 5087
; 	  while (i < string_length_entries){
	.dbline 5088
;  	   		WDR();
	wdr
	.dbline 5089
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
	.dbline 5090
; 	   		i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 5091
; 	   		}
L3270:
	.dbline 5087
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R14
	cpc R1,R15
	brlt L3269
X855:
	.dbline 5092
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
	.dbline 5093
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5094
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5095
;  	  }
L3267:
	.dbline 5080
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X857
	xjmp L3266
X857:
X856:
	.dbline 5097
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5098
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5100
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5101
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
L3231:
	.dbline 0 ; func end
	adiw R28,36
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l value 18 A[16:8]I
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l p_entries 2 A[16:8]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 34 I
	.dbsym l OID2 48 c
	.dbsym l OID1 46 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE _MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5105
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_HEADER_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5107
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5107
	clr R20
	clr R21
	.dbline 5107
	.dbline 5108
;  char version_number = 2;
	.dbline 5109
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5113
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5115
;  
;  value[0] = 0;
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5116
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	.dbline 5117
;  value[2] = 2;
	ldi R24,2
	std y+7,R25
	std y+6,R24
	.dbline 5118
;  value[3] = 3;
	ldi R24,3
	std y+9,R25
	std y+8,R24
	.dbline 5119
;  value[4] = 4;
	ldi R24,4
	std y+11,R25
	std y+10,R24
	.dbline 5120
;  value[5] = 5;
	ldi R24,5
	std y+13,R25
	std y+12,R24
	.dbline 5121
;  value[6] = 6;
	ldi R24,6
	std y+15,R25
	std y+14,R24
	.dbline 5122
;  value[7] = 7;
	ldi R24,7
	std y+17,R25
	std y+16,R24
	.dbline 5124
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 5125
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5126
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5127
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5128
;  offset = 3;
	ldi R24,3
	movw R10,R24
	.dbline 5129
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5130
;  i = 0;
	clr R12
	clr R13
	xjmp L3291
L3290:
	.dbline 5131
;  while (j < P61_ENTRIES){
	.dbline 5133
;  	  
; 	  WDR();
	wdr
	.dbline 5134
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
	.dbline 5135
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
	.dbline 5136
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5137
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5138
; 	  }
L3291:
	.dbline 5131
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X859
	xjmp L3290
X859:
X858:
	.dbline 5140
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5141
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
L3278:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_ACMOD _MESSAGE_CREATOR_PARAMETER_ACMOD fV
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
_MESSAGE_CREATOR_PARAMETER_ACMOD::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 5146
; }
; /**************************************************************************************************/
; #define P62_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_ACMOD(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5148
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 5148
	clr R10
	clr R11
	.dbline 5148
	clr R20
	clr R21
	.dbline 5149
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5150
;  char *p = "ac3_acmod";
	ldi R24,<L3295
	ldi R25,>L3295
	movw R12,R24
	.dbline 5155
;  
;  char *p_entries[P62_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5157
;  
;  p_entries[0] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+3,R25
	std y+2,R24
	.dbline 5158
;  p_entries[1] = "1/0";
	ldi R24,<L3297
	ldi R25,>L3297
	std y+5,R25
	std y+4,R24
	.dbline 5159
;  p_entries[2] = "2/0";
	ldi R24,<L3299
	ldi R25,>L3299
	std y+7,R25
	std y+6,R24
	.dbline 5160
;  p_entries[3] = "3/0";
	ldi R24,<L3301
	ldi R25,>L3301
	std y+9,R25
	std y+8,R24
	.dbline 5161
;  p_entries[4] = "2/1";
	ldi R24,<L3303
	ldi R25,>L3303
	std y+11,R25
	std y+10,R24
	.dbline 5162
;  p_entries[5] = "3/1";
	ldi R24,<L3305
	ldi R25,>L3305
	std y+13,R25
	std y+12,R24
	.dbline 5163
;  p_entries[6] = "2/2";
	ldi R24,<L3307
	ldi R25,>L3307
	std y+15,R25
	std y+14,R24
	.dbline 5164
;  p_entries[7] = "3/2";
	ldi R24,<L3309
	ldi R25,>L3309
	std y+17,R25
	std y+16,R24
	.dbline 5166
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5167
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 5168
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 5169
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5170
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5171
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5172
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5173
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5174
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5175
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5176
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L3320
L3319:
	.dbline 5177
;  while (i < string_length_parameter){
	.dbline 5178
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
	.dbline 5179
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 5180
; 	   }
L3320:
	.dbline 5177
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L3319
X860:
	.dbline 5181
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5182
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5183
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5184
;  *(Current_Message + 11 + string_length_parameter + 3) = P62_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 5185
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5186
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5187
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L3331
L3330:
	.dbline 5188
;  while (j < P62_ENTRIES){
	.dbline 5189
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
	.dbline 5190
;    	  WDR();
	wdr
	.dbline 5191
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
	.dbline 5192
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
	.dbline 5193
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
	.dbline 5194
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L3334
L3333:
	.dbline 5195
; 	  while (i < string_length_entries){
	.dbline 5196
;  	   		WDR();
	wdr
	.dbline 5197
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
	.dbline 5198
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 5199
; 	   		}
L3334:
	.dbline 5195
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L3333
X861:
	.dbline 5200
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
	.dbline 5201
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5202
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5203
;  	  }
L3331:
	.dbline 5188
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X863
	xjmp L3330
X863:
X862:
	.dbline 5205
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5206
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5208
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5209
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
L3294:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE _MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5213
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_ACMOD_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5215
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5215
	clr R20
	clr R21
	.dbline 5215
	.dbline 5216
;  char version_number = 2;
	.dbline 5217
;  char *p = "PGM 1";
	ldi R24,<L3142
	ldi R25,>L3142
	.dbline 5221
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5223
;  
;  value[0] = AC3_Program[0].acmod;
	lds R2,_AC3_Program+2
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5224
;  value[1] = AC3_Program[1].acmod;
	lds R2,_AC3_Program+18+2
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5225
;  value[2] = AC3_Program[2].acmod;
	lds R2,_AC3_Program+36+2
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5226
;  value[3] = AC3_Program[3].acmod;
	lds R2,_AC3_Program+54+2
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5227
;  value[4] = AC3_Program[4].acmod;
	lds R2,_AC3_Program+72+2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5228
;  value[5] = AC3_Program[5].acmod;
	lds R2,_AC3_Program+90+2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5229
;  value[6] = AC3_Program[6].acmod;
	lds R2,_AC3_Program+108+2
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5230
;  value[7] = AC3_Program[7].acmod;
	lds R2,_AC3_Program+126+2
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5232
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5233
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5234
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5235
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5236
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5237
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5238
;  i = 0;
	clr R12
	clr R13
	xjmp L3369
L3368:
	.dbline 5239
;  while (j < P61_ENTRIES){
	.dbline 5241
;  	  
; 	  WDR();
	wdr
	.dbline 5242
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
	.dbline 5243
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
	.dbline 5244
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5245
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5246
; 	  }
L3369:
	.dbline 5239
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X865
	xjmp L3368
X865:
X864:
	.dbline 5248
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5249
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
L3342:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3LFEON _MESSAGE_CREATOR_PARAMETER_AC3LFEON fV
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
_MESSAGE_CREATOR_PARAMETER_AC3LFEON::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,8
	.dbline -1
	.dbline 5255
; }
; 
; /*******************************************************************************/
; #define P63_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_AC3LFEON(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5257
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 5257
	clr R10
	clr R11
	.dbline 5257
	clr R20
	clr R21
	.dbline 5258
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5259
;  char *p = "ac3_LFEon";
	ldi R24,<L3373
	ldi R25,>L3373
	movw R12,R24
	.dbline 5264
;  
;  int string_length_entries;
;  char *p_entries[P63_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5266
;  
;  p_entries[0] = "OFF";
	ldi R24,<L3374
	ldi R25,>L3374
	std y+3,R25
	std y+2,R24
	.dbline 5267
;  p_entries[1] = "ON";
	ldi R24,<L3376
	ldi R25,>L3376
	std y+5,R25
	std y+4,R24
	.dbline 5269
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5270
;  *(Current_Message + 1) = OID1;
	ldd R0,y+18
	sts _Current_Message+1,R0
	.dbline 5271
;  *(Current_Message + 2) = OID2;
	ldd R0,y+20
	sts _Current_Message+2,R0
	.dbline 5272
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5273
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5274
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5275
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5276
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5277
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5278
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5279
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3387
L3386:
	.dbline 5280
;  while (i < string_length_parameter){
	.dbline 5281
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
	.dbline 5282
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 5283
; 	   }
L3387:
	.dbline 5280
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R22
	cpc R1,R23
	brlt L3386
X866:
	.dbline 5284
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5285
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5286
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5287
;  *(Current_Message + 11 + string_length_parameter + 3) = P63_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5288
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5289
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5290
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3398
L3397:
	.dbline 5291
;  while (j < P63_ENTRIES){
	.dbline 5292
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
	.dbline 5293
;    	  WDR();
	wdr
	.dbline 5294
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
	.dbline 5295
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
	.dbline 5296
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
	.dbline 5297
;  	  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3401
L3400:
	.dbline 5298
; 	  while (i < string_length_entries){
	.dbline 5299
;  	   		WDR();
	wdr
	.dbline 5300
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
	.dbline 5301
; 	   		i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 5302
; 	   		}
L3401:
	.dbline 5298
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R14
	cpc R1,R15
	brlt L3400
X867:
	.dbline 5303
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
	.dbline 5304
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5305
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5306
;  	  }
L3398:
	.dbline 5291
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X869
	xjmp L3397
X869:
X868:
	.dbline 5308
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5309
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5311
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5312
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
L3372:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE _MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5316
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_AC3LFEON_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5318
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5318
	clr R20
	clr R21
	.dbline 5318
	.dbline 5319
;  char version_number = 2;
	.dbline 5320
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5324
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5326
;  
;  value[0] = AC3_Program[0].lfeon;
	lds R2,_AC3_Program+7
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5327
;  value[1] = AC3_Program[1].lfeon;
	lds R2,_AC3_Program+18+7
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5328
;  value[2] = AC3_Program[2].lfeon;
	lds R2,_AC3_Program+36+7
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5329
;  value[3] = AC3_Program[3].lfeon;
	lds R2,_AC3_Program+54+7
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5330
;  value[4] = AC3_Program[4].lfeon;
	lds R2,_AC3_Program+72+7
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5331
;  value[5] = AC3_Program[5].lfeon;
	lds R2,_AC3_Program+90+7
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5332
;  value[6] = AC3_Program[6].lfeon;
	lds R2,_AC3_Program+108+7
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5333
;  value[7] = AC3_Program[7].lfeon;
	lds R2,_AC3_Program+126+7
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5335
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5336
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5337
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5338
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5339
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5340
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5341
;  i = 0;
	clr R12
	clr R13
	xjmp L3436
L3435:
	.dbline 5342
;  while (j < P61_ENTRIES){
	.dbline 5344
;  	  
; 	  WDR();
	wdr
	.dbline 5345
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
	.dbline 5346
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
	.dbline 5347
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5348
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5349
; 	  }
L3436:
	.dbline 5342
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X871
	xjmp L3435
X871:
X870:
	.dbline 5351
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5352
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
L3409:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_DATARATE _MESSAGE_CREATOR_PARAMETER_DATARATE fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+44
;           OID2 -> y+58
;           OID1 -> y+56
	.even
_MESSAGE_CREATOR_PARAMETER_DATARATE::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,46
	.dbline -1
	.dbline 5357
; }
; /*******************************************************************************/
; #define P64_ENTRIES 21
; void MESSAGE_CREATOR_PARAMETER_DATARATE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5359
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	.dbline 5359
	clr R10
	clr R11
	.dbline 5359
	clr R20
	clr R21
	.dbline 5360
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5361
;  char *p = "ac3_datarate (kbps)";
	ldi R24,<L3440
	ldi R25,>L3440
	movw R12,R24
	.dbline 5366
;  
;  int string_length_entries;
;  char *p_entries[P64_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5368
;  
;  p_entries[0] = "32";
	ldi R24,<L3441
	ldi R25,>L3441
	std y+3,R25
	std y+2,R24
	.dbline 5369
;  p_entries[1] = "40";
	ldi R24,<L3443
	ldi R25,>L3443
	std y+5,R25
	std y+4,R24
	.dbline 5370
;  p_entries[2] = "48";
	ldi R24,<L3445
	ldi R25,>L3445
	std y+7,R25
	std y+6,R24
	.dbline 5371
;  p_entries[3] = "56";
	ldi R24,<L3447
	ldi R25,>L3447
	std y+9,R25
	std y+8,R24
	.dbline 5372
;  p_entries[4] = "64";
	ldi R24,<L3449
	ldi R25,>L3449
	std y+11,R25
	std y+10,R24
	.dbline 5373
;  p_entries[5] = "80";
	ldi R24,<L3451
	ldi R25,>L3451
	std y+13,R25
	std y+12,R24
	.dbline 5374
;  p_entries[6] = "96";
	ldi R24,<L3453
	ldi R25,>L3453
	std y+15,R25
	std y+14,R24
	.dbline 5375
;  p_entries[7] = "112";
	ldi R24,<L3455
	ldi R25,>L3455
	std y+17,R25
	std y+16,R24
	.dbline 5376
;  p_entries[8] = "128";
	ldi R24,<L3457
	ldi R25,>L3457
	std y+19,R25
	std y+18,R24
	.dbline 5377
;  p_entries[9] = "160";
	ldi R24,<L3459
	ldi R25,>L3459
	std y+21,R25
	std y+20,R24
	.dbline 5378
;  p_entries[10] = "192";
	ldi R24,<L3461
	ldi R25,>L3461
	std y+23,R25
	std y+22,R24
	.dbline 5379
;  p_entries[11] = "224";
	ldi R24,<L3463
	ldi R25,>L3463
	std y+25,R25
	std y+24,R24
	.dbline 5380
;  p_entries[12] = "256";
	ldi R24,<L3465
	ldi R25,>L3465
	std y+27,R25
	std y+26,R24
	.dbline 5381
;  p_entries[13] = "320";
	ldi R24,<L3467
	ldi R25,>L3467
	std y+29,R25
	std y+28,R24
	.dbline 5382
;  p_entries[14] = "384";
	ldi R24,<L3469
	ldi R25,>L3469
	std y+31,R25
	std y+30,R24
	.dbline 5383
;  p_entries[15] = "448";
	ldi R24,<L3471
	ldi R25,>L3471
	std y+33,R25
	std y+32,R24
	.dbline 5384
;  p_entries[16] = "512";
	ldi R24,<L3473
	ldi R25,>L3473
	std y+35,R25
	std y+34,R24
	.dbline 5385
;  p_entries[17] = "576";
	ldi R24,<L3475
	ldi R25,>L3475
	std y+37,R25
	std y+36,R24
	.dbline 5386
;  p_entries[18] = "640";
	ldi R24,<L3477
	ldi R25,>L3477
	std y+39,R25
	std y+38,R24
	.dbline 5387
;  p_entries[19] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+41,R25
	std y+40,R24
	.dbline 5388
;  p_entries[20] = "Not Specified";
	ldi R24,<L3480
	ldi R25,>L3480
	std y+43,R25
	std y+42,R24
	.dbline 5390
; 
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5391
;  *(Current_Message + 1) = OID1;
	ldd R0,y+56
	sts _Current_Message+1,R0
	.dbline 5392
;  *(Current_Message + 2) = OID2;
	ldd R0,y+58
	sts _Current_Message+2,R0
	.dbline 5393
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5394
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5395
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5396
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5397
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5398
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5399
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5400
;  i = 0;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	xjmp L3491
L3490:
	.dbline 5401
;  while (i < string_length_parameter){
	.dbline 5402
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+44
	ldd R31,y+45
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+44
	ldd R31,y+45
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5403
; 	   i++;
	ldd R24,y+44
	ldd R25,y+45
	adiw R24,1
	std y+45,R25
	std y+44,R24
	.dbline 5404
; 	   }
L3491:
	.dbline 5401
	ldd R0,y+44
	ldd R1,y+45
	cp R0,R22
	cpc R1,R23
	brlt L3490
X872:
	.dbline 5405
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5406
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5407
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5408
;  *(Current_Message + 11 + string_length_parameter + 3) = P64_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,21
	std z+0,R24
	.dbline 5409
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5410
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5411
;  i = 0;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	xjmp L3502
L3501:
	.dbline 5412
;  while (j < P64_ENTRIES){
	.dbline 5413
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
	.dbline 5414
;    	  WDR();
	wdr
	.dbline 5415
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
	.dbline 5416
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
	.dbline 5417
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
	.dbline 5418
;  	  i = 0;
	clr R0
	clr R1
	std y+45,R1
	std y+44,R0
	xjmp L3505
L3504:
	.dbline 5419
; 	  while (i < string_length_entries){
	.dbline 5420
;  	   		WDR();
	wdr
	.dbline 5421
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
	ldd R30,y+44
	ldd R31,y+45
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
	ldd R26,y+44
	ldd R27,y+45
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5422
; 	   		i++;
	ldd R24,y+44
	ldd R25,y+45
	adiw R24,1
	std y+45,R25
	std y+44,R24
	.dbline 5423
; 	   		}
L3505:
	.dbline 5419
	ldd R0,y+44
	ldd R1,y+45
	cp R0,R14
	cpc R1,R15
	brlt L3504
X873:
	.dbline 5424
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
	.dbline 5425
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5426
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5427
;  	  }
L3502:
	.dbline 5412
	movw R24,R10
	cpi R24,21
	ldi R30,0
	cpc R25,R30
	brge X875
	xjmp L3501
X875:
X874:
	.dbline 5429
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5430
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5432
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5433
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
L3439:
	.dbline 0 ; func end
	adiw R28,46
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[42:21]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 44 I
	.dbsym l OID2 58 c
	.dbsym l OID1 56 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE _MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5437
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_DATARATE_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5439
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5439
	clr R20
	clr R21
	.dbline 5439
	.dbline 5440
;  char version_number = 2;
	.dbline 5441
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5445
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5447
;  
;  value[0] = AC3_Program[0].datarate;
	lds R2,_AC3_Program+1
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5448
;  value[1] = AC3_Program[1].datarate;
	lds R2,_AC3_Program+18+1
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5449
;  value[2] = AC3_Program[2].datarate;
	lds R2,_AC3_Program+36+1
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5450
;  value[3] = AC3_Program[3].datarate;
	lds R2,_AC3_Program+54+1
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5451
;  value[4] = AC3_Program[4].datarate;
	lds R2,_AC3_Program+72+1
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5452
;  value[5] = AC3_Program[5].datarate;
	lds R2,_AC3_Program+90+1
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5453
;  value[6] = AC3_Program[6].datarate;
	lds R2,_AC3_Program+108+1
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5454
;  value[7] = AC3_Program[7].datarate;
	lds R2,_AC3_Program+126+1
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5456
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5457
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5458
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5459
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5460
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5461
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5462
;  i = 0;
	clr R12
	clr R13
	xjmp L3540
L3539:
	.dbline 5463
;  while (j < P61_ENTRIES){
	.dbline 5465
;  	  
; 	  WDR();
	wdr
	.dbline 5466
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
	.dbline 5467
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
	.dbline 5468
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5469
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5470
; 	  }
L3540:
	.dbline 5463
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X877
	xjmp L3539
X877:
X876:
	.dbline 5472
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5473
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
L3513:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3CLEV _MESSAGE_CREATOR_PARAMETER_AC3CLEV fV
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
_MESSAGE_CREATOR_PARAMETER_AC3CLEV::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 5479
; }
; 
; /******************************************************************************/							
; #define P65_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_AC3CLEV(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5481
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 5481
	clr R10
	clr R11
	.dbline 5481
	clr R20
	clr R21
	.dbline 5482
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5483
;  char *p = "ac3_clev";
	ldi R24,<L3544
	ldi R25,>L3544
	movw R12,R24
	.dbline 5488
;  
;  int string_length_entries;
;  char *p_entries[P65_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5490
;  
;  p_entries[0] = "-3.0 dB";
	ldi R24,<L3545
	ldi R25,>L3545
	std y+3,R25
	std y+2,R24
	.dbline 5491
;  p_entries[1] = "-4.5 dB";
	ldi R24,<L3547
	ldi R25,>L3547
	std y+5,R25
	std y+4,R24
	.dbline 5492
;  p_entries[2] = "-6.0 dB";
	ldi R24,<L3549
	ldi R25,>L3549
	std y+7,R25
	std y+6,R24
	.dbline 5493
;  p_entries[3] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+9,R25
	std y+8,R24
	.dbline 5495
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5496
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 5497
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 5498
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5499
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5500
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5501
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5502
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5503
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5504
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5505
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3561
L3560:
	.dbline 5506
;  while (i < string_length_parameter){
	.dbline 5507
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
	.dbline 5508
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 5509
; 	   }
L3561:
	.dbline 5506
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L3560
X878:
	.dbline 5510
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5511
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5512
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5513
;  *(Current_Message + 11 + string_length_parameter + 3) = P65_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5514
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5515
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5516
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3572
L3571:
	.dbline 5517
;  while (j < P65_ENTRIES){
	.dbline 5518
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
	.dbline 5519
; 	  WDR();
	wdr
	.dbline 5520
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
	.dbline 5521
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
	.dbline 5522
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
	.dbline 5523
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3575
L3574:
	.dbline 5524
; 	  while (i < string_length_entries){
	.dbline 5525
;  	   		WDR();
	wdr
	.dbline 5526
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
	.dbline 5527
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 5528
; 	   		}
L3575:
	.dbline 5524
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L3574
X879:
	.dbline 5529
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
	.dbline 5530
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5531
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5532
;  	  }
L3572:
	.dbline 5517
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X881
	xjmp L3571
X881:
X880:
	.dbline 5534
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5535
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5537
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5538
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
L3543:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE _MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE fV
; string_length_entries -> <dead>
; version_number -> R10
; string_length_parameter -> R10,R11
;              p -> R10,R11
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> y+28
;           OID1 -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R14,R16
	sbiw R28,18
	.dbline -1
	.dbline 5542
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_AC3CLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5544
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5544
	clr R20
	clr R21
	.dbline 5544
	.dbline 5545
;  char version_number = 2;
	.dbline 5546
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5551
;  
;  int string_length_entries;
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	.dbline 5553
;  
;  value[0] = AC3_Program[0].clev;
	lds R2,_AC3_Program+4
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5554
;  value[1] = AC3_Program[1].clev;
	lds R2,_AC3_Program+18+4
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5555
;  value[2] = AC3_Program[2].clev;
	lds R2,_AC3_Program+36+4
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5556
;  value[3] = AC3_Program[3].clev;
	lds R2,_AC3_Program+54+4
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5557
;  value[4] = AC3_Program[4].clev;
	lds R2,_AC3_Program+72+4
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5558
;  value[5] = AC3_Program[5].clev;
	lds R2,_AC3_Program+90+4
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5559
;  value[6] = AC3_Program[6].clev;
	lds R2,_AC3_Program+108+4
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5560
;  value[7] = AC3_Program[7].clev;
	lds R2,_AC3_Program+126+4
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5562
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5563
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 5564
;  *(Current_Message + 2) = OID2;
	ldd R0,y+28
	sts _Current_Message+2,R0
	.dbline 5565
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5566
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5567
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5568
;  i = 0;
	clr R12
	clr R13
	xjmp L3610
L3609:
	.dbline 5569
;  while (j < P61_ENTRIES){
	.dbline 5571
;  	  
; 	  WDR();
	wdr
	.dbline 5572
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
	.dbline 5573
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
	.dbline 5574
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5575
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5576
; 	  }
L3610:
	.dbline 5569
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X883
	xjmp L3609
X883:
X882:
	.dbline 5578
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5579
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
L3583:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym l string_length_entries 3 I
	.dbsym r version_number 10 c
	.dbsym r string_length_parameter 10 I
	.dbsym r p 10 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym l OID2 28 c
	.dbsym r OID1 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3SLEV _MESSAGE_CREATOR_PARAMETER_AC3SLEV fV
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
_MESSAGE_CREATOR_PARAMETER_AC3SLEV::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 5584
; }
; /********************************************************************************/							
; #define P66_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_AC3SLEV(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5586
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 5586
	clr R10
	clr R11
	.dbline 5586
	clr R20
	clr R21
	.dbline 5587
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5588
;  char *p = "ac3_slev";
	ldi R24,<L3614
	ldi R25,>L3614
	movw R12,R24
	.dbline 5593
;  
;  int string_length_entries;
;  char *p_entries[P66_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5595
;  
;  p_entries[0] = "-3.0 dB";
	ldi R24,<L3545
	ldi R25,>L3545
	std y+3,R25
	std y+2,R24
	.dbline 5596
;  p_entries[1] = "-6.0 dB";
	ldi R24,<L3549
	ldi R25,>L3549
	std y+5,R25
	std y+4,R24
	.dbline 5597
;  p_entries[2] = "0 dB";
	ldi R24,<L3617
	ldi R25,>L3617
	std y+7,R25
	std y+6,R24
	.dbline 5598
;  p_entries[3] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+9,R25
	std y+8,R24
	.dbline 5600
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5601
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 5602
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 5603
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5604
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5605
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5606
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5607
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5608
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5609
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5610
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3629
L3628:
	.dbline 5611
;  while (i < string_length_parameter){
	.dbline 5612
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
	.dbline 5613
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 5614
; 	   }
L3629:
	.dbline 5611
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L3628
X884:
	.dbline 5615
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5616
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5617
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5618
;  *(Current_Message + 11 + string_length_parameter + 3) = P66_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5619
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5620
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5621
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3640
L3639:
	.dbline 5622
;  while (j < P66_ENTRIES){
	.dbline 5623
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
	.dbline 5624
; 	  WDR();
	wdr
	.dbline 5625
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
	.dbline 5626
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
	.dbline 5627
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
	.dbline 5628
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3643
L3642:
	.dbline 5629
; 	  while (i < string_length_entries){
	.dbline 5630
;  	   		WDR();
	wdr
	.dbline 5631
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
	.dbline 5632
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 5633
; 	   		}
L3643:
	.dbline 5629
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L3642
X885:
	.dbline 5634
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
	.dbline 5635
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5636
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5637
;  	  }
L3640:
	.dbline 5622
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X887
	xjmp L3639
X887:
X886:
	.dbline 5639
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5640
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5642
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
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
	movw R10,R16
	sts _Current_Message_Parameter+2+1,R11
	sts _Current_Message_Parameter+2,R10
	.dbline -2
L3613:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE _MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5647
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_AC3SLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5649
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5649
	clr R20
	clr R21
	.dbline 5649
	.dbline 5650
;  char version_number = 2;
	.dbline 5651
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5655
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5657
;  
;  value[0] = AC3_Program[0].slev;
	lds R2,_AC3_Program+5
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5658
;  value[1] = AC3_Program[1].slev;
	lds R2,_AC3_Program+18+5
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5659
;  value[2] = AC3_Program[2].slev;
	lds R2,_AC3_Program+36+5
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5660
;  value[3] = AC3_Program[3].slev;
	lds R2,_AC3_Program+54+5
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5661
;  value[4] = AC3_Program[4].slev;
	lds R2,_AC3_Program+72+5
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5662
;  value[5] = AC3_Program[5].slev;
	lds R2,_AC3_Program+90+5
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5663
;  value[6] = AC3_Program[6].slev;
	lds R2,_AC3_Program+108+5
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5664
;  value[7] = AC3_Program[7].slev;
	lds R2,_AC3_Program+126+5
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5666
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5667
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5668
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5669
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5670
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5671
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5672
;  i = 0;
	clr R12
	clr R13
	xjmp L3678
L3677:
	.dbline 5673
;  while (j < P61_ENTRIES){
	.dbline 5675
;  	  
; 	  WDR();
	wdr
	.dbline 5676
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
	.dbline 5677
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
	.dbline 5678
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5679
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5680
; 	  }
L3678:
	.dbline 5673
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X889
	xjmp L3677
X889:
X888:
	.dbline 5682
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5683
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
L3651:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3DIALNORM _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM fV
;           step -> <dead>
;          upper -> <dead>
;          lower -> <dead>
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
; string_length_entries -> R14,R15
;      p_entries -> y+2
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+64
;           OID2 -> y+78
;           OID1 -> y+76
	.even
_MESSAGE_CREATOR_PARAMETER_AC3DIALNORM::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,63
	sbiw R28,3  ; offset = 66
	.dbline -1
	.dbline 5689
; }
; 
; /*******************************************************************************/						
; #define P67_ENTRIES 31
; void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5691
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R1
	std z+0,R0
	.dbline 5691
	clr R10
	clr R11
	.dbline 5691
	clr R20
	clr R21
	.dbline 5692
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5693
;  char *p = "ac3_dialnorm (dB)";
	ldi R24,<L3682
	ldi R25,>L3682
	movw R12,R24
	.dbline 5699
;  
;  int string_length_entries;
;  char *p_entries[P67_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5701
;  
;  p_entries[0] = "-1";
	ldi R24,<L3683
	ldi R25,>L3683
	std y+3,R25
	std y+2,R24
	.dbline 5702
;  p_entries[1] = "-2";
	ldi R24,<L3685
	ldi R25,>L3685
	std y+5,R25
	std y+4,R24
	.dbline 5703
;  p_entries[2] = "-3";
	ldi R24,<L3687
	ldi R25,>L3687
	std y+7,R25
	std y+6,R24
	.dbline 5704
;  p_entries[3] = "-4";
	ldi R24,<L3689
	ldi R25,>L3689
	std y+9,R25
	std y+8,R24
	.dbline 5705
;  p_entries[4] = "-5";
	ldi R24,<L3691
	ldi R25,>L3691
	std y+11,R25
	std y+10,R24
	.dbline 5706
;  p_entries[5] = "-6";
	ldi R24,<L3693
	ldi R25,>L3693
	std y+13,R25
	std y+12,R24
	.dbline 5707
;  p_entries[6] = "-7";
	ldi R24,<L3695
	ldi R25,>L3695
	std y+15,R25
	std y+14,R24
	.dbline 5708
;  p_entries[7] = "-8";
	ldi R24,<L3697
	ldi R25,>L3697
	std y+17,R25
	std y+16,R24
	.dbline 5709
;  p_entries[8] = "-9";
	ldi R24,<L3699
	ldi R25,>L3699
	std y+19,R25
	std y+18,R24
	.dbline 5710
;  p_entries[9] = "-10";
	ldi R24,<L3701
	ldi R25,>L3701
	std y+21,R25
	std y+20,R24
	.dbline 5711
;  p_entries[10] = "-11";
	ldi R24,<L3703
	ldi R25,>L3703
	std y+23,R25
	std y+22,R24
	.dbline 5712
;  p_entries[11] = "-12";
	ldi R24,<L3705
	ldi R25,>L3705
	std y+25,R25
	std y+24,R24
	.dbline 5713
;  p_entries[12] = "-13";
	ldi R24,<L3707
	ldi R25,>L3707
	std y+27,R25
	std y+26,R24
	.dbline 5714
;  p_entries[13] = "-14";
	ldi R24,<L3709
	ldi R25,>L3709
	std y+29,R25
	std y+28,R24
	.dbline 5715
;  p_entries[14] = "-15";
	ldi R24,<L3711
	ldi R25,>L3711
	std y+31,R25
	std y+30,R24
	.dbline 5716
;  p_entries[15] = "-16";
	ldi R24,<L3713
	ldi R25,>L3713
	std y+33,R25
	std y+32,R24
	.dbline 5717
;  p_entries[16] = "-17";
	ldi R24,<L3715
	ldi R25,>L3715
	std y+35,R25
	std y+34,R24
	.dbline 5718
;  p_entries[17] = "-18";
	ldi R24,<L3717
	ldi R25,>L3717
	std y+37,R25
	std y+36,R24
	.dbline 5719
;  p_entries[18] = "-19";
	ldi R24,<L3719
	ldi R25,>L3719
	std y+39,R25
	std y+38,R24
	.dbline 5720
;  p_entries[19] = "-20";
	ldi R24,<L3721
	ldi R25,>L3721
	std y+41,R25
	std y+40,R24
	.dbline 5721
;  p_entries[20] = "-21";
	ldi R24,<L3723
	ldi R25,>L3723
	std y+43,R25
	std y+42,R24
	.dbline 5722
;  p_entries[21] = "-22";
	ldi R24,<L3725
	ldi R25,>L3725
	std y+45,R25
	std y+44,R24
	.dbline 5723
;  p_entries[22] = "-23";
	ldi R24,<L3727
	ldi R25,>L3727
	std y+47,R25
	std y+46,R24
	.dbline 5724
;  p_entries[23] = "-24";
	ldi R24,<L3729
	ldi R25,>L3729
	std y+49,R25
	std y+48,R24
	.dbline 5725
;  p_entries[24] = "-25";
	ldi R24,<L3731
	ldi R25,>L3731
	std y+51,R25
	std y+50,R24
	.dbline 5726
;  p_entries[25] = "-26";
	ldi R24,<L3733
	ldi R25,>L3733
	std y+53,R25
	std y+52,R24
	.dbline 5727
;  p_entries[26] = "-27";
	ldi R24,<L3735
	ldi R25,>L3735
	std y+55,R25
	std y+54,R24
	.dbline 5728
;  p_entries[27] = "-28";
	ldi R24,<L3737
	ldi R25,>L3737
	std y+57,R25
	std y+56,R24
	.dbline 5729
;  p_entries[28] = "-29";
	ldi R24,<L3739
	ldi R25,>L3739
	std y+59,R25
	std y+58,R24
	.dbline 5730
;  p_entries[29] = "-30";
	ldi R24,<L3741
	ldi R25,>L3741
	std y+61,R25
	std y+60,R24
	.dbline 5731
;  p_entries[30] = "-31";
	ldi R24,<L3743
	ldi R25,>L3743
	std y+63,R25
	std y+62,R24
	.dbline 5733
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5734
;  *(Current_Message + 1) = OID1;
	movw R30,R28
	subi R30,180  ; addi 76
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+1,R0
	.dbline 5735
;  *(Current_Message + 2) = OID2;
	movw R30,R28
	subi R30,178  ; addi 78
	sbci R31,255
	ldd R0,z+0
	sts _Current_Message+2,R0
	.dbline 5736
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5737
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5738
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5739
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5740
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5741
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5742
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5743
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L3754
L3753:
	.dbline 5744
;  while (i < string_length_parameter){
	.dbline 5745
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R26,R28
	subi R26,192  ; addi 64
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R26,R28
	subi R26,192  ; addi 64
	sbci R27,255
	ld R30,x+
	ld R31,x
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5746
; 	   i++;
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5747
; 	   }
L3754:
	.dbline 5744
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	cp R0,R22
	cpc R1,R23
	brlt L3753
X890:
	.dbline 5748
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5749
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5750
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5751
;  *(Current_Message + 11 + string_length_parameter + 3) = P67_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,31
	std z+0,R24
	.dbline 5752
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5753
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5754
;  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L3765
L3764:
	.dbline 5755
;  while (j < P67_ENTRIES){
	.dbline 5756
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
	.dbline 5757
;    	  WDR();
	wdr
	.dbline 5758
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
	.dbline 5759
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
	.dbline 5760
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
	.dbline 5761
;  	  i = 0;
	clr R0
	clr R1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R1
	std z+0,R0
	xjmp L3768
L3767:
	.dbline 5762
; 	  while (i < string_length_entries){
	.dbline 5763
;  	   		WDR();
	wdr
	.dbline 5764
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
	subi R26,192  ; addi 64
	sbci R27,255
	ld R30,x+
	ld R31,x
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
	push R30
	push R31
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	ldd R26,z+0
	ldd R27,z+1
	pop R31
	pop R30
	add R26,R2
	adc R27,R3
	ld R2,x
	std z+0,R2
	.dbline 5765
; 	   		i++;
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	ldd R24,z+0
	ldd R25,z+1
	adiw R24,1
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	std z+1,R25
	std z+0,R24
	.dbline 5766
; 	   		}
L3768:
	.dbline 5762
	movw R30,R28
	subi R30,192  ; addi 64
	sbci R31,255
	ldd R0,z+0
	ldd R1,z+1
	cp R0,R14
	cpc R1,R15
	brge X893
	xjmp L3767
X893:
X891:
	.dbline 5767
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
	.dbline 5768
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5769
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5770
;  	  }
L3765:
	.dbline 5755
	movw R24,R10
	cpi R24,31
	ldi R30,0
	cpc R25,R30
	brge X894
	xjmp L3764
X894:
X892:
	.dbline 5772
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5773
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5775
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5776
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
L3681:
	.dbline 0 ; func end
	adiw R28,63
	adiw R28,3  ; offset = 66
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l step 3 I
	.dbsym l upper 3 I
	.dbsym l lower 3 I
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym r string_length_entries 14 I
	.dbsym l p_entries 2 A[62:31]pc
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 64 I
	.dbsym l OID2 78 c
	.dbsym l OID1 76 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE _MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5780
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_AC3DIALNORM_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5782
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5782
	clr R20
	clr R21
	.dbline 5782
	.dbline 5783
;  char version_number = 2;
	.dbline 5784
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5788
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5790
;  
;  value[0] = AC3_Program[0].dialnorm;
	lds R2,_AC3_Program+8
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5791
;  value[1] = AC3_Program[1].dialnorm;
	lds R2,_AC3_Program+18+8
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5792
;  value[2] = AC3_Program[2].dialnorm;
	lds R2,_AC3_Program+36+8
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5793
;  value[3] = AC3_Program[3].dialnorm;
	lds R2,_AC3_Program+54+8
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5794
;  value[4] = AC3_Program[4].dialnorm;
	lds R2,_AC3_Program+72+8
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5795
;  value[5] = AC3_Program[5].dialnorm;
	lds R2,_AC3_Program+90+8
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5796
;  value[6] = AC3_Program[6].dialnorm;
	lds R2,_AC3_Program+108+8
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5797
;  value[7] = AC3_Program[7].dialnorm;
	lds R2,_AC3_Program+126+8
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5799
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5800
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5801
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5802
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5803
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5804
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5805
;  i = 0;
	clr R12
	clr R13
	xjmp L3803
L3802:
	.dbline 5806
;  while (j < P61_ENTRIES){
	.dbline 5808
;  	  
; 	  WDR();
	wdr
	.dbline 5809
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
	.dbline 5810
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
	.dbline 5811
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5812
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5813
; 	  }
L3803:
	.dbline 5806
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X896
	xjmp L3802
X896:
X895:
	.dbline 5815
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5816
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
L3776:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM fV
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
_MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,8
	.dbline -1
	.dbline 5821
; }
; /**********************************************************************************/
; #define P611_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5823
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	.dbline 5823
	clr R10
	clr R11
	.dbline 5823
	clr R20
	clr R21
	.dbline 5824
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5825
;  char *p = "Extended Bitstream";
	ldi R24,<L3807
	ldi R25,>L3807
	movw R12,R24
	.dbline 5830
;  
;  int string_length_entries;
;  char *p_entries[P611_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5832
;  
;  p_entries[0] = "OFF";
	ldi R24,<L3374
	ldi R25,>L3374
	std y+3,R25
	std y+2,R24
	.dbline 5833
;  p_entries[1] = "ON";
	ldi R24,<L3376
	ldi R25,>L3376
	std y+5,R25
	std y+4,R24
	.dbline 5835
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5836
;  *(Current_Message + 1) = OID1;
	ldd R0,y+18
	sts _Current_Message+1,R0
	.dbline 5837
;  *(Current_Message + 2) = OID2;
	ldd R0,y+20
	sts _Current_Message+2,R0
	.dbline 5838
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5839
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5840
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5841
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5842
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5843
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5844
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5845
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3819
L3818:
	.dbline 5846
;  while (i < string_length_parameter){
	.dbline 5847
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
	.dbline 5848
; 	   i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 5849
; 	   }
L3819:
	.dbline 5846
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R22
	cpc R1,R23
	brlt L3818
X897:
	.dbline 5850
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5851
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5852
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5853
;  *(Current_Message + 11 + string_length_parameter + 3) = P611_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5854
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5855
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5856
;  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3830
L3829:
	.dbline 5857
;  while (j < P611_ENTRIES){
	.dbline 5858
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
	.dbline 5859
;    	  WDR();
	wdr
	.dbline 5860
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
	.dbline 5861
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
	.dbline 5862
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
	.dbline 5863
;  	  i = 0;
	clr R0
	clr R1
	std y+7,R1
	std y+6,R0
	xjmp L3833
L3832:
	.dbline 5864
; 	  while (i < string_length_entries){
	.dbline 5865
;  	   		WDR();
	wdr
	.dbline 5866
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
	.dbline 5867
; 	   		i++;
	ldd R24,y+6
	ldd R25,y+7
	adiw R24,1
	std y+7,R25
	std y+6,R24
	.dbline 5868
; 	   		}
L3833:
	.dbline 5864
	ldd R0,y+6
	ldd R1,y+7
	cp R0,R14
	cpc R1,R15
	brlt L3832
X898:
	.dbline 5869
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
	.dbline 5870
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5871
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5872
;  	  }
L3830:
	.dbline 5857
	movw R24,R10
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X900
	xjmp L3829
X900:
X899:
	.dbline 5874
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5875
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5877
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5878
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
L3806:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE _MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5882
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_EXTENDED_BITSTREAM_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5884
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5884
	clr R20
	clr R21
	.dbline 5884
	.dbline 5885
;  char version_number = 2;
	.dbline 5886
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5890
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5892
;  
;  value[0] = AC3_Program[0].xbsi1e;
	lds R2,_AC3_Program+12
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5893
;  value[1] = AC3_Program[1].xbsi1e;
	lds R2,_AC3_Program+18+12
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 5894
;  value[2] = AC3_Program[2].xbsi1e;
	lds R2,_AC3_Program+36+12
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 5895
;  value[3] = AC3_Program[3].xbsi1e;
	lds R2,_AC3_Program+54+12
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 5896
;  value[4] = AC3_Program[4].xbsi1e;
	lds R2,_AC3_Program+72+12
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 5897
;  value[5] = AC3_Program[5].xbsi1e;
	lds R2,_AC3_Program+90+12
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 5898
;  value[6] = AC3_Program[6].xbsi1e;
	lds R2,_AC3_Program+108+12
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 5899
;  value[7] = AC3_Program[7].xbsi1e;
	lds R2,_AC3_Program+126+12
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 5901
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5902
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 5903
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 5904
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 5905
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 5906
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 5907
;  i = 0;
	clr R12
	clr R13
	xjmp L3868
L3867:
	.dbline 5908
;  while (j < P61_ENTRIES){
	.dbline 5910
;  	  
; 	  WDR();
	wdr
	.dbline 5911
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
	.dbline 5912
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
	.dbline 5913
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 5914
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 5915
; 	  }
L3868:
	.dbline 5908
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X902
	xjmp L3867
X902:
X901:
	.dbline 5917
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5918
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
L3841:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX fV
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
_MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,12
	.dbline -1
	.dbline 5924
; }
; 							
; /******************************************************************************/
; #define P612_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5926
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	.dbline 5926
	clr R10
	clr R11
	.dbline 5926
	clr R20
	clr R21
	.dbline 5927
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 5928
;  char *p = "Preferred Downmix";
	ldi R24,<L3872
	ldi R25,>L3872
	movw R12,R24
	.dbline 5933
;  
;  int string_length_entries;
;  char *p_entries[P612_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 5935
;  
;  p_entries[0] = "Not Indicated";
	ldi R24,<L3873
	ldi R25,>L3873
	std y+3,R25
	std y+2,R24
	.dbline 5936
;  p_entries[1] = "Lt/Rt";
	ldi R24,<L3875
	ldi R25,>L3875
	std y+5,R25
	std y+4,R24
	.dbline 5937
;  p_entries[2] = "Lo/Ro";
	ldi R24,<L3877
	ldi R25,>L3877
	std y+7,R25
	std y+6,R24
	.dbline 5938
;  p_entries[3] = "Reserved";
	ldi R24,<L2960
	ldi R25,>L2960
	std y+9,R25
	std y+8,R24
	.dbline 5940
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 5941
;  *(Current_Message + 1) = OID1;
	ldd R0,y+22
	sts _Current_Message+1,R0
	.dbline 5942
;  *(Current_Message + 2) = OID2;
	ldd R0,y+24
	sts _Current_Message+2,R0
	.dbline 5943
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 5944
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 5945
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 5946
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 5947
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 5948
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 5949
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 5950
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3889
L3888:
	.dbline 5951
;  while (i < string_length_parameter){
	.dbline 5952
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
	.dbline 5953
; 	   i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 5954
; 	   }
L3889:
	.dbline 5951
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R22
	cpc R1,R23
	brlt L3888
X903:
	.dbline 5955
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 5956
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 5957
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 5958
;  *(Current_Message + 11 + string_length_parameter + 3) = P612_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 5959
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 5960
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 5961
;  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3900
L3899:
	.dbline 5962
;  while (j < P612_ENTRIES){
	.dbline 5963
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
	.dbline 5965
;  
; 	  WDR();
	wdr
	.dbline 5966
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
	.dbline 5967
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
	.dbline 5968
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
	.dbline 5969
;  	  i = 0;
	clr R0
	clr R1
	std y+11,R1
	std y+10,R0
	xjmp L3903
L3902:
	.dbline 5970
; 	  while (i < string_length_entries){
	.dbline 5971
;  	   		WDR();
	wdr
	.dbline 5972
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
	.dbline 5973
; 	   		i++;
	ldd R24,y+10
	ldd R25,y+11
	adiw R24,1
	std y+11,R25
	std y+10,R24
	.dbline 5974
; 	   		}
L3903:
	.dbline 5970
	ldd R0,y+10
	ldd R1,y+11
	cp R0,R14
	cpc R1,R15
	brlt L3902
X904:
	.dbline 5975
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
	.dbline 5976
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 5977
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 5978
;  	  }
L3900:
	.dbline 5962
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X906
	xjmp L3899
X906:
X905:
	.dbline 5980
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 5981
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 5983
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 5984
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
L3871:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE _MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 5988
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_PREFERRED_DOWNMIX_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 5990
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 5990
	clr R20
	clr R21
	.dbline 5990
	.dbline 5991
;  char version_number = 2;
	.dbline 5992
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 5996
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 5998
;  
;  value[0] = AC3_Program[0].dmixmod;
	lds R2,_AC3_Program+13
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 5999
;  value[1] = AC3_Program[1].dmixmod;
	lds R2,_AC3_Program+18+13
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 6000
;  value[2] = AC3_Program[2].dmixmod;
	lds R2,_AC3_Program+36+13
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 6001
;  value[3] = AC3_Program[3].dmixmod;
	lds R2,_AC3_Program+54+13
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 6002
;  value[4] = AC3_Program[4].dmixmod;
	lds R2,_AC3_Program+72+13
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 6003
;  value[5] = AC3_Program[5].dmixmod;
	lds R2,_AC3_Program+90+13
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 6004
;  value[6] = AC3_Program[6].dmixmod;
	lds R2,_AC3_Program+108+13
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 6005
;  value[7] = AC3_Program[7].dmixmod;
	lds R2,_AC3_Program+126+13
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 6007
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6008
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 6009
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6010
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 6011
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 6012
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6013
;  i = 0;
	clr R12
	clr R13
	xjmp L3938
L3937:
	.dbline 6014
;  while (j < P61_ENTRIES){
	.dbline 6016
;  	  
; 	  WDR();
	wdr
	.dbline 6017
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
	.dbline 6018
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
	.dbline 6019
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6020
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6021
; 	  }
L3938:
	.dbline 6014
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X908
	xjmp L3937
X908:
X907:
	.dbline 6023
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6024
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
L3911:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_615_715 _MESSAGE_CREATOR_PARAMETER_615_715 fV
;      p_entries -> y+34
;          value -> y+18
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
;           OID2 -> y+62
;           OID1 -> y+60
	.even
_MESSAGE_CREATOR_PARAMETER_615_715::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,50
	.dbline -1
	.dbline 6031
; }
; 
; 							
; /******************************************************************************/
; #define P615_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_615_715(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6033
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6033
	.dbline 6033
	.dbline 6034
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6035
;  char *p = "Line";
	ldi R24,<L3942
	ldi R25,>L3942
	movw R10,R24
	.dbline 6042
;  
;  int string_length_entries[P615_ENTRIES];
;  int value[P615_ENTRIES];
;  char *p_entries[P615_ENTRIES];
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6044
;  
;  lower = 0;
	.dbline 6045
;  upper = 15;
	.dbline 6046
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6048
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6049
;  *(Current_Message + 1) = OID1;
	ldd R0,y+60
	sts _Current_Message+1,R0
	.dbline 6050
;  *(Current_Message + 2) = OID2;
	ldd R0,y+62
	sts _Current_Message+2,R0
	.dbline 6051
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6052
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6053
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6054
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6055
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6056
;  *(Current_Message + 9) = WIDGET_LINE_ONLY;
	ldi R24,6
	sts _Current_Message+9,R24
	.dbline 6057
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6058
;  i = 0;
	clr R22
	clr R23
	xjmp L3953
L3952:
	.dbline 6059
;  while (i < string_length_parameter){
	.dbline 6060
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
	.dbline 6061
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6062
; 	   }
L3953:
	.dbline 6059
	cp R22,R20
	cpc R23,R21
	brlt L3952
X909:
	.dbline 6063
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6064
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6065
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6067
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6069
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6070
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
L3941:
	.dbline 0 ; func end
	adiw R28,50
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 34 A[16:8]pc
	.dbsym l value 18 A[16:8]I
	.dbsym l string_length_entries 2 A[16:8]I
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
	.dbsym l OID2 62 c
	.dbsym l OID1 60 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LTRT_CLEV _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV fV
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
_MESSAGE_CREATOR_PARAMETER_LTRT_CLEV::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 6075
; }
; /******************************************************************************/						
; #define P618_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6077
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 6077
	clr R10
	clr R11
	.dbline 6077
	clr R20
	clr R21
	.dbline 6078
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6079
;  char *p = "Lt/Rt Center Downmix Level";
	ldi R24,<L3966
	ldi R25,>L3966
	movw R12,R24
	.dbline 6084
;  
;  char *p_entries[P618_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6086
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L3967
	ldi R25,>L3967
	std y+3,R25
	std y+2,R24
	.dbline 6087
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L3969
	ldi R25,>L3969
	std y+5,R25
	std y+4,R24
	.dbline 6088
;  p_entries[2] = "0.0 dB";
	ldi R24,<L3971
	ldi R25,>L3971
	std y+7,R25
	std y+6,R24
	.dbline 6089
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L3973
	ldi R25,>L3973
	std y+9,R25
	std y+8,R24
	.dbline 6090
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L3545
	ldi R25,>L3545
	std y+11,R25
	std y+10,R24
	.dbline 6091
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L3547
	ldi R25,>L3547
	std y+13,R25
	std y+12,R24
	.dbline 6092
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L3549
	ldi R25,>L3549
	std y+15,R25
	std y+14,R24
	.dbline 6093
;  p_entries[7] = "-inf dB";
	ldi R24,<L3978
	ldi R25,>L3978
	std y+17,R25
	std y+16,R24
	.dbline 6095
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6096
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 6097
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 6098
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6099
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 6100
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 6101
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 6102
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6103
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6104
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6105
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L3989
L3988:
	.dbline 6106
;  while (i < string_length_parameter){
	.dbline 6107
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
	.dbline 6108
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6109
; 	   }
L3989:
	.dbline 6106
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L3988
X910:
	.dbline 6110
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6111
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6112
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6113
;  *(Current_Message + 11 + string_length_parameter + 3) = P618_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 6114
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6115
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6116
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4000
L3999:
	.dbline 6117
;  while (j < P618_ENTRIES){
	.dbline 6118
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
	.dbline 6119
;    	  WDR();
	wdr
	.dbline 6120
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
	.dbline 6121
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
	.dbline 6122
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
	.dbline 6123
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4003
L4002:
	.dbline 6124
; 	  while (i < string_length_entries){
	.dbline 6125
;  	   		WDR();
	wdr
	.dbline 6126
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
	.dbline 6127
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6128
; 	   		}
L4003:
	.dbline 6124
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L4002
X911:
	.dbline 6129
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
	.dbline 6130
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6131
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6132
;  	  }
L4000:
	.dbline 6117
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X913
	xjmp L3999
X913:
X912:
	.dbline 6134
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6135
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6137
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6138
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
L3965:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE _MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE fV
;      p_entries -> y+34
; string_length_entries -> y+18
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+60
	.even
_MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,50
	.dbline -1
	.dbline 6142
; }
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_LTRT_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6144
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6144
	clr R20
	clr R21
	.dbline 6144
	.dbline 6145
;  char version_number = 2;
	.dbline 6146
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 6152
;  
;  int string_length_entries[P61_ENTRIES];
;  int value[P61_ENTRIES];
;  char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 6154
;  
;  value[0] = AC3_Program[0].ltrt_clev;
	lds R2,_AC3_Program+14
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 6155
;  value[1] = AC3_Program[1].ltrt_clev;
	lds R2,_AC3_Program+18+14
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 6156
;  value[2] = AC3_Program[2].ltrt_clev;
	lds R2,_AC3_Program+36+14
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 6157
;  value[3] = AC3_Program[3].ltrt_clev;
	lds R2,_AC3_Program+54+14
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 6158
;  value[4] = AC3_Program[4].ltrt_clev;
	lds R2,_AC3_Program+72+14
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 6159
;  value[5] = AC3_Program[5].ltrt_clev;
	lds R2,_AC3_Program+90+14
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 6160
;  value[6] = AC3_Program[6].ltrt_clev;
	lds R2,_AC3_Program+108+14
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 6161
;  value[7] = AC3_Program[7].ltrt_clev;
	lds R2,_AC3_Program+126+14
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 6163
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6164
;  *(Current_Message + 1) = OID1;
	ldd R0,y+60
	sts _Current_Message+1,R0
	.dbline 6165
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6166
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 6167
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 6168
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6169
;  i = 0;
	clr R12
	clr R13
	xjmp L4038
L4037:
	.dbline 6170
;  while (j < P61_ENTRIES){
	.dbline 6172
;  	  
; 	  WDR();
	wdr
	.dbline 6173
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
	.dbline 6174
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
	.dbline 6175
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6176
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6177
; 	  }
L4038:
	.dbline 6170
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X915
	xjmp L4037
X915:
X914:
	.dbline 6179
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6180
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
L4011:
	.dbline 0 ; func end
	adiw R28,50
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l p_entries 34 A[16:8]pc
	.dbsym l string_length_entries 18 A[16:8]I
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 60 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LTRT_SLEV _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV fV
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
_MESSAGE_CREATOR_PARAMETER_LTRT_SLEV::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 6186
; }
; 
; /******************************************************************************/					
; #define P619_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6188
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 6188
	clr R10
	clr R11
	.dbline 6188
	clr R20
	clr R21
	.dbline 6189
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6190
;  char *p = "Lt/Rt Surround Downmix Level";
	ldi R24,<L4042
	ldi R25,>L4042
	movw R12,R24
	.dbline 6195
;  
;  char *p_entries[P619_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6197
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L3967
	ldi R25,>L3967
	std y+3,R25
	std y+2,R24
	.dbline 6198
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L3969
	ldi R25,>L3969
	std y+5,R25
	std y+4,R24
	.dbline 6199
;  p_entries[2] = "0.0 dB";
	ldi R24,<L3971
	ldi R25,>L3971
	std y+7,R25
	std y+6,R24
	.dbline 6200
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L3973
	ldi R25,>L3973
	std y+9,R25
	std y+8,R24
	.dbline 6201
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L3545
	ldi R25,>L3545
	std y+11,R25
	std y+10,R24
	.dbline 6202
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L3547
	ldi R25,>L3547
	std y+13,R25
	std y+12,R24
	.dbline 6203
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L3549
	ldi R25,>L3549
	std y+15,R25
	std y+14,R24
	.dbline 6204
;  p_entries[7] = "-inf dB";
	ldi R24,<L3978
	ldi R25,>L3978
	std y+17,R25
	std y+16,R24
	.dbline 6206
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6207
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 6208
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 6209
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6210
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 6211
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 6212
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 6213
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6214
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6215
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6216
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4060
L4059:
	.dbline 6217
;  while (i < string_length_parameter){
	.dbline 6218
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
	.dbline 6219
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6220
; 	   }
L4060:
	.dbline 6217
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L4059
X916:
	.dbline 6221
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6222
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6223
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6224
;  *(Current_Message + 11 + string_length_parameter + 3) = P619_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 6225
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6226
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6227
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4071
L4070:
	.dbline 6228
;  while (j < P619_ENTRIES){
	.dbline 6229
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
	.dbline 6230
;    	  WDR();
	wdr
	.dbline 6231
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
	.dbline 6232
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
	.dbline 6233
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
	.dbline 6234
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4074
L4073:
	.dbline 6235
; 	  while (i < string_length_entries){
	.dbline 6236
;  	   		WDR();
	wdr
	.dbline 6237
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
	.dbline 6238
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6239
; 	   		}
L4074:
	.dbline 6235
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L4073
X917:
	.dbline 6240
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
	.dbline 6241
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6242
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6243
;  	  }
L4071:
	.dbline 6228
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X919
	xjmp L4070
X919:
X918:
	.dbline 6245
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6246
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6248
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6249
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
L4041:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE _MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 6253
; }			
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_LTRT_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6255
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6255
	clr R20
	clr R21
	.dbline 6255
	.dbline 6256
;  char version_number = 2;
	.dbline 6257
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 6261
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 6263
;  
;  value[0] = AC3_Program[0].ltrt_slev;
	lds R2,_AC3_Program+15
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 6264
;  value[1] = AC3_Program[1].ltrt_slev;
	lds R2,_AC3_Program+18+15
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 6265
;  value[2] = AC3_Program[2].ltrt_slev;
	lds R2,_AC3_Program+36+15
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 6266
;  value[3] = AC3_Program[3].ltrt_slev;
	lds R2,_AC3_Program+54+15
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 6267
;  value[4] = AC3_Program[4].ltrt_slev;
	lds R2,_AC3_Program+72+15
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 6268
;  value[5] = AC3_Program[5].ltrt_slev;
	lds R2,_AC3_Program+90+15
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 6269
;  value[6] = AC3_Program[6].ltrt_slev;
	lds R2,_AC3_Program+108+15
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 6270
;  value[7] = AC3_Program[7].ltrt_slev;
	lds R2,_AC3_Program+126+15
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 6272
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6273
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 6274
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6275
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 6276
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 6277
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6278
;  i = 0;
	clr R12
	clr R13
	xjmp L4109
L4108:
	.dbline 6279
;  while (j < P61_ENTRIES){
	.dbline 6281
;  	  
; 	  WDR();
	wdr
	.dbline 6282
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
	.dbline 6283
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
	.dbline 6284
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6285
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6286
; 	  }
L4109:
	.dbline 6279
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X921
	xjmp L4108
X921:
X920:
	.dbline 6288
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6289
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
L4082:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LORO_CLEV _MESSAGE_CREATOR_PARAMETER_LORO_CLEV fV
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
_MESSAGE_CREATOR_PARAMETER_LORO_CLEV::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 6295
; }
; 			
; /******************************************************************************/						
; #define P61A_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_LORO_CLEV(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6297
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 6297
	clr R10
	clr R11
	.dbline 6297
	clr R20
	clr R21
	.dbline 6298
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6299
;  char *p = "Lo/Ro Center Downmix Level";
	ldi R24,<L4113
	ldi R25,>L4113
	movw R12,R24
	.dbline 6304
;  
;  char *p_entries[P61A_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6306
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L3967
	ldi R25,>L3967
	std y+3,R25
	std y+2,R24
	.dbline 6307
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L3969
	ldi R25,>L3969
	std y+5,R25
	std y+4,R24
	.dbline 6308
;  p_entries[2] = "0.0 dB";
	ldi R24,<L3971
	ldi R25,>L3971
	std y+7,R25
	std y+6,R24
	.dbline 6309
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L3973
	ldi R25,>L3973
	std y+9,R25
	std y+8,R24
	.dbline 6310
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L3545
	ldi R25,>L3545
	std y+11,R25
	std y+10,R24
	.dbline 6311
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L3547
	ldi R25,>L3547
	std y+13,R25
	std y+12,R24
	.dbline 6312
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L3549
	ldi R25,>L3549
	std y+15,R25
	std y+14,R24
	.dbline 6313
;  p_entries[7] = "-inf dB";
	ldi R24,<L3978
	ldi R25,>L3978
	std y+17,R25
	std y+16,R24
	.dbline 6315
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6316
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 6317
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 6318
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6319
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 6320
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 6321
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 6322
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6323
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6324
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6325
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4131
L4130:
	.dbline 6326
;  while (i < string_length_parameter){
	.dbline 6327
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
	.dbline 6328
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6329
; 	   }
L4131:
	.dbline 6326
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L4130
X922:
	.dbline 6330
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6331
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6332
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6333
;  *(Current_Message + 11 + string_length_parameter + 3) = P61A_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 6334
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6335
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6336
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4142
L4141:
	.dbline 6337
;  while (j < P61A_ENTRIES){
	.dbline 6338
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
	.dbline 6339
;    	  WDR();
	wdr
	.dbline 6340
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
	.dbline 6341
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
	.dbline 6342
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
	.dbline 6343
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4145
L4144:
	.dbline 6344
; 	  while (i < string_length_entries){
	.dbline 6345
;  	   		WDR();
	wdr
	.dbline 6346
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
	.dbline 6347
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6348
; 	   		}
L4145:
	.dbline 6344
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L4144
X923:
	.dbline 6349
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
	.dbline 6350
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6351
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6352
;  	  }
L4142:
	.dbline 6337
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X925
	xjmp L4141
X925:
X924:
	.dbline 6354
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6355
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6357
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6358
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
L4112:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE _MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 6362
; }		
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_LORO_CLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6364
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6364
	clr R20
	clr R21
	.dbline 6364
	.dbline 6365
;  char version_number = 2;
	.dbline 6366
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 6370
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 6372
;  
;  value[0] = AC3_Program[0].loro_clev;
	lds R2,_AC3_Program+16
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 6373
;  value[1] = AC3_Program[1].loro_clev;
	lds R2,_AC3_Program+18+16
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 6374
;  value[2] = AC3_Program[2].loro_clev;
	lds R2,_AC3_Program+36+16
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 6375
;  value[3] = AC3_Program[3].loro_clev;
	lds R2,_AC3_Program+54+16
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 6376
;  value[4] = AC3_Program[4].loro_clev;
	lds R2,_AC3_Program+72+16
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 6377
;  value[5] = AC3_Program[5].loro_clev;
	lds R2,_AC3_Program+90+16
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 6378
;  value[6] = AC3_Program[6].loro_clev;
	lds R2,_AC3_Program+108+16
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 6379
;  value[7] = AC3_Program[7].loro_clev;
	lds R2,_AC3_Program+126+16
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 6381
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6382
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 6383
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6384
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 6385
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 6386
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6387
;  i = 0;
	clr R12
	clr R13
	xjmp L4180
L4179:
	.dbline 6388
;  while (j < P61_ENTRIES){
	.dbline 6390
;  	  
; 	  WDR();
	wdr
	.dbline 6391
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
	.dbline 6392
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
	.dbline 6393
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6394
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6395
; 	  }
L4180:
	.dbline 6388
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X927
	xjmp L4179
X927:
X926:
	.dbline 6397
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6398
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
L4153:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LORO_SLEV _MESSAGE_CREATOR_PARAMETER_LORO_SLEV fV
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
_MESSAGE_CREATOR_PARAMETER_LORO_SLEV::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 6404
; }
; 				
; /******************************************************************************/						
; #define P61B_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_LORO_SLEV(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6406
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 6406
	clr R10
	clr R11
	.dbline 6406
	clr R20
	clr R21
	.dbline 6407
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 6408
;  char *p = "Lo/Ro Surround Downmix Level";
	ldi R24,<L4184
	ldi R25,>L4184
	movw R12,R24
	.dbline 6413
;  
;  char *p_entries[P61B_ENTRIES];
;  int string_length_entries;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 6415
;  
;  p_entries[0] = "+3.0 dB";
	ldi R24,<L3967
	ldi R25,>L3967
	std y+3,R25
	std y+2,R24
	.dbline 6416
;  p_entries[1] = "+1.5 dB";
	ldi R24,<L3969
	ldi R25,>L3969
	std y+5,R25
	std y+4,R24
	.dbline 6417
;  p_entries[2] = "0.0 dB";
	ldi R24,<L3971
	ldi R25,>L3971
	std y+7,R25
	std y+6,R24
	.dbline 6418
;  p_entries[3] = "-1.5 dB";
	ldi R24,<L3973
	ldi R25,>L3973
	std y+9,R25
	std y+8,R24
	.dbline 6419
;  p_entries[4] = "-3.0 dB";
	ldi R24,<L3545
	ldi R25,>L3545
	std y+11,R25
	std y+10,R24
	.dbline 6420
;  p_entries[5] = "-4.5 dB";
	ldi R24,<L3547
	ldi R25,>L3547
	std y+13,R25
	std y+12,R24
	.dbline 6421
;  p_entries[6] = "-6.0 dB";
	ldi R24,<L3549
	ldi R25,>L3549
	std y+15,R25
	std y+14,R24
	.dbline 6422
;  p_entries[7] = "-inf dB";
	ldi R24,<L3978
	ldi R25,>L3978
	std y+17,R25
	std y+16,R24
	.dbline 6424
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6425
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 6426
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 6427
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 6428
;  *(Current_Message + 5) = INT16_ARRAY_TYPE;
	ldi R24,12
	sts _Current_Message+5,R24
	.dbline 6429
;  *(Current_Message + 6) = P61_ENTRIES*2;
	ldi R24,16
	sts _Current_Message+6,R24
	.dbline 6430
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 6431
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6432
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6433
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6434
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4202
L4201:
	.dbline 6435
;  while (i < string_length_parameter){
	.dbline 6436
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
	.dbline 6437
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6438
; 	   }
L4202:
	.dbline 6435
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L4201
X928:
	.dbline 6439
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6440
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 6441
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6442
;  *(Current_Message + 11 + string_length_parameter + 3) = P61B_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 6443
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 6444
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 6445
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4213
L4212:
	.dbline 6446
;  while (j < P61B_ENTRIES){
	.dbline 6447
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
	.dbline 6448
;    	  WDR();
	wdr
	.dbline 6449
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
	.dbline 6450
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
	.dbline 6451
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
	.dbline 6452
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L4216
L4215:
	.dbline 6453
; 	  while (i < string_length_entries){
	.dbline 6454
;  	   		WDR();
	wdr
	.dbline 6455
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
	.dbline 6456
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 6457
; 	   		}
L4216:
	.dbline 6453
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L4215
X929:
	.dbline 6458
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
	.dbline 6459
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 6460
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 6461
;  	  }
L4213:
	.dbline 6446
	movw R24,R10
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X931
	xjmp L4212
X931:
X930:
	.dbline 6463
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 6464
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 6466
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6467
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
L4183:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE _MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE fV
; version_number -> R14
; string_length_parameter -> R14,R15
;              p -> R14,R15
;              i -> R12,R13
;         offset -> R10,R11
;          value -> y+2
;              j -> R20,R21
;  running_total -> R22,R23
;           OID2 -> R10
;           OID1 -> y+28
	.even
_MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R10,R18
	sbiw R28,18
	.dbline -1
	.dbline 6471
; }			
; /**********************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_LORO_SLEV_RESPONSE(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6473
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6473
	clr R20
	clr R21
	.dbline 6473
	.dbline 6474
;  char version_number = 2;
	.dbline 6475
;  char *p = "Channel";
	ldi R24,<L3279
	ldi R25,>L3279
	.dbline 6479
;  
;  int value[P61_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R14,R16
	.dbline 6481
;  
;  value[0] = AC3_Program[0].loro_slev;
	lds R2,_AC3_Program+17
	clr R3
	std y+3,R3
	std y+2,R2
	.dbline 6482
;  value[1] = AC3_Program[1].loro_slev;
	lds R2,_AC3_Program+18+17
	clr R3
	std y+5,R3
	std y+4,R2
	.dbline 6483
;  value[2] = AC3_Program[2].loro_slev;
	lds R2,_AC3_Program+36+17
	clr R3
	std y+7,R3
	std y+6,R2
	.dbline 6484
;  value[3] = AC3_Program[3].loro_slev;
	lds R2,_AC3_Program+54+17
	clr R3
	std y+9,R3
	std y+8,R2
	.dbline 6485
;  value[4] = AC3_Program[4].loro_slev;
	lds R2,_AC3_Program+72+17
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 6486
;  value[5] = AC3_Program[5].loro_slev;
	lds R2,_AC3_Program+90+17
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 6487
;  value[6] = AC3_Program[6].loro_slev;
	lds R2,_AC3_Program+108+17
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 6488
;  value[7] = AC3_Program[7].loro_slev;
	lds R2,_AC3_Program+126+17
	clr R3
	std y+17,R3
	std y+16,R2
	.dbline 6490
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6491
;  *(Current_Message + 1) = OID1;
	ldd R0,y+28
	sts _Current_Message+1,R0
	.dbline 6492
;  *(Current_Message + 2) = OID2;
	sts _Current_Message+2,R10
	.dbline 6493
;  *(Current_Message + 3) = P61_ENTRIES;
	ldi R24,8
	sts _Current_Message+3,R24
	.dbline 6494
;  offset = 3;
	ldi R24,3
	ldi R25,0
	movw R10,R24
	.dbline 6495
;  running_total = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6496
;  i = 0;
	clr R12
	clr R13
	xjmp L4251
L4250:
	.dbline 6497
;  while (j < P61_ENTRIES){
	.dbline 6499
;  	  
; 	  WDR();
	wdr
	.dbline 6500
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
	.dbline 6501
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
	.dbline 6502
;  	  running_total = running_total + 2;
	subi R22,254  ; offset = 2
	sbci R23,255
	.dbline 6503
; 	  j++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 6504
; 	  }
L4251:
	.dbline 6497
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brge X933
	xjmp L4250
X933:
X932:
	.dbline 6506
; 	   
;  Current_Message_Parameter.length = (P61_ENTRIES*2) +4;
	ldi R24,20
	ldi R25,0
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6507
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
L4224:
	.dbline 0 ; func end
	adiw R28,18
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r string_length_parameter 14 I
	.dbsym r p 14 pc
	.dbsym r i 12 I
	.dbsym r offset 10 I
	.dbsym l value 2 A[16:8]I
	.dbsym r j 20 I
	.dbsym r running_total 22 I
	.dbsym r OID2 10 c
	.dbsym l OID1 28 c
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
	.dbline 6512
; }
; 				
; /******************************************************************************/					
; void MESSAGE_CREATOR_MENU_NAME1(void)
; {
	.dbline 6513
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6514
;  char *p = "Card Info";
	ldi R24,<L4255
	ldi R25,>L4255
	movw R10,R24
	.dbline 6516
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6518
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6519
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6520
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6521
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4260
L4259:
	.dbline 6522
;  while (i < string_length){
	.dbline 6523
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
	.dbline 6524
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6525
; 	   }
L4260:
	.dbline 6522
	cp R22,R20
	cpc R23,R21
	brlt L4259
X934:
	.dbline 6526
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6528
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6529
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
L4254:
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
	.dbline 6534
;  
; }
; /******************************************************************************/						
; void MESSAGE_CREATOR_MENU_NAME2(void)
; {
	.dbline 6535
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6536
;  char *p = "Input Signal";
	ldi R24,<L4267
	ldi R25,>L4267
	movw R10,R24
	.dbline 6538
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6540
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6541
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 6542
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6543
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4272
L4271:
	.dbline 6545
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6546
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
	.dbline 6547
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6548
; 	   }
L4272:
	.dbline 6545
	cp R22,R20
	cpc R23,R21
	brlt L4271
X935:
	.dbline 6549
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6551
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6552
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
L4266:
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
	.dbline 6558
;  
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME3(void)
; {
	.dbline 6559
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6560
;  char *p = "Metadata";
	ldi R24,<L3073
	ldi R25,>L3073
	movw R10,R24
	.dbline 6562
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6564
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6565
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 6566
;  *(Current_Message + 2) = 0x01;
	sts _Current_Message+2,R24
	.dbline 6567
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4283
L4282:
	.dbline 6569
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6570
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
	.dbline 6571
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6572
; 	   }
L4283:
	.dbline 6569
	cp R22,R20
	cpc R23,R21
	brlt L4282
X936:
	.dbline 6573
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6575
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6576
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
L4278:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MENU_NAME4 _MESSAGE_CREATOR_MENU_NAME4 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MENU_NAME4::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 6581
; }
; /******************************************************************************					
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL};*/ 
; void MESSAGE_CREATOR_MENU_NAME4(void)
; {
	.dbline 6582
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6583
;  char *p = "Audio Processing";
	ldi R24,<L4290
	ldi R25,>L4290
	movw R10,R24
	.dbline 6585
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6587
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6588
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 6589
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 6590
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4295
L4294:
	.dbline 6592
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6593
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
	.dbline 6594
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6595
; 	   }
L4295:
	.dbline 6592
	cp R22,R20
	cpc R23,R21
	brlt L4294
X937:
	.dbline 6596
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6598
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6599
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
L4289:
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
	.dbline 6604
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_MENU_SET1(void)
; {
	.dbline 6605
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6606
;  char *p = "Status";
	ldi R24,<L4302
	ldi R25,>L4302
	movw R10,R24
	.dbline 6608
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6610
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6611
;  *(Current_Message + 1) = 0x00;
	sts _Current_Message+1,R2
	.dbline 6612
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6613
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4307
L4306:
	.dbline 6614
;  while (i < string_length){
	.dbline 6615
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
	.dbline 6616
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6617
; 	   }
L4307:
	.dbline 6614
	cp R22,R20
	cpc R23,R21
	brlt L4306
X938:
	.dbline 6618
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6620
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6621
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
L4301:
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
	.dbline 6626
; }
; /******************************************************************************
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};*/
; void MESSAGE_CREATOR_MENU_SET2(void)
; {
	.dbline 6627
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 6628
;  char *p = "Control";
	ldi R24,<L4314
	ldi R25,>L4314
	movw R10,R24
	.dbline 6630
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6632
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6633
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 6634
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 6635
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L4319
L4318:
	.dbline 6637
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 6638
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
	.dbline 6639
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6640
; 	   }
L4319:
	.dbline 6637
	cp R22,R20
	cpc R23,R21
	brlt L4318
X939:
	.dbline 6641
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6643
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6644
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
L4313:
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
	.dbline 6652
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P41_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_41(void)
; {
	.dbline 6654
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6654
	.dbline 6654
	.dbline 6655
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6656
;  char *p = "Raw Data 1";
	ldi R24,<L4326
	ldi R25,>L4326
	movw R10,R24
	.dbline 6663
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
	.dbline 6665
;  
;  lower = 0;
	.dbline 6666
;  upper = 15;
	.dbline 6667
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6669
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6670
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 6671
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 6672
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6673
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6674
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6675
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6676
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6677
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6678
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6679
;  i = 0;
	clr R22
	clr R23
	xjmp L4337
L4336:
	.dbline 6680
;  while (i < string_length_parameter){
	.dbline 6681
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
	.dbline 6682
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6683
; 	   }
L4337:
	.dbline 6680
	cp R22,R20
	cpc R23,R21
	brlt L4336
X940:
	.dbline 6684
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6685
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6686
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6688
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6690
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6691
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
L4325:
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
	.dbline 6699
; }
; /******************************************************************************
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; */
; #define P42_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_42(void)
; {
	.dbline 6701
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6701
	.dbline 6701
	.dbline 6702
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6703
;  char *p = "Raw Data 2";
	ldi R24,<L4350
	ldi R25,>L4350
	movw R10,R24
	.dbline 6710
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
	.dbline 6712
;  
;  lower = 0;
	.dbline 6713
;  upper = 15;
	.dbline 6714
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6716
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6717
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 6718
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 6719
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6720
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6721
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6722
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6723
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6724
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6725
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6726
;  i = 0;
	clr R22
	clr R23
	xjmp L4361
L4360:
	.dbline 6727
;  while (i < string_length_parameter){
	.dbline 6728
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
	.dbline 6729
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6730
; 	   }
L4361:
	.dbline 6727
	cp R22,R20
	cpc R23,R21
	brlt L4360
X941:
	.dbline 6731
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6732
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6733
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6735
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6737
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6738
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
L4349:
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
	.dbline 6743
; }
; /******************************************************************************/
; #define P43_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_43(void)
; {
	.dbline 6745
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	.dbline 6745
	.dbline 6745
	.dbline 6746
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 6747
;  char *p = "Raw Data 3";
	ldi R24,<L4374
	ldi R25,>L4374
	movw R10,R24
	.dbline 6754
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
	.dbline 6756
;  
;  lower = 0;
	.dbline 6757
;  upper = 15;
	.dbline 6758
;  step = 1;
	ldi R24,1
	ldi R25,0
	movw R14,R24
	.dbline 6760
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6761
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 6762
;  *(Current_Message + 2) = 0x03;
	ldi R24,3
	sts _Current_Message+2,R24
	.dbline 6763
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 6764
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 6765
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 6766
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 6767
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6768
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 6769
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6770
;  i = 0;
	clr R22
	clr R23
	xjmp L4385
L4384:
	.dbline 6771
;  while (i < string_length_parameter){
	.dbline 6772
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
	.dbline 6773
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 6774
; 	   }
L4385:
	.dbline 6771
	cp R22,R20
	cpc R23,R21
	brlt L4384
X942:
	.dbline 6775
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6776
;  *(Current_Message + 11 + string_length_parameter + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6777
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6779
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 2;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,2
	sts _Current_Message+3,R24
	.dbline 6781
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6782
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
L4373:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_71 _MESSAGE_CREATOR_PARAMETER_71 fV
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+4
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+2
;           OID2 -> y+17
;           OID1 -> y+15
	.even
_MESSAGE_CREATOR_PARAMETER_71::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,5
	.dbline -1
	.dbline 6786
; }
; /******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_71(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6788
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 6788
	.dbline 6788
	.dbline 6789
;  char version_number = 2;
	ldi R24,2
	std y+4,R24
	.dbline 6790
;  char *p = "Volume";
	ldi R24,<L4398
	ldi R25,>L4398
	movw R14,R24
	.dbline 6794
;  
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6796
;  
;  lower = 0xFFc4;
	ldi R24,65476
	ldi R25,255
	movw R12,R24
	.dbline 6797
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 6798
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6800
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6801
;  *(Current_Message + 1) = OID1;
	ldd R0,y+15
	sts _Current_Message+1,R0
	.dbline 6802
;  *(Current_Message + 2) = OID2;
	ldd R0,y+17
	sts _Current_Message+2,R0
	.dbline 6803
;  *(Current_Message + 4) = version_number;
	ldd R0,y+4
	sts _Current_Message+4,R0
	.dbline 6804
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6805
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6806
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 6807
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6808
;  *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6809
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6810
;  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	xjmp L4409
L4408:
	.dbline 6811
;  while (i < string_length_parameter){
	.dbline 6812
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+2
	ldd R31,y+3
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+2
	ldd R31,y+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6813
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 6814
; 	   }
L4409:
	.dbline 6811
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R20
	cpc R1,R21
	brlt L4408
X943:
	.dbline 6815
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6816
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6817
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6818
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
	.dbline 6819
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6820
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
	.dbline 6821
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6822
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
	.dbline 6823
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6825
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6827
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6828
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
L4397:
	.dbline 0 ; func end
	adiw R28,5
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 4 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 2 I
	.dbsym l OID2 17 c
	.dbsym l OID1 15 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_72 _MESSAGE_CREATOR_PARAMETER_72 fV
;         offset -> <dead>
;  running_total -> R10,R11
;              j -> R10,R11
; version_number -> y+4
;           step -> R22,R23
;          upper -> R10,R11
;          lower -> R12,R13
;              p -> R14,R15
; string_length_parameter -> R20,R21
;              i -> y+2
;           OID2 -> y+17
;           OID1 -> y+15
	.even
_MESSAGE_CREATOR_PARAMETER_72::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,5
	.dbline -1
	.dbline 6832
; }
; /******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_72(unsigned char OID1, unsigned char OID2)
; {
	.dbline 6834
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 6834
	.dbline 6834
	.dbline 6835
;  char version_number = 2;
	ldi R24,2
	std y+4,R24
	.dbline 6836
;  char *p = "AES Volume";
	ldi R24,<L4434
	ldi R25,>L4434
	movw R14,R24
	.dbline 6840
;  
;  int lower, upper, step;
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 6842
;  
;  lower = 0xFFc4;
	ldi R24,65476
	ldi R25,255
	movw R12,R24
	.dbline 6843
;  upper = 15;
	ldi R24,15
	ldi R25,0
	movw R10,R24
	.dbline 6844
;  step = 1;
	ldi R22,1
	ldi R23,0
	.dbline 6846
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 6847
;  *(Current_Message + 1) = OID1;
	ldd R0,y+15
	sts _Current_Message+1,R0
	.dbline 6848
;  *(Current_Message + 2) = OID2;
	ldd R0,y+17
	sts _Current_Message+2,R0
	.dbline 6849
;  *(Current_Message + 4) = version_number;
	ldd R0,y+4
	sts _Current_Message+4,R0
	.dbline 6850
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 6851
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 6852
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 6853
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 6854
;  *(Current_Message + 9) = WIDGET_SLIDER_HORIZONTAL;
	ldi R24,3
	sts _Current_Message+9,R24
	.dbline 6855
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 6856
;  i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	xjmp L4445
L4444:
	.dbline 6857
;  while (i < string_length_parameter){
	.dbline 6858
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+2
	ldd R31,y+3
	add R30,R14
	adc R31,R15
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+2
	ldd R31,y+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 6859
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 6860
; 	   }
L4445:
	.dbline 6857
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R20
	cpc R1,R21
	brlt L4444
X944:
	.dbline 6861
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 6862
;  *(Current_Message + 11 + string_length_parameter + 1) = RANGE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 6863
;  *(Current_Message + 11 + string_length_parameter + 2) = 6;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 6864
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
	.dbline 6865
;  *(Current_Message + 11 + string_length_parameter + 4) = (lower & 0x00FF);  
	ldi R24,<_Current_Message+11+4
	ldi R25,>_Current_Message+11+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R12
	andi R25,0
	std z+0,R24
	.dbline 6866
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
	.dbline 6867
;  *(Current_Message + 11 + string_length_parameter + 6) = (upper & 0x00FF);  
	ldi R24,<_Current_Message+11+6
	ldi R25,>_Current_Message+11+6
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R10
	andi R25,0
	std z+0,R24
	.dbline 6868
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
	.dbline 6869
;  *(Current_Message + 11 + string_length_parameter + 8) = (step & 0x00FF);  
	ldi R24,<_Current_Message+11+8
	ldi R25,>_Current_Message+11+8
	movw R30,R20
	add R30,R24
	adc R31,R25
	movw R24,R22
	andi R25,0
	std z+0,R24
	.dbline 6871
;  	    
;  *(Current_Message + 3) = *(Current_Message + 10) + 11 + string_length_parameter + 8;
	lds R24,_Current_Message+10
	clr R25
	adiw R24,11
	add R24,R20
	adc R25,R21
	adiw R24,8
	sts _Current_Message+3,R24
	.dbline 6873
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 6874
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
L4433:
	.dbline 0 ; func end
	adiw R28,5
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym l offset 3 I
	.dbsym r running_total 10 I
	.dbsym r j 10 I
	.dbsym l version_number 4 c
	.dbsym r step 22 I
	.dbsym r upper 10 I
	.dbsym r lower 12 I
	.dbsym r p 14 pc
	.dbsym r string_length_parameter 20 I
	.dbsym l i 2 I
	.dbsym l OID2 17 c
	.dbsym l OID1 15 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
_pframerate::
	.blkb 1
	.dbsym e pframerate _pframerate c
_prevision_id::
	.blkb 1
	.dbsym e prevision_id _prevision_id c
_poriginator_id::
	.blkb 1
	.dbsym e poriginator_id _poriginator_id c
_pdolbye_config::
	.blkb 1
	.dbsym e pdolbye_config _pdolbye_config c
_table::
	.blkb 16
	.dbsym e table _table A[16:16]c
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
_pAC3_Program::
	.blkb 144
	.dbstruct 0 18 Dolby_AC3_Program
	.dbfield 0 program_id c
	.dbfield 1 datarate c
	.dbfield 2 acmod c
	.dbfield 3 bsmod c
	.dbfield 4 clev c
	.dbfield 5 slev c
	.dbfield 6 dsurmod c
	.dbfield 7 lfeon c
	.dbfield 8 dialnorm c
	.dbfield 9 mixlevel c
	.dbfield 10 roomtype c
	.dbfield 11 copyrightb c
	.dbfield 12 xbsi1e c
	.dbfield 13 dmixmod c
	.dbfield 14 ltrt_clev c
	.dbfield 15 ltrt_slev c
	.dbfield 16 loro_clev c
	.dbfield 17 loro_slev c
	.dbend
	.dbsym e pAC3_Program _pAC3_Program A[144:8]S[Dolby_AC3_Program]
_AC3_Program::
	.blkb 144
	.dbsym e AC3_Program _AC3_Program A[144:8]S[Dolby_AC3_Program]
_framerate::
	.blkb 1
	.dbsym e framerate _framerate c
_dolbye_config::
	.blkb 1
	.dbsym e dolbye_config _dolbye_config c
_aes_volume_lower::
	.blkb 1
	.dbsym e aes_volume_lower _aes_volume_lower c
_aes_volume_upper::
	.blkb 1
	.dbsym e aes_volume_upper _aes_volume_upper c
_volume_lower::
	.blkb 1
	.dbsym e volume_lower _volume_lower c
_volume_upper::
	.blkb 1
	.dbsym e volume_upper _volume_upper c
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
_originator_id::
	.blkb 1
	.dbsym e originator_id _originator_id c
_revision_id::
	.blkb 1
	.dbsym e revision_id _revision_id c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4434:
	.blkb 11
	.area idata
	.byte 'A,'E,'S,32,'V,'o,'l,'u,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4398:
	.blkb 7
	.area idata
	.byte 'V,'o,'l,'u,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4374:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4350:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4326:
	.blkb 11
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4314:
	.blkb 8
	.area idata
	.byte 'C,'o,'n,'t,'r,'o,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4302:
	.blkb 7
	.area idata
	.byte 'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4290:
	.blkb 17
	.area idata
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'i,'n,'g
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4267:
	.blkb 13
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'S,'i,'g,'n,'a,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4255:
	.blkb 10
	.area idata
	.byte 'C,'a,'r,'d,32,'I,'n,'f,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4184:
	.blkb 29
	.area idata
	.byte 'L,'o,47,'R,'o,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'D
	.byte 'o,'w,'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4113:
	.blkb 27
	.area idata
	.byte 'L,'o,47,'R,'o,32,'C,'e,'n,'t,'e,'r,32,'D,'o,'w
	.byte 'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L4042:
	.blkb 29
	.area idata
	.byte 'L,'t,47,'R,'t,32,'S,'u,'r,'r,'o,'u,'n,'d,32,'D
	.byte 'o,'w,'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3978:
	.blkb 8
	.area idata
	.byte 45,'i,'n,'f,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3973:
	.blkb 8
	.area idata
	.byte 45,49,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3971:
	.blkb 7
	.area idata
	.byte 48,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3969:
	.blkb 8
	.area idata
	.byte 43,49,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3967:
	.blkb 8
	.area idata
	.byte 43,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3966:
	.blkb 27
	.area idata
	.byte 'L,'t,47,'R,'t,32,'C,'e,'n,'t,'e,'r,32,'D,'o,'w
	.byte 'n,'m,'i,'x,32,'L,'e,'v,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3942:
	.blkb 5
	.area idata
	.byte 'L,'i,'n,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3877:
	.blkb 6
	.area idata
	.byte 'L,'o,47,'R,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3875:
	.blkb 6
	.area idata
	.byte 'L,'t,47,'R,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3873:
	.blkb 14
	.area idata
	.byte 'N,'o,'t,32,'I,'n,'d,'i,'c,'a,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3872:
	.blkb 18
	.area idata
	.byte 'P,'r,'e,'f,'e,'r,'r,'e,'d,32,'D,'o,'w,'n,'m,'i
	.byte 'x,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3807:
	.blkb 19
	.area idata
	.byte 'E,'x,'t,'e,'n,'d,'e,'d,32,'B,'i,'t,'s,'t,'r,'e
	.byte 'a,'m,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3743:
	.blkb 4
	.area idata
	.byte 45,51,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3741:
	.blkb 4
	.area idata
	.byte 45,51,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3739:
	.blkb 4
	.area idata
	.byte 45,50,57,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3737:
	.blkb 4
	.area idata
	.byte 45,50,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3735:
	.blkb 4
	.area idata
	.byte 45,50,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3733:
	.blkb 4
	.area idata
	.byte 45,50,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3731:
	.blkb 4
	.area idata
	.byte 45,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3729:
	.blkb 4
	.area idata
	.byte 45,50,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3727:
	.blkb 4
	.area idata
	.byte 45,50,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3725:
	.blkb 4
	.area idata
	.byte 45,50,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3723:
	.blkb 4
	.area idata
	.byte 45,50,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3721:
	.blkb 4
	.area idata
	.byte 45,50,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3719:
	.blkb 4
	.area idata
	.byte 45,49,57,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3717:
	.blkb 4
	.area idata
	.byte 45,49,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3715:
	.blkb 4
	.area idata
	.byte 45,49,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3713:
	.blkb 4
	.area idata
	.byte 45,49,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3711:
	.blkb 4
	.area idata
	.byte 45,49,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3709:
	.blkb 4
	.area idata
	.byte 45,49,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3707:
	.blkb 4
	.area idata
	.byte 45,49,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3705:
	.blkb 4
	.area idata
	.byte 45,49,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3703:
	.blkb 4
	.area idata
	.byte 45,49,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3701:
	.blkb 4
	.area idata
	.byte 45,49,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3699:
	.blkb 3
	.area idata
	.byte 45,57,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3697:
	.blkb 3
	.area idata
	.byte 45,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3695:
	.blkb 3
	.area idata
	.byte 45,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3693:
	.blkb 3
	.area idata
	.byte 45,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3691:
	.blkb 3
	.area idata
	.byte 45,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3689:
	.blkb 3
	.area idata
	.byte 45,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3687:
	.blkb 3
	.area idata
	.byte 45,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3685:
	.blkb 3
	.area idata
	.byte 45,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3683:
	.blkb 3
	.area idata
	.byte 45,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3682:
	.blkb 18
	.area idata
	.byte 'a,'c,51,95,'d,'i,'a,'l,'n,'o,'r,'m,32,40,'d,'B
	.byte 41,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3617:
	.blkb 5
	.area idata
	.byte 48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3614:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'s,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3549:
	.blkb 8
	.area idata
	.byte 45,54,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3547:
	.blkb 8
	.area idata
	.byte 45,52,46,53,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3545:
	.blkb 8
	.area idata
	.byte 45,51,46,48,32,'d,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3544:
	.blkb 9
	.area idata
	.byte 'a,'c,51,95,'c,'l,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3480:
	.blkb 14
	.area idata
	.byte 'N,'o,'t,32,'S,'p,'e,'c,'i,'f,'i,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3477:
	.blkb 4
	.area idata
	.byte 54,52,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3475:
	.blkb 4
	.area idata
	.byte 53,55,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3473:
	.blkb 4
	.area idata
	.byte 53,49,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3471:
	.blkb 4
	.area idata
	.byte 52,52,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3469:
	.blkb 4
	.area idata
	.byte 51,56,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3467:
	.blkb 4
	.area idata
	.byte 51,50,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3465:
	.blkb 4
	.area idata
	.byte 50,53,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3463:
	.blkb 4
	.area idata
	.byte 50,50,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3461:
	.blkb 4
	.area idata
	.byte 49,57,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3459:
	.blkb 4
	.area idata
	.byte 49,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3457:
	.blkb 4
	.area idata
	.byte 49,50,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3455:
	.blkb 4
	.area idata
	.byte 49,49,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3453:
	.blkb 3
	.area idata
	.byte 57,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3451:
	.blkb 3
	.area idata
	.byte 56,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3449:
	.blkb 3
	.area idata
	.byte 54,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3447:
	.blkb 3
	.area idata
	.byte 53,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3445:
	.blkb 3
	.area idata
	.byte 52,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3443:
	.blkb 3
	.area idata
	.byte 52,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3441:
	.blkb 3
	.area idata
	.byte 51,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3440:
	.blkb 20
	.area idata
	.byte 'a,'c,51,95,'d,'a,'t,'a,'r,'a,'t,'e,32,40,'k,'b
	.byte 'p,'s,41,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3376:
	.blkb 3
	.area idata
	.byte 'O,'N,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3374:
	.blkb 4
	.area idata
	.byte 'O,'F,'F,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3373:
	.blkb 10
	.area idata
	.byte 'a,'c,51,95,'L,'F,'E,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3309:
	.blkb 4
	.area idata
	.byte 51,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3307:
	.blkb 4
	.area idata
	.byte 50,47,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3305:
	.blkb 4
	.area idata
	.byte 51,47,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3303:
	.blkb 4
	.area idata
	.byte 50,47,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3301:
	.blkb 4
	.area idata
	.byte 51,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3299:
	.blkb 4
	.area idata
	.byte 50,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3297:
	.blkb 4
	.area idata
	.byte 49,47,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3295:
	.blkb 10
	.area idata
	.byte 'a,'c,51,95,'a,'c,'m,'o,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3279:
	.blkb 8
	.area idata
	.byte 'C,'h,'a,'n,'n,'e,'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3245:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3243:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3241:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3239:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3237:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3235:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3232:
	.blkb 2
	.area idata
	.byte 32,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3165:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3142:
	.blkb 6
	.area idata
	.byte 'P,'G,'M,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3119:
	.blkb 8
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3096:
	.blkb 11
	.area idata
	.byte 'D,'o,'l,'b,'y,32,'A,'C,45,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3073:
	.blkb 9
	.area idata
	.byte 'M,'e,'t,'a,'d,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3050:
	.blkb 9
	.area idata
	.byte 'R,'a,'w,32,'D,'a,'t,'a,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L3014:
	.blkb 12
	.area idata
	.byte 'R,'e,'v,'i,'s,'i,'o,'n,32,'i,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2970:
	.blkb 6
	.area idata
	.byte 51,48,32,'H,'z,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2968:
	.blkb 9
	.area idata
	.byte 50,57,46,57,55,32,'H,'z,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2966:
	.blkb 6
	.area idata
	.byte 50,53,32,'H,'z,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2964:
	.blkb 6
	.area idata
	.byte 50,52,32,'H,'z,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2962:
	.blkb 9
	.area idata
	.byte 50,51,46,57,56,32,'H,'z,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2960:
	.blkb 9
	.area idata
	.byte 'R,'e,'s,'e,'r,'v,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2959:
	.blkb 11
	.area idata
	.byte 'F,'r,'a,'m,'e,32,'R,'a,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2925:
	.blkb 11
	.area idata
	.byte 55,46,49,32,'S,'c,'r,'e,'e,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2923:
	.blkb 4
	.area idata
	.byte 55,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2921:
	.blkb 4
	.area idata
	.byte 52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2919:
	.blkb 6
	.area idata
	.byte 50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2917:
	.blkb 4
	.area idata
	.byte 50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2915:
	.blkb 2
	.area idata
	.byte 52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2913:
	.blkb 4
	.area idata
	.byte 54,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2911:
	.blkb 6
	.area idata
	.byte 50,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2909:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2907:
	.blkb 4
	.area idata
	.byte 51,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2905:
	.blkb 6
	.area idata
	.byte 52,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2903:
	.blkb 4
	.area idata
	.byte 52,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2901:
	.blkb 4
	.area idata
	.byte 53,46,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2899:
	.blkb 4
	.area idata
	.byte 56,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2897:
	.blkb 6
	.area idata
	.byte 50,43,54,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2895:
	.blkb 8
	.area idata
	.byte 50,'x,50,43,52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2893:
	.blkb 8
	.area idata
	.byte 51,'x,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2891:
	.blkb 4
	.area idata
	.byte 52,'x,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2889:
	.blkb 6
	.area idata
	.byte 52,43,52,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2887:
	.blkb 8
	.area idata
	.byte 52,43,50,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2885:
	.blkb 6
	.area idata
	.byte 52,43,50,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2883:
	.blkb 4
	.area idata
	.byte 52,43,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2881:
	.blkb 8
	.area idata
	.byte 53,46,49,43,50,'x,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2879:
	.blkb 6
	.area idata
	.byte 53,46,49,43,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2878:
	.blkb 14
	.area idata
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2866:
	.blkb 23
	.area idata
	.byte 'E,'E,'P,'P,32,32,45,45,45,45,32,32,45,45,45,45
	.byte 32,32,45,45,45,45,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2843:
	.blkb 15
	.area idata
	.byte 'E,'m,'b,'e,'d,'d,'e,'d,32,'A,'u,'d,'i,'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2807:
	.blkb 17
	.area idata
	.byte 'V,'A,'N,'C,32,'L,'i,'n,'e,32,'N,'u,'m,'b,'e,'r
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2773:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,50,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2771:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,57,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2769:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2767:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2765:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2763:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2761:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2759:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2757:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2755:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2753:
	.blkb 8
	.area idata
	.byte 'L,'i,'n,'e,32,49,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2751:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,57,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2749:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,56,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2747:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,55,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2745:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,54,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2743:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2741:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2739:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,51,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2737:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2735:
	.blkb 7
	.area idata
	.byte 'L,'i,'n,'e,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2733:
	.blkb 13
	.area idata
	.byte 'N,'o,'t,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2732:
	.blkb 14
	.area idata
	.byte 'V,'A,'N,'C,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2686:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2649:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'A,'C,51
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2644:
	.blkb 15
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'D,'o,'l,'b,'y,32,'E,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2639:
	.blkb 11
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,45,'P,'C,'M,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2637:
	.blkb 21
	.area idata
	.byte 'E,'x,'t,'e,'r,'n,'a,'l,32,'A,'E,'S,32,'I,'n,'p
	.byte 'u,'t,32,49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2600:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2595:
	.blkb 11
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,54,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2590:
	.blkb 14
	.area idata
	.byte 'H,'D,32,55,50,48,'p,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2581:
	.blkb 15
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,57,46,57,52,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2576:
	.blkb 12
	.area idata
	.byte 'H,'D,32,49,48,56,48,'i,47,53,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2571:
	.blkb 7
	.area idata
	.byte 'S,'D,32,54,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2566:
	.blkb 7
	.area idata
	.byte 'S,'D,32,53,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2564:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2563:
	.blkb 4
	.area idata
	.byte 'S,'D,'I,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2540:
	.blkb 5
	.area idata
	.byte 'N,'a,'m,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2528:
	.blkb 50
	.area idata
	.byte 'M,'D,45,'S,'D,'I,32,'E,'m,'b,'e,'d,'d,'e,'d,32
	.byte 'A,'u,'d,'i,'o,32,'P,'r,'o,'c,'e,'s,'s,'o,'r,32
	.byte 'w,47,32,'V,'A,'N,'C,32,'D,'e,'t,'e,'c,'t,'i,'o
	.byte 'n,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2505:
	.blkb 13
	.area idata
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2490:
	.blkb 5
	.area idata
	.byte 49,46,48,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2467:
	.blkb 8
	.area idata
	.byte 'P,'r,'o,'d,'u,'c,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2455:
	.blkb 7
	.area idata
	.byte 'M,54,50,48,53,'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2432:
	.blkb 9
	.area idata
	.byte 'S,'u,'p,'p,'l,'i,'e,'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2420:
	.blkb 18
	.area idata
	.byte 'W,'a,'r,'d,45,'B,'e,'c,'k,32,'S,'y,'s,'t,'e,'m
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2397:
	.blkb 8
	.area idata
	.byte 'W,'e,'b,'s,'i,'t,'e,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
L2385:
	.blkb 18
	.area idata
	.byte 'w,'w,'w,46,'w,'a,'r,'d,45,'b,'e,'c,'k,46,'c,'o
	.byte 'm,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\array\Dashboard1.c
; }
; /******************************************************************************/
; 
; 							
