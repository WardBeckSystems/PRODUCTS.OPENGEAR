	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
	.area lit(rom, con, rel)
_MenuName_Message::
	.byte 0,0
	.byte 0,10
	.byte 'C,'a
	.byte 'r,'d
	.byte 32,'I
	.byte 'n,'f
	.byte 'o,0
	.dbsym e MenuName_Message _MenuName_Message A[14:14]kc
_MenuName1_Message::
	.byte 0,1
	.byte 0,14
	.byte 'C,'a
	.byte 'r,'d
	.byte 32,'S
	.byte 'e,'t
	.byte 't,'i
	.byte 'n,'g
	.byte 's,0
	.dbsym e MenuName1_Message _MenuName1_Message A[18:18]kc
_MenuName0_Message::
	.byte 0,0
	.byte 1,12
	.byte 'C,'a
	.byte 'r,'d
	.byte 32,'S
	.byte 't,'a
	.byte 't,'u
	.byte 's,0
	.dbsym e MenuName0_Message _MenuName0_Message A[16:16]kc
_Menu1OID_Message::
	.byte 0,0
	.byte 1,2
	.byte 2,1
	.byte 2,2
	.dbsym e Menu1OID_Message _Menu1OID_Message A[8:8]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 0,4
	.byte 3,2
	.byte 3,4
	.byte 3,5
	.byte 3,1
	.dbsym e Menu2OID_Message _Menu2OID_Message A[12:12]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,3
	.byte 3,2
	.byte 3,4
	.byte 3,5
	.dbsym e Menu3OID_Message _Menu3OID_Message A[10:10]kc
_MenuSet_Message::
	.byte 0,0
	.byte 0,7
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0
	.dbsym e MenuSet_Message _MenuSet_Message A[11:11]kc
_MenuSet1_Message::
	.byte 0,1
	.byte 0,8
	.byte 'C,'o
	.byte 'n,'t
	.byte 'r,'o
	.byte 'l,0
	.dbsym e MenuSet1_Message _MenuSet1_Message A[12:12]kc
_ParamOIDS_Message::
	.byte 0,0
	.byte 0,12
	.byte 1,5
	.byte 1,7
	.byte 1,11
	.byte 1,2
	.byte 2,1
	.byte 2,2
	.byte 3,1
	.byte 3,2
	.byte 3,4
	.byte 3,5
	.byte 3,6
	.byte 1,4
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[28:28]kc
_ParamName_Message::
	.byte 0,1
	.byte 7,34
	.byte 'D,'i
	.byte 'g,'i
	.byte 't,'a
	.byte 'l,32
	.byte 't,'o
	.byte 32,'A
	.byte 'n,'a
	.byte 'l,'o
	.byte 'g,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'C,'o
	.byte 'n,'v
	.byte 'e,'r
	.byte 't,'e
	.byte 'r,0
	.dbsym e ParamName_Message _ParamName_Message A[38:38]kc
_ParamManuName_Message::
	.byte 0,1
	.byte 2,15
	.byte 'C,'o
	.byte 'b,'a
	.byte 'l,'t
	.byte 32,'D
	.byte 'i,'g
	.byte 'i,'t
	.byte 'a,'l
	.byte 0
	.dbsym e ParamManuName_Message _ParamManuName_Message A[19:19]kc
_Menu0OID_Message::
	.byte 0,0
	.byte 0,4
	.byte 1,5
	.byte 1,7
	.byte 1,2
	.byte 1,11
	.dbsym e Menu0OID_Message _Menu0OID_Message A[12:12]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,5
	.byte 57,50
	.byte 54,50
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[9:9]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,52
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e ParamSoftwareRev_Message _ParamSoftwareRev_Message A[9:9]c
	.area lit(rom, con, rel)
_ParamWebsite_Message::
	.byte 0,1
	.byte 4,18
	.byte 'w,'w
	.byte 'w,46
	.byte 'w,'a
	.byte 'r,'d
	.byte 45,'b
	.byte 'e,'c
	.byte 'k,46
	.byte 'c,'o
	.byte 'm,0
	.dbsym e ParamWebsite_Message _ParamWebsite_Message A[22:22]kc
_ParameterWebsite_Message::
	.byte 0,1
	.byte 4,17
	.byte 0,7
	.byte 1,0
	.byte 0,7
	.byte 8,'W
	.byte 'e,'b
	.byte 's,'i
	.byte 't,'e
	.byte 0,0
	.byte 0
	.dbsym e ParameterWebsite_Message _ParameterWebsite_Message A[21:21]kc
_ParameterProduct_Message::
	.byte 0,1
	.byte 5,17
	.byte 0,7
	.byte 1,0
	.byte 0,7
	.byte 8,'P
	.byte 'r,'o
	.byte 'd,'u
	.byte 'c,'t
	.byte 0,0
	.byte 0
	.dbsym e ParameterProduct_Message _ParameterProduct_Message A[21:21]kc
_ParameterName_Message::
	.byte 0,1
	.byte 7,14
	.byte 0,7
	.byte 1,0
	.byte 0,7
	.byte 5,'N
	.byte 'a,'m
	.byte 'e,0
	.byte 0,0
	.dbsym e ParameterName_Message _ParameterName_Message A[18:18]kc
_ParameterManu_Message::
	.byte 0,1
	.byte 2,21
	.byte 0,7
	.byte 1,0
	.byte 0,1
	.byte 9,'S
	.byte 'u,'p
	.byte 'p,'l
	.byte 'i,'e
	.byte 'r,0
	.byte 0,0
	.dbsym e ParameterManu_Message _ParameterManu_Message A[22:22]kc
_ParameterSoftware_Message::
	.byte 0,1
	.byte 11,22
	.byte 0,7
	.byte 1,0
	.byte 0,7
	.byte 13,'S
	.byte 'o,'f
	.byte 't,'w
	.byte 'a,'r
	.byte 'e,32
	.byte 'R,'e
	.byte 'v,0
	.byte 0,0
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]kc
_Parameter21_Message::
	.byte 0,2
	.byte 1,96
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'C
	.byte 'a,'r
	.byte 'd,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 'L,4
	.byte 0,0
	.byte 17,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 1,2
	.byte 13,'N
	.byte 'o,32
	.byte 'S,'D
	.byte 'I,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,0
	.byte 2,2
	.byte 19,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 3,1
	.byte 14,'A
	.byte 'E,'S
	.byte 50,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter21_Message _Parameter21_Message A[101:101]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
	.area lit(rom, con, rel)
_Parameter22_Message::
	.byte 0,2
	.byte 2,42
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 10,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,2
	.byte 23,2
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 7,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.dbsym e Parameter22_Message _Parameter22_Message A[46:46]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e aes2_lock _aes2_lock c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e paes2_lock _paes2_lock c
	.area lit(rom, con, rel)
_Parameter31_Message::
	.byte 0,3
	.byte 1,23
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 9,'S
	.byte 'e,'t
	.byte 't,'i
	.byte 'n,'g
	.byte 's,0
	.byte 2,9
	.byte 1,0
	.byte 0,5
	.byte 'S,'a
	.byte 'v,'e
	.byte 0
	.dbsym e Parameter31_Message _Parameter31_Message A[31:31]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e save_settings _save_settings c
	.area lit(rom, con, rel)
_Parameter32_Message::
	.byte 0,3
	.byte 2,36
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 3,'E
	.byte 'Q,0
	.byte 2,24
	.byte 2,0
	.byte 0,9
	.byte 'D,'i
	.byte 's,'a
	.byte 'b,'l
	.byte 'e,'d
	.byte 0,0
	.byte 1,8
	.byte 'E,'n
	.byte 'a,'b
	.byte 'l,'e
	.byte 'd,0
	.dbsym e Parameter32_Message _Parameter32_Message A[40:40]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e eq2_active _eq2_active c
_peq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e peq1_active _peq1_active c
_peq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e peq2_active _peq2_active c
	.area lit(rom, con, rel)
_Parameter34_Message::
	.byte 0,3
	.byte 4,'J
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 20,'A
	.byte 'n,'a
	.byte 'l,'o
	.byte 'g,32
	.byte 'O,'u
	.byte 't,'p
	.byte 'u,'t
	.byte 32,'L
	.byte 'e,'v
	.byte 'e,'l
	.byte 0,2
	.byte 45,4
	.byte 0,0
	.byte 5,'M
	.byte 'u,'t
	.byte 'e,0
	.byte 0,1
	.byte 9,45
	.byte 50,48
	.byte 32,'d
	.byte 'B,'F
	.byte 'S,0
	.byte 0,2
	.byte 9,45
	.byte 49,56
	.byte 32,'d
	.byte 'B,'F
	.byte 'S,0
	.byte 0,3
	.byte 9,45
	.byte 49,50
	.byte 32,'d
	.byte 'B,'F
	.byte 'S,0
	.dbsym e Parameter34_Message _Parameter34_Message A[78:78]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_calibration::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e calibration _calibration c
_pcalibration::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbsym e pcalibration _pcalibration c
	.area lit(rom, con, rel)
_Parameter35_Message::
	.byte 0,3
	.byte 5,48
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 15,'T
	.byte 'o,'n
	.byte 'e,32
	.byte 'G,'e
	.byte 'n,'e
	.byte 'r,'a
	.byte 't,'o
	.byte 'r,0
	.byte 2,24
	.byte 2,0
	.byte 0,9
	.byte 'D,'i
	.byte 's,'a
	.byte 'b,'l
	.byte 'e,'d
	.byte 0,0
	.byte 1,8
	.byte 'E,'n
	.byte 'a,'b
	.byte 'l,'e
	.byte 'd,0
	.dbsym e Parameter35_Message _Parameter35_Message A[52:52]kc
_Parameter36_Message::
	.byte 0,3
	.byte 6,25
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 10,'A
	.byte 'D,32
	.byte 'R,'e
	.byte 's,'u
	.byte 'l,'t
	.byte 0,1
	.byte 6,0
	.byte 0,3
	.byte 255,0
	.byte 1
	.dbsym e Parameter36_Message _Parameter36_Message A[29:29]kc
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 172
; // Dashboard.c
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; unsigned char dashboard_enabled = YES;
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; MultiFrameMessage Parameter21, Parameter22;
; MultiFrameMessage Parameter31, Parameter32, Parameter34, Parameter35, Parameter36;
; MultiFrameMessage Parameter24;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
; MultiFrameMessage MenuName, MenuName0, MenuName1;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 2, 0x02, 0x01, 0x02, 0x02};
; #ifdef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 0x03, 2, 0x03, 0x04, 0x03, 0x05, 0x03, 0x01, 3,6}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 2, 0x03, 0x04, 0x03, 0x05, 3,6}; 
; #endif
; #ifndef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 2, 0x03, 0x04, 0x03, 0x05, 0x03, 0x01,}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 3, 0x03, 2, 0x03, 0x04, 0x03, 0x05,}; 
; #endif
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 12, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
; 							0x01, 0x02, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 2,
; 	 					    0x03, 0x04, 0x03, 0x05, 3,6, 0x01, 0x04}; 
; 
; const char ParamName_Message[] = {0x00, 0x01, 0x07, 34, 
; 	 					 chD, chi, chg, chi, cht, cha, chl, SPACE, 
; 						 cht, cho, SPACE, chA, chn, cha, chl, cho, chg, SPACE,
; 						 chA, chu, chd, chi, cho, SPACE,
; 						 chC, cho, chn, chv, che, chr, cht, che, chr, NULL};
; 
; #ifdef WARD_BECK
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO4, chA, NULL};
; #endif
; 
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chD, chA, chC, DASH, NO8, NO4, NO1, NO6, NULL};
; #endif
; 
; #ifdef COBALT
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, 
; 	 						   chi, chg, chi, cht, cha, chl, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 5, NO9, NO2, NO6, NO2, NULL};
; #endif
; 
; 
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; 
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; 							
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; 
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x07, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; 
; // Manufacturer Name
; const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
; 							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; // CARD STATUS
; const char Parameter21_Message[] = {0x00, 2, 1, 96, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 76, 4, 
; 							0x00, 0x00, 17, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chL, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x02, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							};
; 							
; unsigned char signal_status_change = NO;
; 
; // AES1 
; const char Parameter22_Message[] = {0x00, 2, 2, 42, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chE, chS, SPACE, chI, chn ,chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 23, 2, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL};
; 
; unsigned char aes1_lock = NO, aes2_lock = NO;
; unsigned char paes1_lock = NO, paes2_lock = NO;
; 
; 
; // SET AND SAVE 
; const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chS, che, cht, cht, chi, chn, chg, chs,
; 							NULL, CHOICE_CONSTRAINT, 9, 1, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL};
; 							
; unsigned char save_settings = NO;
; 
; // EQUALIZER1 
; const char Parameter32_Message[] = {0x00, 0x03, 2, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 3, chE, chQ, NULL, CHOICE_CONSTRAINT, 24,
; 							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
; 							chE, chn, cha, chb, chl, che, chd, NULL};
; 
; unsigned char eq1_active = NO, eq2_active = NO;
; unsigned char peq1_active = NO, peq2_active = NO;
; 
; // CALIBRATION
; const char Parameter34_Message[] = {0x00, 3, 4, 74, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 20, chA, chn, cha, chl, cho, chg, SPACE, chO, chu, cht, chp, chu, cht, SPACE,
; 							chL, che, chv, che, chl, NULL,
; 							CHOICE_CONSTRAINT, 45, 4, 
; 							0x00, 0x00, 5, chM, chu, cht, che, NULL, 
; 							0x00, 0x01, 9, DASH, NO2, NO0, SPACE, chd, chB, chF, chS, NULL, 
; 							0x00, 0x02, 9, DASH, NO1, NO8, SPACE, chd, chB, chF, chS, NULL, 
; 							0x00, 0x03, 9, DASH, NO1, NO2, SPACE, chd, chB, chF, chS, NULL};
; 
; unsigned char calibration = CAL_20DBFS;
; unsigned char pcalibration = CAL_20DBFS;
; 
; // TONE GENERATION 
; const char Parameter35_Message[] = {0x00, 3, 5, 48, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chT, cho, chn, che, SPACE, chG, che, chn, che, chr, cha, cht, cho, chr, NULL, 
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; unsigned char tone_generation;
; unsigned char ptone_generation;
; 
; // AD RESULT 
; const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};
; 
; 		
; 							
; /******************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 173
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X9
	xjmp L4
X9:
X0:
	.dbline 173
	.dbline 174
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L6
X1:
	.dbline 174
	.dbline 175
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 176
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 177
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 178
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 179
; 	   }
	xjmp L7
L6:
	.dbline 180
;  	else if (eq1_active != peq1_active){
	lds R2,_peq1_active
	lds R3,_eq1_active
	cp R3,R2
	breq L8
X2:
	.dbline 180
	.dbline 181
;  	   parameter_refresh = EQ1_ENABLE;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 182
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 183
; 	   peq1_active = eq1_active;
	mov R2,R3
	sts _peq1_active,R2
	.dbline 184
; 	   }
	xjmp L9
L8:
	.dbline 185
; 	else if (calibration != pcalibration){
	lds R2,_pcalibration
	lds R3,_calibration
	cp R3,R2
	breq L10
X3:
	.dbline 185
	.dbline 186
;  	   parameter_refresh = CALIBRATION;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 187
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 188
; 	   pcalibration = calibration;
	mov R2,R3
	sts _pcalibration,R2
	.dbline 189
; 	   }
	xjmp L11
L10:
	.dbline 190
; 	else if (tone_generation != ptone_generation){
	lds R2,_ptone_generation
	lds R3,_tone_generation
	cp R3,R2
	breq L12
X4:
	.dbline 190
	.dbline 191
;  	   parameter_refresh = TONE_GENERATION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 192
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 193
; 	   ptone_generation = tone_generation;
	mov R2,R3
	sts _ptone_generation,R2
	.dbline 194
; 	   }
	xjmp L13
L12:
	.dbline 195
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L14
X5:
	.dbline 195
	.dbline 196
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 197
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 198
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 199
; 	   }
	xjmp L15
L14:
	.dbline 201
; 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L16
X6:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L16
X7:
	.dbline 201
	.dbline 202
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,4
	brne L18
X8:
	.dbline 203
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L19
L18:
	.dbline 205
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L19:
	.dbline 206
; 	   }
L16:
L15:
L13:
L11:
L9:
L7:
	.dbline 207
;  	}
L4:
	.dbline -2
L3:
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
	.dbline 214
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 217
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 218
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 219
;    MenuSet.CRC = getMessageCrc(MenuSet_Message, MenuSet.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuSet
	lds R19,_MenuSet+1
	ldi R16,<_MenuSet_Message
	ldi R17,>_MenuSet_Message
	xcall _getMessageCrc
	sts _MenuSet+2+1,R17
	sts _MenuSet+2,R16
	.dbline 221
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 222
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 223
;    MenuName.CRC = getMessageCrc(MenuName_Message, MenuName.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuName
	lds R19,_MenuName+1
	ldi R16,<_MenuName_Message
	ldi R17,>_MenuName_Message
	xcall _getMessageCrc
	sts _MenuName+2+1,R17
	sts _MenuName+2,R16
	.dbline 225
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 226
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 227
;    MenuName0.CRC = getMessageCrc(MenuName0_Message, MenuName0.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuName0
	lds R19,_MenuName0+1
	ldi R16,<_MenuName0_Message
	ldi R17,>_MenuName0_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuName0+2+1,R11
	sts _MenuName0+2,R10
	.dbline 229
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 230
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 231
;    MenuName1.CRC = getMessageCrc(MenuName1_Message, MenuName1.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuName1
	lds R19,_MenuName1+1
	ldi R16,<_MenuName1_Message
	ldi R17,>_MenuName1_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuName1+2+1,R11
	sts _MenuName1+2,R10
	.dbline 233
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 234
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 235
;    MenuSet1.CRC = getMessageCrc(MenuSet1_Message, MenuSet1.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuSet1
	lds R19,_MenuSet1+1
	ldi R16,<_MenuSet1_Message
	ldi R17,>_MenuSet1_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuSet1+2+1,R11
	sts _MenuSet1+2,R10
	.dbline 237
; 
;    temp = sizeof(Menu0OID_Message);
	.dbline 238
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 239
;    Menu0OID.CRC = getMessageCrc(Menu0OID_Message, Menu0OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu0OID
	lds R19,_Menu0OID+1
	ldi R16,<_Menu0OID_Message
	ldi R17,>_Menu0OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu0OID+2+1,R11
	sts _Menu0OID+2,R10
	.dbline 241
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,8
	.dbline 242
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 243
;    Menu1OID.CRC = getMessageCrc(Menu1OID_Message, Menu1OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu1OID
	lds R19,_Menu1OID+1
	ldi R16,<_Menu1OID_Message
	ldi R17,>_Menu1OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu1OID+2+1,R11
	sts _Menu1OID+2,R10
	.dbline 245
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,12
	.dbline 246
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 247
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
	.dbline 249
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,10
	.dbline 250
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 251
;    Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu3OID
	lds R19,_Menu3OID+1
	ldi R16,<_Menu3OID_Message
	ldi R17,>_Menu3OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu3OID+2+1,R11
	sts _Menu3OID+2,R10
	.dbline 253
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,28
	.dbline 254
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 255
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
	.dbline 257
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,101
	.dbline 258
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 259
;    Parameter21.CRC = getMessageCrc(Parameter21_Message, Parameter21.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter21
	lds R19,_Parameter21+1
	ldi R16,<_Parameter21_Message
	ldi R17,>_Parameter21_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter21+2+1,R11
	sts _Parameter21+2,R10
	.dbline 261
; 
;    temp = sizeof(Parameter22_Message);
	ldi R20,46
	.dbline 262
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 263
;    Parameter22.CRC = getMessageCrc(Parameter22_Message, Parameter22.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter22
	lds R19,_Parameter22+1
	ldi R16,<_Parameter22_Message
	ldi R17,>_Parameter22_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter22+2+1,R11
	sts _Parameter22+2,R10
	.dbline 265
; 
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 266
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 267
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31
	lds R19,_Parameter31+1
	ldi R16,<_Parameter31_Message
	ldi R17,>_Parameter31_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31+2+1,R11
	sts _Parameter31+2,R10
	.dbline 269
; 
;    temp = sizeof(Parameter32_Message);
	ldi R20,40
	.dbline 270
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 271
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter32
	lds R19,_Parameter32+1
	ldi R16,<_Parameter32_Message
	ldi R17,>_Parameter32_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter32+2+1,R11
	sts _Parameter32+2,R10
	.dbline 273
; 
;    temp = sizeof(Parameter34_Message);
	ldi R20,78
	.dbline 274
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 275
;    Parameter34.CRC = getMessageCrc(Parameter34_Message, Parameter34.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter34
	lds R19,_Parameter34+1
	ldi R16,<_Parameter34_Message
	ldi R17,>_Parameter34_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter34+2+1,R11
	sts _Parameter34+2,R10
	.dbline 277
; 
;    temp = sizeof(Parameter35_Message);
	ldi R20,52
	.dbline 278
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 279
;    Parameter35.CRC = getMessageCrc(Parameter35_Message, Parameter35.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter35
	lds R19,_Parameter35+1
	ldi R16,<_Parameter35_Message
	ldi R17,>_Parameter35_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter35+2+1,R11
	sts _Parameter35+2,R10
	.dbline 281
; 
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 282
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 283
;    Parameter36.CRC = getMessageCrc(Parameter36_Message, Parameter36.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter36
	lds R19,_Parameter36+1
	ldi R16,<_Parameter36_Message
	ldi R17,>_Parameter36_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter36+2+1,R11
	sts _Parameter36+2,R10
	.dbline 285
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 286
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 287
;    ParameterProduct.CRC = getMessageCrc(ParameterProduct_Message, ParameterProduct.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterProduct
	lds R19,_ParameterProduct+1
	ldi R16,<_ParameterProduct_Message
	ldi R17,>_ParameterProduct_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParameterProduct+2+1,R11
	sts _ParameterProduct+2,R10
	.dbline 289
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 290
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 291
;    ParameterName.CRC = getMessageCrc(ParameterName_Message, ParameterName.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterName
	lds R19,_ParameterName+1
	ldi R16,<_ParameterName_Message
	ldi R17,>_ParameterName_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParameterName+2+1,R11
	sts _ParameterName+2,R10
	.dbline 293
;    
;    WDR();
	wdr
	.dbline 295
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 296
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 297
;    ParamWebsite.CRC = getMessageCrc(ParamWebsite_Message, ParamWebsite.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamWebsite
	lds R19,_ParamWebsite+1
	ldi R16,<_ParamWebsite_Message
	ldi R17,>_ParamWebsite_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamWebsite+2+1,R11
	sts _ParamWebsite+2,R10
	.dbline 299
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 300
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 301
;    ParameterWebsite.CRC = getMessageCrc(ParameterWebsite_Message, ParameterWebsite.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterWebsite
	lds R19,_ParameterWebsite+1
	ldi R16,<_ParameterWebsite_Message
	ldi R17,>_ParameterWebsite_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParameterWebsite+2+1,R11
	sts _ParameterWebsite+2,R10
	.dbline 303
;    
;    WDR();
	wdr
	.dbline 305
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,38
	.dbline 306
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 307
;    ParamName.CRC = getMessageCrc(ParamName_Message, ParamName.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamName
	lds R19,_ParamName+1
	ldi R16,<_ParamName_Message
	ldi R17,>_ParamName_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamName+2+1,R11
	sts _ParamName+2,R10
	.dbline 309
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 310
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 311
;    ParameterSoftware.CRC = getMessageCrc(ParameterSoftware_Message, ParameterSoftware.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterSoftware
	lds R19,_ParameterSoftware+1
	ldi R16,<_ParameterSoftware_Message
	ldi R17,>_ParameterSoftware_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParameterSoftware+2+1,R11
	sts _ParameterSoftware+2,R10
	.dbline 313
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 314
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 315
;    ParameterManu.CRC = getMessageCrc(ParameterManu_Message, ParameterManu.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterManu
	lds R19,_ParameterManu+1
	ldi R16,<_ParameterManu_Message
	ldi R17,>_ParameterManu_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParameterManu+2+1,R11
	sts _ParameterManu+2,R10
	.dbline 317
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,9
	.dbline 318
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 319
;    ParamProductName.CRC = getMessageCrc(ParamProductName_Message, ParamProductName.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamProductName
	lds R19,_ParamProductName+1
	ldi R16,<_ParamProductName_Message
	ldi R17,>_ParamProductName_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamProductName+2+1,R11
	sts _ParamProductName+2,R10
	.dbline 321
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,19
	.dbline 322
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 323
;    ParamManuName.CRC = getMessageCrc(ParamManuName_Message, ParamManuName.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamManuName
	lds R19,_ParamManuName+1
	ldi R16,<_ParamManuName_Message
	ldi R17,>_ParamManuName_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamManuName+2+1,R11
	sts _ParamManuName+2,R10
	.dbline 325
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 326
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 327
;    ParamSoftwareRev.CRC = getMessageCrc1(ParamSoftwareRev_Message, ParamSoftwareRev.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamSoftwareRev
	lds R19,_ParamSoftwareRev+1
	ldi R16,<_ParamSoftwareRev_Message
	ldi R17,>_ParamSoftwareRev_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _ParamSoftwareRev+2+1,R11
	sts _ParamSoftwareRev+2,R10
	.dbline -2
L20:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 332
;  	   
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 333
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X27
	xjmp L49
X27:
X10:
	.dbline 333
	.dbline 334
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 335
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L51
X11:
	lds R2,_start_parameter_dump
	tst R2
	brne L51
X12:
	.dbline 335
	.dbline 337
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 338
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 340
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 341
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 342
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
	.dbline 344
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
	.dbline 347
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 348
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 349
; 	   	  }
	xjmp L50
L51:
	.dbline 350
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X28
	xjmp L54
X28:
X13:
	.dbline 350
	.dbline 351
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 353
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 354
; 			COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 356
; 	   	  
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X29
	xjmp L56
X29:
X14:
	.dbline 356
	.dbline 357
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 359
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 360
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
	.dbline 362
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
	.dbline 363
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
	.dbline 365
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
	.dbline 367
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L65
X15:
	.dbline 367
	.dbline 368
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
	.dbline 369
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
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
	.dbline 370
; 			   	  }
	xjmp L57
L65:
	.dbline 371
; 			   else{
	.dbline 372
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
	.dbline 373
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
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
	.dbline 374
; 			   	  }
	.dbline 375
; 			   }
	xjmp L57
L56:
	.dbline 376
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X30
	xjmp L75
X30:
X16:
	.dbline 376
	.dbline 377
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 378
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 379
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 380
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
	.dbline 382
; 		 		 // OID for which the value will be provided
; 		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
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
	.dbline 383
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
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
	.dbline 385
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
	.dbline 387
; 		 		 // value
; 				 if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L84
X17:
	.dbline 387
	.dbline 388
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
	.dbline 389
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
	.dbline 390
; 			   	 	}
	xjmp L85
L84:
	.dbline 391
; 				 else{
	.dbline 392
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
	.dbline 393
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
	.dbline 394
; 			   	 	}
L85:
	.dbline 395
; 			     }
L75:
L57:
	.dbline 396
; 			if (parameter_refresh == TONE_GENERATION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X31
	xjmp L94
X31:
X18:
	.dbline 396
	.dbline 397
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 399
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 400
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
	.dbline 402
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 403
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 5;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,5
	std z+0,R24
	.dbline 405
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
	.dbline 407
; 		 	   // value
; 		 	   if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L103
X19:
	.dbline 407
	.dbline 408
; 		   	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 409
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 410
; 			   	  }
	xjmp L104
L103:
	.dbline 411
; 			   else{
	.dbline 412
; 			      tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 413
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
	.dbline 414
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 415
; 			   	  }
L104:
	.dbline 416
; 			   }
L94:
	.dbline 417
; 			if (parameter_refresh == CALIBRATION){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X32
	xjmp L113
X32:
X20:
	.dbline 417
	.dbline 418
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 420
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 421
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
	.dbline 423
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 424
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 4;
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
	.dbline 426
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
	.dbline 428
; 		 	   // value
; 		 	   if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L122
X21:
	.dbline 428
	.dbline 429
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
	.dbline 430
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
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
	.dbline 431
; 			   	  }
	xjmp L114
L122:
	.dbline 432
; 			   else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L128
X22:
	.dbline 432
	.dbline 433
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
	.dbline 434
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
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
	.dbline 435
; 			   	  }
	xjmp L114
L128:
	.dbline 436
; 			   else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L134
X23:
	.dbline 436
	.dbline 437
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
	.dbline 438
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT2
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
	.dbline 439
; 			   	  }
	xjmp L114
L134:
	.dbline 440
; 			   else{  
	.dbline 441
; 			      calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 442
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
	.dbline 443
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // OUTPUT1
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
	.dbline 444
; 			   	  }
	.dbline 445
; 			   }
	xjmp L114
L113:
	.dbline 446
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X33
	xjmp L144
X33:
X24:
	.dbline 446
	.dbline 447
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 448
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 449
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
	.dbline 451
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 452
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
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
	.dbline 454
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
	.dbline 456
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L153
X25:
	.dbline 456
	.dbline 457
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
	.dbline 458
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 459
; 			   	  }
	xjmp L154
L153:
	.dbline 460
; 			   else{
	.dbline 461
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
	.dbline 462
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 463
; 			   	  }
L154:
	.dbline 464
; 			   }
L144:
L114:
	.dbline 466
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 467
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 469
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
	.dbline 471
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 472
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 474
; 	   
; 	   		}
	xjmp L50
L54:
	.dbline 475
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L50
X26:
	.dbline 475
	.dbline 476
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 478
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 479
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 481
; 	   
; 			}
	.dbline 483
; 	   
; 	}
	xjmp L50
L49:
	.dbline 484
;  else{
	.dbline 485
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 486
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 487
; 	 }
L50:
	.dbline -2
L48:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L799:
	.word `L790
	.word `L166
	.word `L169
	.word `L175
	.word `L183
	.word `L166
	.word `L257
	.word `L478
	.word `L166
	.word `L166
	.word `L166
	.word `L166
	.word `L166
	.word `L714
	.word `L724
	.word `L748
	.word `L768
	.word `L166
	.word `L166
	.word `L792
	.word `L794
	.word `L796
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 491
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 492
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 493
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X141
	xjmp L166
X141:
X34:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X142
	xjmp L166
X142:
X35:
	ldi R24,<L799
	ldi R25,>L799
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
X36:
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
	.dbline 493
L169:
	.dbline 496
;  	case CANMSG_GET_NUMPARAMS:
; 		 //parameter_dump_started = YES;
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 498
; 		 
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 499
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 500
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 503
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
	.dbline 505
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
	.dbline 506
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = 12;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,12
	std z+0,R24
	.dbline 508
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 510
; 		 
; 		 break;
	xjmp L167
L175:
	.dbline 512
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 513
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 515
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
	brne L176
X37:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L176
X38:
	.dbline 515
	.dbline 516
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
	.dbline 517
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 518
; 			}
	xjmp L167
L176:
	.dbline 519
; 		 else{
	.dbline 521
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 522
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 524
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
	.dbline 525
; 		 	 }
	.dbline 526
; 		 break;
	xjmp L167
L183:
	.dbline 528
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 529
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 530
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	brne L184
X39:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L184
X40:
	.dbline 530
	.dbline 531
; 		 	frame_count = MultiFrameMessageTransmission(Parameter21, Parameter21_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter21_Message
	ldi R19,>_Parameter21_Message
	ldi R24,<_Parameter21
	ldi R25,>_Parameter21
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 532
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 533
; 		 	}
	xjmp L167
L184:
	.dbline 534
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
	brne L190
X41:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L190
X42:
	.dbline 534
	.dbline 535
; 		 	frame_count = MultiFrameMessageTransmission(Parameter22, Parameter22_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22_Message
	ldi R19,>_Parameter22_Message
	ldi R24,<_Parameter22
	ldi R25,>_Parameter22
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 536
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 537
; 		 	}
	xjmp L167
L190:
	.dbline 538
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	brne L196
X43:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L196
X44:
	.dbline 538
	.dbline 539
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31_Message
	ldi R19,>_Parameter31_Message
	ldi R24,<_Parameter31
	ldi R25,>_Parameter31
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 540
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 541
; 		 	}
	xjmp L167
L196:
	.dbline 542
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
	brne L202
X45:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L202
X46:
	.dbline 542
	.dbline 543
; 		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter32_Message
	ldi R19,>_Parameter32_Message
	ldi R24,<_Parameter32
	ldi R25,>_Parameter32
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 544
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 545
; 		 	}
	xjmp L167
L202:
	.dbline 546
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
	brne L208
X47:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L208
X48:
	.dbline 546
	.dbline 547
; 		 	frame_count = MultiFrameMessageTransmission(Parameter34, Parameter34_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter34_Message
	ldi R19,>_Parameter34_Message
	ldi R24,<_Parameter34
	ldi R25,>_Parameter34
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 548
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 549
; 		 	}
	xjmp L167
L208:
	.dbline 550
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	brne L214
X49:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L214
X50:
	.dbline 550
	.dbline 551
; 		 	frame_count = MultiFrameMessageTransmission(Parameter35, Parameter35_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter35_Message
	ldi R19,>_Parameter35_Message
	ldi R24,<_Parameter35
	ldi R25,>_Parameter35
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 552
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 553
; 		 	}
	xjmp L167
L214:
	.dbline 554
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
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
	brne L220
X51:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L220
X52:
	.dbline 554
	.dbline 555
; 		 	frame_count = MultiFrameMessageTransmission(Parameter36, Parameter36_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter36_Message
	ldi R19,>_Parameter36_Message
	ldi R24,<_Parameter36
	ldi R25,>_Parameter36
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 556
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 557
; 		 	}
	xjmp L167
L220:
	.dbline 558
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	brne L226
X53:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L226
X54:
	.dbline 558
	.dbline 559
; 		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterProduct_Message
	ldi R19,>_ParameterProduct_Message
	ldi R24,<_ParameterProduct
	ldi R25,>_ParameterProduct
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 560
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 561
; 		 	}
	xjmp L167
L226:
	.dbline 562
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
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
	brne L232
X55:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L232
X56:
	.dbline 562
	.dbline 563
; 		 	frame_count = MultiFrameMessageTransmission(ParameterName, ParameterName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterName_Message
	ldi R19,>_ParameterName_Message
	ldi R24,<_ParameterName
	ldi R25,>_ParameterName
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 564
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 565
; 		 	}
	xjmp L167
L232:
	.dbline 566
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
	brne L238
X57:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L238
X58:
	.dbline 566
	.dbline 567
; 		 	frame_count = MultiFrameMessageTransmission(ParameterManu, ParameterManu_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterManu_Message
	ldi R19,>_ParameterManu_Message
	ldi R24,<_ParameterManu
	ldi R25,>_ParameterManu
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 568
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 569
; 		 	}
	xjmp L167
L238:
	.dbline 570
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
	brne L244
X59:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L244
X60:
	.dbline 570
	.dbline 571
; 		 	frame_count = MultiFrameMessageTransmission(ParameterWebsite, ParameterWebsite_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterWebsite_Message
	ldi R19,>_ParameterWebsite_Message
	ldi R24,<_ParameterWebsite
	ldi R25,>_ParameterWebsite
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 572
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 573
; 		 	}
	xjmp L167
L244:
	.dbline 574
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
	brne L250
X61:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L250
X62:
	.dbline 574
	.dbline 575
; 		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterSoftware_Message
	ldi R19,>_ParameterSoftware_Message
	ldi R24,<_ParameterSoftware
	ldi R25,>_ParameterSoftware
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 576
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 577
; 		 	}
	xjmp L167
L250:
	.dbline 578
; 		 else{
	.dbline 580
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 581
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 583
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
	.dbline 584
; 		 	 }
	.dbline 586
; 			 
; 		 break;
	xjmp L167
L257:
	.dbline 588
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 589
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 590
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
	breq X143
	xjmp L258
X143:
X63:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X144
	xjmp L258
X144:
X64:
	.dbline 590
	.dbline 591
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 592
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 593
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 595
; 		 	// OID for which the value will be provided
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
	.dbline 596
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 598
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 600
; 		 	// value
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L275
X65:
	.dbline 600
	.dbline 601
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
	.dbline 602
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
	.dbline 603
; 			   }
	xjmp L167
L275:
	.dbline 604
; 			else{
	.dbline 605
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
	.dbline 606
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
	.dbline 607
; 			   }
	.dbline 608
; 			}
	xjmp L167
L258:
	.dbline 609
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X145
	xjmp L285
X145:
X66:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X146
	xjmp L285
X146:
X67:
	.dbline 609
	.dbline 610
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 611
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 612
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 614
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 615
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 617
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
	.dbline 619
; 		 	// value
; 			if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L302
X68:
	.dbline 619
	.dbline 620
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
	.dbline 621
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
	.dbline 622
; 			   }
	xjmp L167
L302:
	.dbline 623
; 			else{
	.dbline 624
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
	.dbline 625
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
	.dbline 626
; 			   }
	.dbline 627
; 			}
	xjmp L167
L285:
	.dbline 629
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
	breq X147
	xjmp L312
X147:
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X148
	xjmp L312
X148:
X70:
	.dbline 629
	.dbline 630
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 631
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 632
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 634
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 635
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 637
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 639
; 		 	// value
; 		 	if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L329
X71:
	.dbline 639
	.dbline 640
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
	.dbline 641
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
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
	.dbline 642
; 			   }
	xjmp L167
L329:
	.dbline 643
; 			else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L335
X72:
	.dbline 643
	.dbline 644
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
	.dbline 645
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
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
	.dbline 646
; 			   }
	xjmp L167
L335:
	.dbline 647
; 			else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L341
X73:
	.dbline 647
	.dbline 648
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
	.dbline 649
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT2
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
	.dbline 650
; 			   }
	xjmp L167
L341:
	.dbline 651
; 			else{  
	.dbline 652
; 			   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 653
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
	.dbline 654
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // OUTPUT1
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
	.dbline 655
; 			   }
	.dbline 657
; 			
; 			}
	xjmp L167
L312:
	.dbline 658
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
	breq X149
	xjmp L351
X149:
X74:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X150
	xjmp L351
X150:
X75:
	.dbline 658
	.dbline 659
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 660
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 661
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 663
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 664
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 666
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 668
; 		 	// value
; 		 	if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L368
X76:
	.dbline 668
	.dbline 669
; 		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 670
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 671
; 			   }
	xjmp L167
L368:
	.dbline 672
; 			else{
	.dbline 673
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 674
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
	.dbline 675
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 676
; 			   }
	.dbline 677
; 			}
	xjmp L167
L351:
	.dbline 678
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
	breq X151
	xjmp L378
X151:
X77:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X152
	xjmp L378
X152:
X78:
	.dbline 678
	.dbline 679
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 680
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 681
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 683
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 684
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 686
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 688
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_upper
	std z+0,R2
	.dbline 689
; 			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower;  // ENABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_lower
	std z+0,R2
	.dbline 690
; 			}
	xjmp L167
L378:
	.dbline 692
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X153
	xjmp L399
X153:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X154
	xjmp L399
X154:
X80:
	.dbline 692
	.dbline 693
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 694
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 695
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 697
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 698
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 700
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 702
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L416
X81:
	.dbline 702
	.dbline 703
; 		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 704
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 705
; 			   }
	xjmp L167
L416:
	.dbline 706
; 			else{
	.dbline 707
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
	.dbline 708
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 709
; 			   }
	.dbline 710
; 			}
	xjmp L167
L399:
	.dbline 711
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X155
	xjmp L426
X155:
X82:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X156
	xjmp L426
X156:
X83:
	.dbline 711
	.dbline 712
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 713
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 714
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 716
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 717
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 719
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 721
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 723
; 			}
	xjmp L167
L426:
	.dbline 725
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
	brne L447
X84:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L447
X85:
	.dbline 725
	.dbline 726
; 		 	  frame_count = MultiFrameMessageTransmission(ParamProductName, ParamProductName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamProductName_Message
	ldi R19,>_ParamProductName_Message
	ldi R24,<_ParamProductName
	ldi R25,>_ParamProductName
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 727
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 728
; 		 	  }
	xjmp L167
L447:
	.dbline 729
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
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
	brne L453
X86:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L453
X87:
	.dbline 729
	.dbline 730
; 		 	  frame_count = MultiFrameMessageTransmission(ParamName, ParamName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamName_Message
	ldi R19,>_ParamName_Message
	ldi R24,<_ParamName
	ldi R25,>_ParamName
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 731
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 732
; 		 	  }
	xjmp L167
L453:
	.dbline 733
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
	brne L459
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L459
X89:
	.dbline 733
	.dbline 734
; 		 	  frame_count = MultiFrameMessageTransmission(ParamManuName, ParamManuName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamManuName_Message
	ldi R19,>_ParamManuName_Message
	ldi R24,<_ParamManuName
	ldi R25,>_ParamManuName
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 735
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 736
; 		 	  }
	xjmp L167
L459:
	.dbline 737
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
	brne L465
X90:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L465
X91:
	.dbline 737
	.dbline 738
; 		 	  frame_count = MultiFrameMessageTransmission(ParamWebsite, ParamWebsite_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamWebsite_Message
	ldi R19,>_ParamWebsite_Message
	ldi R24,<_ParamWebsite
	ldi R25,>_ParamWebsite
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 739
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 740
; 		 	  }
	xjmp L167
L465:
	.dbline 741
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
	brne L471
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L471
X93:
	.dbline 741
	.dbline 742
; 		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamSoftwareRev_Message
	ldi R19,>_ParamSoftwareRev_Message
	ldi R24,<_ParamSoftwareRev
	ldi R25,>_ParamSoftwareRev
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 743
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 744
; 		 	  }
	xjmp L167
L471:
	.dbline 745
; 		 else{
	.dbline 747
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 748
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 750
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
	.dbline 751
; 		 	 }
	.dbline 752
; 		 break;
	xjmp L167
L478:
	.dbline 754
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 755
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 756
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X157
	xjmp L479
X157:
X94:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X158
	xjmp L479
X158:
X95:
	.dbline 756
	.dbline 757
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 758
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 759
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 761
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 762
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 764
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
	.dbline 766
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
	.dbline 767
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
	.dbline 768
; 			}
	xjmp L167
L479:
	.dbline 769
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
	breq X159
	xjmp L504
X159:
X96:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X160
	xjmp L504
X160:
X97:
	.dbline 769
	.dbline 770
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 771
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 772
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 774
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 775
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 777
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 779
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X161
	xjmp L521
X161:
X98:
	.dbline 779
	.dbline 780
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L523
X99:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L523
X100:
	.dbline 780
	.dbline 781
; 		 	   calibration = DISABLED;
	clr R2
	sts _calibration,R2
	.dbline 782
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
	.dbline 783
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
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
	.dbline 784
; 			   }
	xjmp L167
L523:
	.dbline 785
; 			 else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L533
X101:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L533
X102:
	.dbline 785
	.dbline 786
; 			   calibration = CAL_20DBFS;
	ldi R24,1
	sts _calibration,R24
	.dbline 787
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
	.dbline 788
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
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
	.dbline 789
; 			   }
	xjmp L167
L533:
	.dbline 790
; 			 else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x02)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L543
X103:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L543
X104:
	.dbline 790
	.dbline 791
; 			   calibration = CAL_18DBFS;
	ldi R24,2
	sts _calibration,R24
	.dbline 792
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
	.dbline 793
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT2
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
	.dbline 794
; 			   }
	xjmp L167
L543:
	.dbline 795
; 			 else{
	.dbline 796
; 		 	   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 797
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
	.dbline 798
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // OUTPUT1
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
	.dbline 799
; 			   }
	.dbline 800
; 			 }
	xjmp L167
L521:
	.dbline 801
; 			else{
	.dbline 802
; 			  if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L557
X105:
	.dbline 802
	.dbline 803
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
	.dbline 804
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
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
	.dbline 805
; 			   }
	xjmp L167
L557:
	.dbline 806
; 			  else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L563
X106:
	.dbline 806
	.dbline 807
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
	.dbline 808
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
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
	.dbline 809
; 			   }
	xjmp L167
L563:
	.dbline 810
; 			  else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L569
X107:
	.dbline 810
	.dbline 811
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
	.dbline 812
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // OUTPUT2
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
	.dbline 813
; 			   }
	xjmp L167
L569:
	.dbline 814
; 			  else{  
	.dbline 815
; 			   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 816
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
	.dbline 817
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // OUTPUT1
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
	.dbline 818
; 			   }
	.dbline 819
; 			 }
	.dbline 820
; 			}
	xjmp L167
L504:
	.dbline 821
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
	breq X162
	xjmp L579
X162:
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X163
	xjmp L579
X163:
X109:
	.dbline 821
	.dbline 822
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 823
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 824
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 826
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 827
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 829
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 831
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X164
	xjmp L596
X164:
X110:
	.dbline 831
	.dbline 832
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L598
X111:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L598
X112:
	.dbline 832
	.dbline 833
; 		 	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 834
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
	.dbline 835
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 836
; 			   }
	xjmp L167
L598:
	.dbline 837
; 			 else{
	.dbline 838
; 			   tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	.dbline 839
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
	.dbline 840
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 841
; 			   }
	.dbline 842
; 			 }
	xjmp L167
L596:
	.dbline 843
; 			else{
	.dbline 844
; 			  if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L612
X113:
	.dbline 844
	.dbline 845
; 		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 846
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 847
; 			   }
	xjmp L167
L612:
	.dbline 848
; 			  else{
	.dbline 849
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 850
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
	.dbline 851
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 852
; 			   }
	.dbline 853
; 			  }
	.dbline 854
; 			}
	xjmp L167
L579:
	.dbline 855
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X165
	xjmp L622
X165:
X114:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X166
	xjmp L622
X166:
X115:
	.dbline 855
	.dbline 856
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 857
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 858
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 860
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 861
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 863
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 865
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X167
	xjmp L639
X167:
X116:
	.dbline 865
	.dbline 866
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L641
X117:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L641
X118:
	.dbline 866
	.dbline 867
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 868
; 			   peq1_active = NO;
	sts _peq1_active,R2
	.dbline 869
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
	.dbline 870
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 871
; 			   }
	xjmp L167
L641:
	.dbline 872
; 			 else{
	.dbline 873
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 874
; 			   peq1_active = YES;
	sts _peq1_active,R24
	.dbline 875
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
	.dbline 876
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 877
; 			   }
	.dbline 878
; 			  }
	xjmp L167
L639:
	.dbline 879
; 			else{
	.dbline 880
; 			 if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L655
X119:
	.dbline 880
	.dbline 881
; 		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 882
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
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
	.dbline 883
; 			   }
	xjmp L167
L655:
	.dbline 884
; 			 else{
	.dbline 885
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
	.dbline 886
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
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
	.dbline 887
; 			   }
	.dbline 888
; 			 }
	.dbline 889
; 			}
	xjmp L167
L622:
	.dbline 890
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X168
	xjmp L665
X168:
X120:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X169
	xjmp L665
X169:
X121:
	.dbline 890
	.dbline 891
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 892
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 893
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 895
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 896
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 898
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 900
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
	.dbline 901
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
	.dbline 902
; 			save_settings = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _INVERT_DATA
	mov R12,R16
	sts _save_settings,R12
	.dbline 903
; 			}
	xjmp L167
L665:
	.dbline 904
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
	breq X170
	xjmp L692
X170:
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X171
	xjmp L692
X171:
X123:
	.dbline 904
	.dbline 905
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 906
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 907
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 909
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 910
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 912
; 			// data field length  = 4
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 914
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_upper
	std z+0,R2
	.dbline 915
; 			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_lower
	std z+0,R2
	.dbline 916
; 			}
	xjmp L167
L692:
	.dbline 917
; 		 else{
	.dbline 919
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 920
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 922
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
	.dbline 923
; 		 	 }
	.dbline 924
; 		 break;
	xjmp L167
L714:
	.dbline 927
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 928
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 929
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
	brne L715
X124:
	.dbline 929
	.dbline 930
; 		 	frame_count = MultiFrameMessageTransmission(MenuSet, MenuSet_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuSet_Message
	ldi R19,>_MenuSet_Message
	ldi R24,<_MenuSet
	ldi R25,>_MenuSet
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 931
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 932
; 		 	}
	xjmp L167
L715:
	.dbline 933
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
	brne L719
X125:
	.dbline 933
	.dbline 934
; 		 	frame_count = MultiFrameMessageTransmission(MenuSet1, MenuSet1_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuSet1_Message
	ldi R19,>_MenuSet1_Message
	ldi R24,<_MenuSet1
	ldi R25,>_MenuSet1
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 935
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 936
; 		 	}
	xjmp L167
L719:
	.dbline 937
; 		 else{
	.dbline 939
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 940
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 942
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
	.dbline 944
; 		 	 
; 			 }
	.dbline 945
; 		 break;
	xjmp L167
L724:
	.dbline 947
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 948
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 949
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 950
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 952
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
	brne L725
X126:
	.dbline 952
	.dbline 954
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
	.dbline 956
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
	.dbline 958
; 			// submenu count
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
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
	.dbline 959
; 			}
	xjmp L167
L725:
	.dbline 960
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
	brne L736
X127:
	.dbline 960
	.dbline 962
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
	.dbline 964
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
	.dbline 966
; 			// submenu count
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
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
	.dbline 967
; 			}
	xjmp L167
L736:
	.dbline 969
; 		 
; 		 else{
	.dbline 971
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 972
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 974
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
	.dbline 976
; 		 	 
; 			 }
	.dbline 977
; 		 break;
	xjmp L167
L748:
	.dbline 979
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 980
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 981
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
	brne L749
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L749
X129:
	.dbline 981
	.dbline 982
; 		 	frame_count = MultiFrameMessageTransmission(MenuName, MenuName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName_Message
	ldi R19,>_MenuName_Message
	ldi R24,<_MenuName
	ldi R25,>_MenuName
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 983
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 984
; 		 	}
	xjmp L167
L749:
	.dbline 985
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
	brne L755
X130:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L755
X131:
	.dbline 985
	.dbline 986
; 		 	frame_count = MultiFrameMessageTransmission(MenuName1, MenuName1_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName1_Message
	ldi R19,>_MenuName1_Message
	ldi R24,<_MenuName1
	ldi R25,>_MenuName1
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 987
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 988
; 		 	}
	xjmp L167
L755:
	.dbline 989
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
	brne L761
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L761
X133:
	.dbline 989
	.dbline 990
; 		 	frame_count = MultiFrameMessageTransmission(MenuName0, MenuName0_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName0_Message
	ldi R19,>_MenuName0_Message
	ldi R24,<_MenuName0
	ldi R25,>_MenuName0
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 991
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 992
; 		 	}
	xjmp L167
L761:
	.dbline 993
; 		 else{
	.dbline 995
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 996
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 998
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
	.dbline 999
; 		 	 }
	.dbline 1000
; 		 break;
	xjmp L167
L768:
	.dbline 1002
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1003
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1004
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
	brne L769
X134:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L769
X135:
	.dbline 1004
	.dbline 1005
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
	.dbline 1006
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1007
; 		 	}
	xjmp L167
L769:
	.dbline 1008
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
	brne L775
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L775
X137:
	.dbline 1008
	.dbline 1009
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
	.dbline 1010
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1011
; 		 	}
	xjmp L167
L775:
	.dbline 1012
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
	breq X172
	xjmp L781
X172:
X138:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X173
	xjmp L781
X173:
X139:
	.dbline 1012
	.dbline 1013
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L787
X140:
	.dbline 1014
; 			   frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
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
	xjmp L788
L787:
	.dbline 1016
; 			else
; 				frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu3OID_Message
	ldi R19,>_Menu3OID_Message
	ldi R24,<_Menu3OID
	ldi R25,>_Menu3OID
	movw R30,R28
	adiw R30,5
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,251  ; offset = 5
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
L788:
	.dbline 1017
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1018
; 		 	}
	xjmp L167
L781:
	.dbline 1019
; 		 else{
	.dbline 1021
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1022
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1024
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
	.dbline 1026
; 		 	 
; 			 } 
	.dbline 1027
; 		 break;
	xjmp L167
L790:
	.dbline 1029
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1030
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1031
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1033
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
	.dbline 1034
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1035
; 		 break;
	xjmp L167
L792:
	.dbline 1037
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1039
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1040
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1042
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
	.dbline 1043
; 		 break;
	xjmp L167
L794:
	.dbline 1045
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1047
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1048
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1050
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
	.dbline 1051
; 		 break;
	xjmp L167
L796:
	.dbline 1053
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1055
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1056
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1058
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
	.dbline 1059
; 		 break;
	xjmp L167
L166:
	.dbline 1062
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1064
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1065
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1067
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
	.dbline 1068
; 		}
L167:
	.dbline -2
L165:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1072
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1074
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 1076
;  
;  WDR();
	wdr
	.dbline 1078
;  
;  SAVE_DATA(13, calibration);      // how the voiceover is mixed
	lds R18,_calibration
	ldi R16,13
	xcall _SAVE_DATA
	.dbline 1080
;  
;  WDR();
	wdr
	.dbline 1082
;  
;  SAVE_DATA(14, tone_generation);  // dim level1
	lds R18,_tone_generation
	ldi R16,14
	xcall _SAVE_DATA
	.dbline 1084
;  
;  WDR();
	wdr
	.dbline -2
L800:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 1088
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1089
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L802
X174:
	.dbline 1089
	.dbline 1091
;  	
; 	WDR();
	wdr
	.dbline 1092
; 	calibration  = 	EEPROMread(13);
	ldi R16,13
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _calibration,R16
	.dbline 1093
;  	tone_generation = EEPROMread(14);
	ldi R16,14
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _tone_generation,R10
	.dbline 1094
;     WDR();
	wdr
	.dbline 1095
; 	}
L802:
	.dbline -2
L801:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\v104\Dashboard.c
_ptone_generation::
	.blkb 1
	.dbsym e ptone_generation _ptone_generation c
_ParameterWebsite::
	.blkb 4
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
	.dbsym e ParameterWebsite _ParameterWebsite S[.1]
_ParamWebsite::
	.blkb 4
	.dbsym e ParamWebsite _ParamWebsite S[.1]
_ParameterName::
	.blkb 4
	.dbsym e ParameterName _ParameterName S[.1]
_ParamName::
	.blkb 4
	.dbsym e ParamName _ParamName S[.1]
_ParamManuName::
	.blkb 4
	.dbsym e ParamManuName _ParamManuName S[.1]
_ParamSoftwareRev::
	.blkb 4
	.dbsym e ParamSoftwareRev _ParamSoftwareRev S[.1]
_ParamBoardRev::
	.blkb 4
	.dbsym e ParamBoardRev _ParamBoardRev S[.1]
_ParamProductName::
	.blkb 4
	.dbsym e ParamProductName _ParamProductName S[.1]
_ParameterManu::
	.blkb 4
	.dbsym e ParameterManu _ParameterManu S[.1]
_ParameterSoftware::
	.blkb 4
	.dbsym e ParameterSoftware _ParameterSoftware S[.1]
_ParameterBoard::
	.blkb 4
	.dbsym e ParameterBoard _ParameterBoard S[.1]
_ParameterProduct::
	.blkb 4
	.dbsym e ParameterProduct _ParameterProduct S[.1]
_MenuName1::
	.blkb 4
	.dbsym e MenuName1 _MenuName1 S[.1]
_MenuName0::
	.blkb 4
	.dbsym e MenuName0 _MenuName0 S[.1]
_MenuName::
	.blkb 4
	.dbsym e MenuName _MenuName S[.1]
_MenuSet1::
	.blkb 4
	.dbsym e MenuSet1 _MenuSet1 S[.1]
_MenuSet::
	.blkb 4
	.dbsym e MenuSet _MenuSet S[.1]
_Menu3OID::
	.blkb 4
	.dbsym e Menu3OID _Menu3OID S[.1]
_Menu2OID::
	.blkb 4
	.dbsym e Menu2OID _Menu2OID S[.1]
_Menu1OID::
	.blkb 4
	.dbsym e Menu1OID _Menu1OID S[.1]
_Menu0OID::
	.blkb 4
	.dbsym e Menu0OID _Menu0OID S[.1]
_ParamOIDS::
	.blkb 4
	.dbsym e ParamOIDS _ParamOIDS S[.1]
_Parameter24::
	.blkb 4
	.dbsym e Parameter24 _Parameter24 S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
_Parameter35::
	.blkb 4
	.dbsym e Parameter35 _Parameter35 S[.1]
_Parameter34::
	.blkb 4
	.dbsym e Parameter34 _Parameter34 S[.1]
_Parameter32::
	.blkb 4
	.dbsym e Parameter32 _Parameter32 S[.1]
_Parameter31::
	.blkb 4
	.dbsym e Parameter31 _Parameter31 S[.1]
_Parameter22::
	.blkb 4
	.dbsym e Parameter22 _Parameter22 S[.1]
_Parameter21::
	.blkb 4
	.dbsym e Parameter21 _Parameter21 S[.1]
_tone_generation::
	.blkb 1
	.dbsym e tone_generation _tone_generation c
; 
; }
; 		
