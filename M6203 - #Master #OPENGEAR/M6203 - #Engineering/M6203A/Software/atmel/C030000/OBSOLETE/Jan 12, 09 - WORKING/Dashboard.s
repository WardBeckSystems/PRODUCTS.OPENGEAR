	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e create_message _create_message c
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
_Menu2OID_Message::
	.byte 0,1
	.byte 0,2
	.byte 4,0
	.byte 3,1
	.dbsym e Menu2OID_Message _Menu2OID_Message A[8:8]kc
_Menu1OID_Message::
	.byte 0,0
	.byte 1,3
	.byte 2,1
	.byte 2,4
	.byte 2,2
	.dbsym e Menu1OID_Message _Menu1OID_Message A[10:10]kc
_Menu0OID_Message::
	.byte 0,0
	.byte 0,6
	.byte 1,5
	.byte 1,6
	.byte 1,2
	.byte 1,7
	.byte 1,11
	.byte 1,4
	.dbsym e Menu0OID_Message _Menu0OID_Message A[16:16]kc
_MenuName2_Message::
	.byte 0,0
	.byte 2,17
	.byte 'V,'o
	.byte 'i,'c
	.byte 'e,'o
	.byte 'v,'e
	.byte 'r,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0
	.dbsym e MenuName2_Message _MenuName2_Message A[21:21]kc
_MenuName3_Message::
	.byte 0,1
	.byte 1,19
	.byte 'V,'o
	.byte 'i,'c
	.byte 'e,'o
	.byte 'v,'e
	.byte 'r,32
	.byte 'S,'e
	.byte 't,'t
	.byte 'i,'n
	.byte 'g,'s
	.byte 0
	.dbsym e MenuName3_Message _MenuName3_Message A[23:23]kc
_Menu3OID_Message::
	.byte 0,0
	.byte 2,3
	.byte 2,7
	.byte 2,9
	.dbsym e Menu3OID_Message _Menu3OID_Message A[8:8]kc
_Menu4OID_Message::
	.byte 0,1
	.byte 1,3
	.byte 3,3
	.byte 3,6
	.byte 3,7
	.dbsym e Menu4OID_Message _Menu4OID_Message A[10:10]kc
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
	.byte 0,10
	.byte 1,5
	.byte 1,6
	.byte 1,2
	.byte 1,11
	.byte 1,4
	.byte 4,0
	.byte 2,2
	.byte 2,4
	.byte 2,1
	.byte 3,1
	.byte 1,7
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[26:26]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,7
	.byte 'M,54
	.byte 50,48
	.byte 51,'A
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
_ParamName_Message::
	.byte 0,1
	.byte 6,42
	.byte 'M,'D
	.byte 45,'S
	.byte 'D,'I
	.byte 32,'R
	.byte 'e,45
	.byte 'C,'l
	.byte 'o,'c
	.byte 'k,'i
	.byte 'n,'g
	.byte 32,'D
	.byte 'i,'s
	.byte 't,'r
	.byte 'i,'b
	.byte 'u,'t
	.byte 'i,'o
	.byte 'n,32
	.byte 'A,'m
	.byte 'p,'l
	.byte 'i,'f
	.byte 'i,'e
	.byte 'r,0
	.dbsym e ParamName_Message _ParamName_Message A[46:46]kc
_ParamManuName_Message::
	.byte 0,1
	.byte 2,18
	.byte 'W,'a
	.byte 'r,'d
	.byte 45,'B
	.byte 'e,'c
	.byte 'k,32
	.byte 'S,'y
	.byte 's,'t
	.byte 'e,'m
	.byte 's,0
	.dbsym e ParamManuName_Message _ParamManuName_Message A[22:22]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 7,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'I,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 's,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e ParamBoardRev_Message _ParamBoardRev_Message A[10:10]c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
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
	.byte 6,14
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
	.byte 0,7
	.byte 13,'M
	.byte 'a,'n
	.byte 'u,'f
	.byte 'a,'c
	.byte 't,'u
	.byte 'r,'e
	.byte 'r,0
	.byte 0,0
	.dbsym e ParameterManu_Message _ParameterManu_Message A[26:26]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
_ParameterBoard_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 7,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 10,'B
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'o,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 32,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,'v
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e ParameterBoard_Message _ParameterBoard_Message A[23:23]c
_ParameterSoftware_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,22
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 13,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'o,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,'w
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'a,'r
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'R,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]c
	.area lit(rom, con, rel)
_Parameter24_Message::
	.byte 0,2
	.byte 4,44
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 10,'S
	.byte 'D,'I
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,2
	.byte 25,3
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 3,'S
	.byte 'D,0
	.byte 0,2
	.byte 3,'H
	.byte 'D,0
	.dbsym e Parameter24_Message _Parameter24_Message A[48:48]kc
_Parameter22_Message::
	.byte 0,2
	.byte 2,64
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'S
	.byte 'a,'m
	.byte 'p,'l
	.byte 'e,32
	.byte 'R,'a
	.byte 't,'e
	.byte 0,2
	.byte 44,4
	.byte 0,0
	.byte 4,'N
	.byte 47,'A
	.byte 0,0
	.byte 1,9
	.byte 50,55
	.byte 48,32
	.byte 'M,'b
	.byte 'p,'s
	.byte 0,0
	.byte 2,9
	.byte 49,46
	.byte 53,32
	.byte 'G,'b
	.byte 'p,'s
	.byte 0,0
	.byte 3,9
	.byte 51,46
	.byte 48,32
	.byte 'G,'b
	.byte 'p,'s
	.byte 0
	.dbsym e Parameter22_Message _Parameter22_Message A[69:69]kc
_Parameter21_Message::
	.byte 0,2
	.byte 1,44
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
	.byte 23,2
	.byte 0,0
	.byte 3,'O
	.byte 'K,0
	.byte 1,2
	.byte 13,'N
	.byte 'o,32
	.byte 'S,'D
	.byte 'I,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,0
	.dbsym e Parameter21_Message _Parameter21_Message A[48:48]kc
_Parameter31_Message::
	.byte 0,3
	.byte 1,23
	.byte 0,2
	.byte 2,1
	.byte 0,11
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
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e save_settings _save_settings c
_ss::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e ss _ss c
_los::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e los _los c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 132
; #include "common.h"
; 
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x0, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 2, 4,0, 3,1}; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 0x02, 0x04, 0x02, 0x02}; 
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04}; 
; 
; const char MenuName2_Message[] = {0x00, 0x00, 0x02, 17, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuName3_Message[] = {0x00, 0x01, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL};
; const char Menu3OID_Message[] = {0x00, 0x00, 0x02, 3, 0x02, 0x07, 0x02, 0x09}; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 3, 0x03, 0x03, 0x03, 0x06, 0x03, 0x07}; 
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 
; 	 					    0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04, 
; 							4, 0, 0x02, 0x02, 0x02, 0x04, 0x02, 0x01, 3,1, 
; 							0x01, 0x07,}; 
; 
; //char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; //	 					    0x03, 0x03, 0x03, 0x04}; 
; 							
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO3, chA, NULL};
; const char ParamName_Message[] = {0x00, 0x01, 0x06, 42, chM, chD, DASH, chS, chD, chI, SPACE, chR, che, DASH, chC, chl, cho, chc, chk, chi, chn, chg,
; 	 					   SPACE, chD, chi, chs, cht, chr, chi, chb, chu, cht, chi, cho, chn, SPACE, chA, chm, chp, chl, 
; 						   chi, chf, chi, che, chr, NULL};
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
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
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; 
; // Manufacturer Name
; const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
; 							che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Board Revision 
; char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
; 							NULL_CONSTRAINT, 0};
; 
; // Software Revision
; char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; // SDI FORMAT
; const char Parameter24_Message[] = {0x00, 0x02, 0x04, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							CHOICE_CONSTRAINT, 25, 3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che,
; 							chd, NULL, 0x00, 0x01, 3, chS, chD, NULL, 0x00, 0x02, 3, chH, chD, NULL};
; // SAMPLE RATE
; const char Parameter22_Message[] = {0x00, 0x02, 0x02, 64, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chS, cha, chm, chp, chl, che, SPACE, chR, cha, cht, che, NULL,
; 							CHOICE_CONSTRAINT, 44, 4, 
; 							0x00, 0x00, 4, chN, F_SLASH, chA, NULL, 
; 							0x00, 0x01, 9, NO2, NO7, NO0, SPACE, chM, chb, chp, chs, NULL, 
; 							0x00, 0x02, 9, NO1, DOT, NO5, SPACE, chG, chb, chp, chs, NULL, 
; 							0x00, 0x03, 9, NO3, DOT, NO0, SPACE, chG, chb, chp, chs, NULL};
; 
; // SIGNAL STATUS
; const char Parameter21_Message[] = {0x00, 0x02, 0x01, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 23, 2, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							};
; 	
; const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_PROMPT, 9, chS, che, cht, cht, chi, chn, chg, chs,
; 							NULL, CHOICE_CONSTRAINT, 9, 1, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL};
; 							
; unsigned char save_settings = NO;
; 		
; MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24;
; MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
; MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35, Parameter36, Parameter37;
; MultiFrameMessage Parameter39, Parameter38;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
; MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; unsigned char ss = 0, pss;
; unsigned char los = 0;
; unsigned char signal_status_change = NO;
; unsigned char smpte_alarm_enabled = NO;
; 					
; // from CAN.c
; 
; unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; extern unsigned char parameter_tx_complete = NO;
; extern CanBuffer MOb_buffer[NO_MOb_buffers];
; 
; //extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; //		 	  									char *message_buffer, unsigned char frames_transmitted);
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void CAN_TX_TIMER(void);
; extern void CANTX(unsigned char MOB_identifier);
; void MESSAGE_CREATOR_PARAMETER_40(void);
; void MESSAGE_CREATOR_PARAMETER_24(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_24_RESPONSE(void);
; 
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 133
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X7
	xjmp L4
X7:
X0:
	.dbline 133
	.dbline 134
;  	if (sdi_format != psdi_format){
	lds R2,_psdi_format
	lds R3,_sdi_format
	cp R3,R2
	breq L6
X1:
	.dbline 134
	.dbline 135
;  	   parameter_refresh = SDI_FORMAT;
	clr R2
	sts _parameter_refresh,R2
	.dbline 136
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 137
; 	   psdi_format = sdi_format;
	mov R2,R3
	sts _psdi_format,R2
	.dbline 138
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 139
; 	   }
	xjmp L7
L6:
	.dbline 140
;  	else if (ss != pss){
	lds R2,_pss
	lds R3,_ss
	cp R3,R2
	breq L8
X2:
	.dbline 140
	.dbline 141
;  	   parameter_refresh = SAMPLE_RATE;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 142
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 143
; 	   pss = ss;
	mov R2,R3
	sts _pss,R2
	.dbline 144
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 145
; 	   }
	xjmp L9
L8:
	.dbline 146
;  	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L10
X3:
	.dbline 146
	.dbline 147
; 	   parameter_refresh = SIGNAL_STATUS;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 148
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 149
; 	   signal_status_change = NO;
	clr R2
	sts _signal_status_change,R2
	.dbline 150
; 	   }
	xjmp L11
L10:
	.dbline 152
; 	 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L12
X4:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L12
X5:
	.dbline 152
	.dbline 153
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,2
	brne L14
X6:
	.dbline 154
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L15
L14:
	.dbline 156
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L15:
	.dbline 157
; 	   }
L12:
L11:
L9:
L7:
	.dbline 158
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
	.dbline 165
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 170
;    unsigned char temp;
;    
;    //*(ParamBoardRev_Message+8) = board_revision;
;       
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 171
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 172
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
	.dbline 174
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 175
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 176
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
	.dbline 178
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 179
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 180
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
	.dbline 182
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 183
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 184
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
	.dbline 186
;    
;    temp = sizeof(MenuName2_Message);
	ldi R20,21
	.dbline 187
;    MenuName2.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName2+1,R3
	sts _MenuName2,R2
	.dbline 188
;    MenuName2.CRC = getMessageCrc(MenuName2_Message, MenuName2.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuName2
	lds R19,_MenuName2+1
	ldi R16,<_MenuName2_Message
	ldi R17,>_MenuName2_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuName2+2+1,R11
	sts _MenuName2+2,R10
	.dbline 190
;    
;    temp = sizeof(MenuName3_Message);
	ldi R20,23
	.dbline 191
;    MenuName3.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName3+1,R3
	sts _MenuName3,R2
	.dbline 192
;    MenuName3.CRC = getMessageCrc(MenuName3_Message, MenuName3.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuName3
	lds R19,_MenuName3+1
	ldi R16,<_MenuName3_Message
	ldi R17,>_MenuName3_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuName3+2+1,R11
	sts _MenuName3+2,R10
	.dbline 194
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 195
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 196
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
	.dbline 198
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,16
	.dbline 199
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 200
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
	.dbline 202
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,10
	.dbline 203
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 204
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
	.dbline 206
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,8
	.dbline 207
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 208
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
	.dbline 210
; 
;    temp = sizeof(Menu3OID_Message);
	.dbline 211
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 212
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
	.dbline 214
; 
;    temp = sizeof(Menu4OID_Message);
	ldi R20,10
	.dbline 215
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 216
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
	.dbline 218
;    				
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,26
	.dbline 219
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 220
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
	.dbline 222
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,48
	.dbline 223
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 224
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
	.dbline 226
;    
;    temp = sizeof(Parameter22_Message);
	ldi R20,69
	.dbline 227
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 228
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
	.dbline 230
;    
;    temp = sizeof(Parameter24_Message);
	ldi R20,48
	.dbline 231
;    Parameter24.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24+1,R3
	sts _Parameter24,R2
	.dbline 232
;    Parameter24.CRC = getMessageCrc(Parameter24_Message, Parameter24.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter24
	lds R19,_Parameter24+1
	ldi R16,<_Parameter24_Message
	ldi R17,>_Parameter24_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter24+2+1,R11
	sts _Parameter24+2,R10
	.dbline 234
;    
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 235
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 236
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
	.dbline 238
;    
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 239
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 240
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
	.dbline 242
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 243
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 244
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
	.dbline 246
;    
;    WDR();
	wdr
	.dbline 248
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 249
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 250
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
	.dbline 252
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 253
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 254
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
	.dbline 256
;    
;    WDR();
	wdr
	.dbline 258
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,46
	.dbline 259
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 260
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
	.dbline 266
; /*   
;    temp = sizeof(ParameterBoard_Message);
;    ParameterBoard.length = temp;
;    ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
; */   
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 267
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 268
;    ParameterSoftware.CRC = getMessageCrc1(ParameterSoftware_Message, ParameterSoftware.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterSoftware
	lds R19,_ParameterSoftware+1
	ldi R16,<_ParameterSoftware_Message
	ldi R17,>_ParameterSoftware_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _ParameterSoftware+2+1,R11
	sts _ParameterSoftware+2,R10
	.dbline 270
; 
;    temp = sizeof(ParameterManu_Message);
	.dbline 271
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 272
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
	.dbline 274
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 275
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 276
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
	.dbline 278
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 279
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 280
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
	.dbline 286
;    
; /*   temp = sizeof(ParamBoardRev_Message);
;    ParamBoardRev.length = temp;
;    ParamBoardRev.CRC = getMessageCrc(ParamBoardRev_Message, ParamBoardRev.length, 0);
;   */	
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 287
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 288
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
L16:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 293
;    
; }  	   
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 294
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X23
	xjmp L45
X23:
X8:
	.dbline 294
	.dbline 295
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 296
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L47
X9:
	lds R2,_start_parameter_dump
	tst R2
	brne L47
X10:
	.dbline 296
	.dbline 298
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 299
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 301
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 302
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 303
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
	.dbline 305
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
	.dbline 308
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 309
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 310
; 	   	  }
	xjmp L46
L47:
	.dbline 311
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X24
	xjmp L50
X24:
X11:
	.dbline 311
	.dbline 312
;     		COM_ACTIVITY_LED_ON;
	sbi 0x14,0
	.dbline 313
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 315
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 317
; 			
; 			if (parameter_refresh == SDI_FORMAT){ 
	lds R2,_parameter_refresh
	tst R2
	breq X25
	xjmp L52
X25:
X12:
	.dbline 317
	.dbline 318
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 319
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 320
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
	.dbline 322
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
	.dbline 323
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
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
	.dbline 325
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
	.dbline 327
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L61
X13:
	.dbline 327
	.dbline 328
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
	.dbline 329
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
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
	.dbline 330
; 			   	  }
	xjmp L53
L61:
	.dbline 331
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	brne L67
X14:
	.dbline 331
	.dbline 332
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
	.dbline 333
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // HD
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
	.dbline 334
; 			   	  }
	xjmp L53
L67:
	.dbline 335
; 			   else{
	.dbline 336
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
	.dbline 337
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // NO LOCK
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
	.dbline 338
; 				  }
	.dbline 359
; 			   
; /*			   flags = 2;
; 			   destination_address = GEAR_CONTROLLER;
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
; 			   message_type = CANMSG_GET_PARAM;
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
; 			   MOb_buffer[mob_temp].buffer[1] = 2;
; 			   MOb_buffer[mob_temp].buffer[2] = 4;
; 			   
; 			   if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_24_RESPONSE();
; 				 create_message = NO;
; 				 }
; 				 
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	   if (flags == 1)
; 			  	 create_message = YES;
; 		 	  */
; 			   
; 			   }
	xjmp L53
L52:
	.dbline 361
; 		    
; 			else if (parameter_refresh == SAMPLE_RATE){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X26
	xjmp L77
X26:
X15:
	.dbline 361
	.dbline 362
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 363
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 364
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
	.dbline 366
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
	.dbline 367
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
	.dbline 369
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
	.dbline 371
; 		 	   // value
; 		 	   if (ss == SR_1G5){
	lds R24,_ss
	cpi R24,5
	brne L86
X16:
	.dbline 371
	.dbline 372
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
	.dbline 373
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // YES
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
	.dbline 374
; 			   	  }
	xjmp L78
L86:
	.dbline 375
; 			   else if (ss == SR_3G0){
	lds R24,_ss
	cpi R24,6
	brne L92
X17:
	.dbline 375
	.dbline 376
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
	.dbline 377
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // YES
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
	.dbline 378
; 			   	  }
	xjmp L78
L92:
	.dbline 379
; 			   else if (ss == SR_270){
	lds R24,_ss
	cpi R24,2
	brne L98
X18:
	.dbline 379
	.dbline 380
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
	.dbline 381
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // YES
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
	.dbline 382
; 			   	  }
	xjmp L78
L98:
	.dbline 383
; 			   else{
	.dbline 384
; 			      ss = 0;
	clr R2
	sts _ss,R2
	.dbline 385
; 				  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 386
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 387
; 			   	  }
	.dbline 388
; 			   }
	xjmp L78
L77:
	.dbline 390
; 		    
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R24,_parameter_refresh
	cpi R24,2
	breq X27
	xjmp L108
X27:
X19:
	.dbline 390
	.dbline 391
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 392
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 393
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 394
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
	.dbline 396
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
	.dbline 397
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x01; //0x02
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
	.dbline 399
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
	.dbline 401
; 		 		 // value
; 		 		 if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L117
X20:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L117
X21:
	.dbline 401
	.dbline 402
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
	.dbline 403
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
	.dbline 404
; 			   	 	}
	xjmp L118
L117:
	.dbline 405
; 				 else{
	.dbline 406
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
	.dbline 407
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
	.dbline 408
; 			   	 	}
L118:
	.dbline 409
; 			     }
L108:
L78:
L53:
	.dbline 411
; 		       
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 412
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 414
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
	.dbline 417
; 			//initial_start = YES;
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 418
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 420
; 	   
; 	   		}
	xjmp L46
L50:
	.dbline 421
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L46
X22:
	.dbline 421
	.dbline 422
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 424
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 425
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 427
; 	   
; 			}
	.dbline 446
; 	   
; /*	   else{
; 	   	    //COM_ACTIVITY_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
; 	   		message_type = CANMSG_REPORT_PARAM;
; 	   		length = 6;
; 			flags = 3;
; 			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[1] = 0x01;
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
; 			MOb_buffer[MOB_buffer_free].buffer[3] = 0x02;
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;
; 			timer_constant = TIMER_CONSTANT;
; 			}
; /*		   
; 	   CANTX(MOB_buffer_free);
; 	   time_elasped = 0;*/
;    }
	xjmp L46
L45:
	.dbline 447
;  else{
	.dbline 448
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 449
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 450
; 	 }
L46:
	.dbline -2
L44:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 454
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 455
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 456
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brne X111
	xjmp L520
X111:
X28:
	cpi R20,69
	ldi R30,0
	cpc R21,R30
	breq L133
X29:
	cpi R20,70
	ldi R30,0
	cpc R21,R30
	brne X112
	xjmp L139
X112:
X30:
	cpi R20,71
	ldi R30,0
	cpc R21,R30
	brne X113
	xjmp L147
X113:
X31:
	cpi R20,73
	ldi R30,0
	cpc R21,R30
	brne X114
	xjmp L217
X114:
X32:
	cpi R20,74
	ldi R30,0
	cpc R21,R30
	brne X115
	xjmp L390
X115:
X33:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	brne X116
	xjmp L446
X116:
X34:
	cpi R20,81
	ldi R30,0
	cpc R21,R30
	brne X117
	xjmp L456
X117:
X35:
	cpi R20,82
	ldi R30,0
	cpc R21,R30
	brne X118
	xjmp L480
X118:
X36:
	cpi R20,83
	ldi R30,0
	cpc R21,R30
	brne X119
	xjmp L500
X119:
X37:
	xjmp L130
L133:
	.dbline 458
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 460
; 		 //initial_start = YES;
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 461
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 462
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 465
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
	.dbline 467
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
	.dbline 468
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = 5;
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
	.dbline 471
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L131
L139:
	.dbline 473
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 475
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
	brne L140
X38:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L140
X39:
	.dbline 475
	.dbline 476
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
	.dbline 477
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 478
; 			}
	xjmp L131
L140:
	.dbline 479
; 		 else{
	.dbline 481
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 482
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 484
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
	.dbline 485
; 		 	 }
	.dbline 486
; 		 break;
	xjmp L131
L147:
	.dbline 488
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 489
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
	brne L148
X40:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L148
X41:
	.dbline 489
	.dbline 490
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
	.dbline 491
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 492
; 		 	}
	xjmp L131
L148:
	.dbline 493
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
	brne L154
X42:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L154
X43:
	.dbline 493
	.dbline 494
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
	.dbline 495
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 496
; 		 	}
	xjmp L131
L154:
	.dbline 497
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
	breq X120
	xjmp L160
X120:
X44:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L160
X45:
	.dbline 497
	.dbline 498
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L166
X46:
	.dbline 498
	.dbline 499
; 			  	 MESSAGE_CREATOR_PARAMETER_24(2,4);
	ldi R18,4
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_24
	.dbline 500
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 501
; 				 }
L166:
	.dbline 503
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
	.dbline 504
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 506
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X121
	xjmp L131
X121:
X47:
	.dbline 507
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 508
; 		 	}
	xjmp L131
L160:
	.dbline 509
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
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
	breq X122
	xjmp L170
X122:
X48:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L170
X49:
	.dbline 509
	.dbline 510
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L176
X50:
	.dbline 510
	.dbline 511
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 512
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 513
; 				 }
L176:
	.dbline 515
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
	.dbline 516
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 518
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X123
	xjmp L131
X123:
X51:
	.dbline 519
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 520
; 		 	}
	xjmp L131
L170:
	.dbline 521
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	brne L180
X52:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L180
X53:
	.dbline 521
	.dbline 522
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
	.dbline 523
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 524
; 		 	}
	xjmp L131
L180:
	.dbline 525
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
	brne L186
X54:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L186
X55:
	.dbline 525
	.dbline 526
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
	.dbline 527
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 528
; 		 	}
	xjmp L131
L186:
	.dbline 529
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
	brne L192
X56:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L192
X57:
	.dbline 529
	.dbline 530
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
	.dbline 531
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 532
; 		 	}
	xjmp L131
L192:
	.dbline 533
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
	brne L198
X58:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L198
X59:
	.dbline 533
	.dbline 534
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
	.dbline 535
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 536
; 		 	}
	xjmp L131
L198:
	.dbline 537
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
	brne L204
X60:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L204
X61:
	.dbline 537
	.dbline 538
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
	.dbline 539
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 540
; 		 	}
	xjmp L131
L204:
	.dbline 541
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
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
	brne L210
X62:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L210
X63:
	.dbline 541
	.dbline 546
; 		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; */		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
; 		 	frame_count = MultiFrameMessageTransmission1(ParameterSoftware, ParameterSoftware_Message, frame_count);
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 547
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 548
; 		 	}
	xjmp L131
L210:
	.dbline 550
; 		
; 		 else{
	.dbline 552
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 553
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 555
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
	.dbline 556
; 		 	 }
	.dbline 558
; 		  
; 		 break;
	xjmp L131
L217:
	.dbline 594
; /*	case CANMSG_GET_PARAM_NAME:
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
; 		 	length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the name will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
; 			// length including null = 3
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0x03; 
; 		 	// name
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = chL;
; 		 	MOb_buffer[MOB_buffer_free].buffer[5] = chK;
; 		 	// null termination
; 		 	MOb_buffer[MOB_buffer_free].buffer[6] = 0x00;
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the name will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// length including null = 3
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0x03; 
; 		 	// name
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = chN;
; 		 	MOb_buffer[MOB_buffer_free].buffer[5] = chL;
; 		 	// null termination
; 		 	MOb_buffer[MOB_buffer_free].buffer[6] = 0x00;
; 			}
; 		 else
; 		 	 ERROR_LED_ON;
; 		 break;*/
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 595
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
	breq X124
	xjmp L218
X124:
X64:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X125
	xjmp L218
X125:
X65:
	.dbline 595
	.dbline 596
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 597
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 598
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 600
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 601
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 603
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
	.dbline 605
; 		 	// value
; 		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,2
	brne L235
X66:
	.dbline 605
	.dbline 606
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
	.dbline 607
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // HD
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
	.dbline 608
; 			   }
	xjmp L131
L235:
	.dbline 609
; 			else if (sdi_format == SD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,1
	brne L241
X67:
	.dbline 609
	.dbline 610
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
	.dbline 611
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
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
	.dbline 612
; 			   }
	xjmp L131
L241:
	.dbline 613
; 			else{
	.dbline 614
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
	.dbline 615
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // NO LOCK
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
	.dbline 616
; 			   }
	.dbline 629
; 			
; /*			if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_24_RESPONSE();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;
; 		 	*/
; 			}
	xjmp L131
L218:
	.dbline 631
; 		 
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
	breq X126
	xjmp L251
X126:
X68:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X127
	xjmp L251
X127:
X69:
	.dbline 631
	.dbline 632
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 633
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 634
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 636
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 637
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 639
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 641
; 		 	// value
; 		 	if (ss == SR_1G5){ 
	lds R24,_ss
	cpi R24,5
	brne L268
X70:
	.dbline 641
	.dbline 642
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
	.dbline 643
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // YES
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
	.dbline 644
; 			   }
	xjmp L131
L268:
	.dbline 645
; 			else if (ss == SR_3G0){ 
	lds R24,_ss
	cpi R24,6
	brne L274
X71:
	.dbline 645
	.dbline 646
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
	.dbline 647
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // YES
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
	.dbline 648
; 			   }
	xjmp L131
L274:
	.dbline 649
; 			else if (ss == SR_270){ 
	lds R24,_ss
	cpi R24,2
	brne L280
X72:
	.dbline 649
	.dbline 650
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
	.dbline 651
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // YES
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
	.dbline 652
; 			   }
	xjmp L131
L280:
	.dbline 653
; 			else{
	.dbline 654
; 			   ss = 0;
	clr R2
	sts _ss,R2
	.dbline 655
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
	.dbline 656
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 657
; 			   }
	.dbline 658
; 			}
	xjmp L131
L251:
	.dbline 661
; 			
; 		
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
	breq X128
	xjmp L290
X128:
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X129
	xjmp L290
X129:
X74:
	.dbline 661
	.dbline 662
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 663
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 664
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 666
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 667
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 669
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
	.dbline 671
; 		 	// value
; 		 	if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L307
X75:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L307
X76:
	.dbline 671
	.dbline 672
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
	.dbline 673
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
	.dbline 674
; 			   }
	xjmp L131
L307:
	.dbline 675
; 			else{
	.dbline 676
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
	.dbline 677
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
	.dbline 678
; 			   }
	.dbline 683
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L131
L290:
	.dbline 684
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
	breq X130
	xjmp L317
X130:
X77:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X131
	xjmp L317
X131:
X78:
	.dbline 684
	.dbline 685
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 686
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 687
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 689
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 690
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 692
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 694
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
	.dbline 695
; 			MOb_buffer[MOB_buffer_free].buffer[5] = smpte_alarm_enabled;  // ENABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_smpte_alarm_enabled
	std z+0,R2
	.dbline 696
; 			}
	xjmp L131
L317:
	.dbline 697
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
	breq X132
	xjmp L338
X132:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X133
	xjmp L338
X133:
X80:
	.dbline 697
	.dbline 698
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 699
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 700
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 702
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 703
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 705
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 707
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
	.dbline 708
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
	.dbline 709
; 			}
	xjmp L131
L338:
	.dbline 710
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	brne L359
X81:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L359
X82:
	.dbline 710
	.dbline 711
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
	.dbline 712
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 713
; 		 	  }
	xjmp L131
L359:
	.dbline 715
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
	brne L365
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L365
X84:
	.dbline 715
	.dbline 716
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
	.dbline 717
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 718
; 		 	  }
	xjmp L131
L365:
	.dbline 720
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
	brne L371
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L371
X86:
	.dbline 720
	.dbline 721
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
	.dbline 722
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 723
; 		 	  }
	xjmp L131
L371:
	.dbline 725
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
	brne L377
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L377
X88:
	.dbline 725
	.dbline 726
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
	.dbline 727
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 728
; 		 	  }
	xjmp L131
L377:
	.dbline 735
; /*
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		      frame_count = MultiFrameMessageTransmission(ParamBoardRev, ParamBoardRev_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 		 	  }
; */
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
	brne L383
X89:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L383
X90:
	.dbline 735
	.dbline 736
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
	.dbline 737
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 738
; 		 	  }
	xjmp L131
L383:
	.dbline 739
; 		 else{
	.dbline 741
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 742
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 744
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
	.dbline 745
; 		 	 }
	.dbline 746
; 		 break;
	xjmp L131
L390:
	.dbline 748
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 749
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
	breq X134
	xjmp L391
X134:
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X135
	xjmp L391
X135:
X92:
	.dbline 749
	.dbline 750
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 751
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 752
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 754
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 755
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 757
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 759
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
	.dbline 760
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
	.dbline 761
; 			smpte_alarm_enabled = (MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _smpte_alarm_enabled,R2
	.dbline 762
; 			}
	xjmp L131
L391:
	.dbline 763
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
	breq X136
	xjmp L418
X136:
X93:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X137
	xjmp L418
X137:
X94:
	.dbline 763
	.dbline 764
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 765
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 766
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 768
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 769
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 771
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 773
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
	.dbline 774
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
	.dbline 775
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
	.dbline 776
; 			}
	xjmp L131
L418:
	.dbline 777
; 		 else{
	.dbline 779
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 780
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 782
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
	.dbline 783
; 		 	 }
	.dbline 784
; 		 break;
	xjmp L131
L446:
	.dbline 787
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 788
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
	brne L447
X95:
	.dbline 788
	.dbline 789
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
	.dbline 790
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 791
; 		 	}
	xjmp L131
L447:
	.dbline 792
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
	brne L451
X96:
	.dbline 792
	.dbline 793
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
	.dbline 794
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 795
; 		 	}
	xjmp L131
L451:
	.dbline 796
; 		 else{
	.dbline 798
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 799
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 801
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
	.dbline 802
; 		 	 }
	.dbline 803
; 		 break;
	xjmp L131
L456:
	.dbline 805
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 806
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 807
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 809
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
	brne L457
X97:
	.dbline 809
	.dbline 811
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
	.dbline 813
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
	.dbline 815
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
	.dbline 816
; 			}
	xjmp L131
L457:
	.dbline 817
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
	brne L468
X98:
	.dbline 817
	.dbline 819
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
	.dbline 821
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
	.dbline 823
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
	.dbline 824
; 			}
	xjmp L131
L468:
	.dbline 826
; 		 
; 		 else{
	.dbline 828
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 829
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 831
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
	.dbline 832
; 		 	 }
	.dbline 833
; 		  break;
	xjmp L131
L480:
	.dbline 835
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 836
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
	brne L481
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L481
X100:
	.dbline 836
	.dbline 837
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
	.dbline 838
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 839
; 		 	}
	xjmp L131
L481:
	.dbline 840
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
	brne L487
X101:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L487
X102:
	.dbline 840
	.dbline 841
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
	.dbline 842
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 843
; 		 	}
	xjmp L131
L487:
	.dbline 844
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
	brne L493
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L493
X104:
	.dbline 844
	.dbline 845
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
	.dbline 846
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 847
; 		 	}
	xjmp L131
L493:
	.dbline 848
; 		 else{
	.dbline 850
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 851
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 853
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
	.dbline 854
; 		 	 }
	.dbline 855
; 		 break;
	xjmp L131
L500:
	.dbline 857
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 858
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
	brne L501
X105:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L501
X106:
	.dbline 858
	.dbline 859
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
	.dbline 860
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 861
; 		 	}
	xjmp L131
L501:
	.dbline 862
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
	brne L507
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L507
X108:
	.dbline 862
	.dbline 863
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
	.dbline 864
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 865
; 		 	}
	xjmp L131
L507:
	.dbline 866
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
	brne L513
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L513
X110:
	.dbline 866
	.dbline 867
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
	.dbline 868
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 869
; 		 	}
	xjmp L131
L513:
	.dbline 870
; 		 else{
	.dbline 872
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 873
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 875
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
	.dbline 876
; 		 	 }
	.dbline 877
; 		 break;
	xjmp L131
L520:
	.dbline 879
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 880
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 881
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 883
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
	.dbline 884
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 885
; 		 break;
	xjmp L131
L130:
	.dbline 888
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 890
; 		 //COM_ERROR_LED_ON;
; 	    length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 891
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 893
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
	.dbline 894
; 		}
L131:
	.dbline -2
L129:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_40 _MESSAGE_CREATOR_PARAMETER_40 fV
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
_MESSAGE_CREATOR_PARAMETER_40::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 901
; 
; }
; 		
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 903
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 903
	std y+17,R1
	std y+16,R0
	.dbline 903
	clr R20
	clr R21
	.dbline 904
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 905
;  char *p = "Notify on Card Fault";
	ldi R24,<L524
	ldi R25,>L524
	movw R12,R24
	.dbline 911
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 913
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L526
	ldi R25,>L526
	std y+9,R25
	std y+8,R24
	.dbline 914
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 915
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	std y+5,R17
	std y+4,R16
	.dbline 917
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L530
	ldi R25,>L530
	std y+7,R25
	std y+6,R24
	.dbline 918
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 919
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 922
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 923
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 924
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 925
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 926
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 927
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 928
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 929
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 930
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 931
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 932
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L541
L540:
	.dbline 933
;  while (i < string_length_parameter){
	.dbline 934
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
	.dbline 935
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 936
; 	   }
L541:
	.dbline 933
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L540
X138:
	.dbline 937
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 938
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 939
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 940
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 941
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 942
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 943
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L552
L551:
	.dbline 944
;  while (j < P40_ENTRIES){
	.dbline 946
;  	  
; 	  WDR();
	wdr
	.dbline 947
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
	.dbline 948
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
	.dbline 949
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
	.dbline 950
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L555
L554:
	.dbline 951
; 	  while (i < string_length_entries[j]){
	.dbline 952
;  	   		WDR();
	wdr
	.dbline 953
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
	.dbline 954
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 955
; 	   		}
L555:
	.dbline 951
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
	brge X141
	xjmp L554
X141:
X139:
	.dbline 956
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
	.dbline 957
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 958
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 959
;  	  }
L552:
	.dbline 944
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X142
	xjmp L551
X142:
X140:
	.dbline 961
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 962
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 964
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 965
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
L523:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24 _MESSAGE_CREATOR_PARAMETER_24 fV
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
;           OID2 -> y+42
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_24::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,30
	.dbline -1
	.dbline 970
; }
; /******************************************************************************/
; #define P24_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_24(unsigned char OID1, unsigned char OID2)
; {
	.dbline 972
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 972
	std y+29,R1
	std y+28,R0
	.dbline 972
	clr R20
	clr R21
	.dbline 973
;  char version_number = 0;
	clr R14
	.dbline 974
;  char *p = "SDI Input";
	ldi R24,<L564
	ldi R25,>L564
	movw R12,R24
	.dbline 980
;  
;  int string_length_entries[P24_ENTRIES];
;  int value[P24_ENTRIES];
;  char *p_entries[P24_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 982
;  
;  p_entries[0] = "Locked";
	ldi R24,<L565
	ldi R25,>L565
	std y+11,R25
	std y+10,R24
	.dbline 983
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 984
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 986
;  
;  p_entries[1] = "HD";
	ldi R24,<L567
	ldi R25,>L567
	std y+13,R25
	std y+12,R24
	.dbline 987
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+21,R25
	std y+20,R24
	.dbline 988
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 990
;  
;  p_entries[2] = "SD";
	ldi R24,<L572
	ldi R25,>L572
	std y+15,R25
	std y+14,R24
	.dbline 991
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+23,R25
	std y+22,R24
	.dbline 992
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 994
; 
;  p_entries[3] = "Unlocked";
	ldi R24,<L577
	ldi R25,>L577
	std y+17,R25
	std y+16,R24
	.dbline 995
;  value[3] = 0x0302;
	ldi R24,770
	ldi R25,3
	std y+25,R25
	std y+24,R24
	.dbline 996
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 998
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 999
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 1000
;  *(Current_Message + 2) = OID2;
	ldd R0,y+42
	sts _Current_Message+2,R0
	.dbline 1001
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1002
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1003
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1004
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1005
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1006
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1007
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1008
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L591
L590:
	.dbline 1009
;  while (i < string_length_parameter){
	.dbline 1010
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
	.dbline 1011
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 1012
; 	   }
L591:
	.dbline 1009
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L590
X143:
	.dbline 1013
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1014
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1015
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1016
;  *(Current_Message + 11 + string_length_parameter + 3) = P24_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1017
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1018
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1019
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L602
L601:
	.dbline 1020
;  while (j < P24_ENTRIES){
	.dbline 1022
;  	  
; 	  WDR();
	wdr
	.dbline 1023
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
	.dbline 1024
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
	.dbline 1025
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
	.dbline 1026
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L605
L604:
	.dbline 1027
; 	  while (i < string_length_entries[j]){
	.dbline 1028
;  	   		WDR();
	wdr
	.dbline 1029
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
	.dbline 1030
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 1031
; 	   		}
L605:
	.dbline 1027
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
	brge X146
	xjmp L604
X146:
X144:
	.dbline 1032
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
	.dbline 1033
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1034
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 1035
;  	  }
L602:
	.dbline 1020
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X147
	xjmp L601
X147:
X145:
	.dbline 1037
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1038
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1040
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1041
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
L563:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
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
	.dbsym l OID2 42 c
	.dbsym l OID1 40 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24_RESPONSE _MESSAGE_CREATOR_PARAMETER_24_RESPONSE fV
;             p4 -> R12,R13
;             p1 -> R20,R21
;             p3 -> R14,R15
;             p2 -> R10,R11
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_24_RESPONSE::
	xcall push_xgsetF0FC
	sbiw R28,2
	.dbline -1
	.dbline 1077
; }
; /******************************************************************************
; #define P24_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_24(unsigned char OID1, unsigned char OID2)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "SDI Input";
;  
;  string_length = strlen(p);
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = OID1;
;  *(Current_Message + 2) = OID2;
;  *(Current_Message + 4) = version_number;
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
;  *(Current_Message + 6) = 0;
;  *(Current_Message + 7) = ACCESS_READONLY;
;  *(Current_Message + 8) = 0;
;  *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
;  *(Current_Message + 10) = string_length + 1;
;  while (i < string_length){
;  	   *(Current_Message + 11 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 11 + string_length) = NULL;
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
;  *(Current_Message + 11 + string_length + 2) = 0;
;  *(Current_Message + 3) = string_length + 7 + 3;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24_RESPONSE(void)
; {
	.dbline 1078
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1079
;  char *p1 = "Locked <#00FF00>";
	ldi R20,<L614
	ldi R21,>L614
	.dbline 1080
;  char *p2 = "HD <#00FF00>";
	ldi R24,<L615
	ldi R25,>L615
	movw R10,R24
	.dbline 1081
;  char *p3 = "SD <#00FF00>";
	ldi R24,<L616
	ldi R25,>L616
	movw R14,R24
	.dbline 1082
;  char *p4 = "Unlocked <#FF0000>";
	ldi R24,<L617
	ldi R25,>L617
	movw R12,R24
	.dbline 1086
;  char *p;
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1087
;  *(Current_Message + 1) = 2;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1088
;  *(Current_Message + 2) = 4;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1090
;  
;  if (sdi_format == HD_FORMAT){
	lds R24,_sdi_format
	cpi R24,2
	brne L620
X148:
	.dbline 1090
	.dbline 1091
;  	p = p2;
	.dbline 1092
; 	}
	xjmp L621
L620:
	.dbline 1093
;  else if (sdi_format == SD_FORMAT){
	lds R24,_sdi_format
	cpi R24,1
	brne L622
X149:
	.dbline 1093
	.dbline 1094
;  	p = p3;
	movw R10,R14
	.dbline 1095
; 	}
	xjmp L623
L622:
	.dbline 1096
;  else if (sdi_format == NO_LOCK){
	lds R2,_sdi_format
	tst R2
	brne L624
X150:
	.dbline 1096
	.dbline 1097
;  	p = p4;
	movw R10,R12
	.dbline 1098
; 	}
	xjmp L625
L624:
	.dbline 1099
;  else{
	.dbline 1100
;  	p = p1;
	movw R10,R20
	.dbline 1101
; 	}
L625:
L623:
L621:
	.dbline 1103
;  
;  string_length = strlen(p);
	movw R16,R10
	xcall _strlen
	movw R20,R16
	.dbline 1104
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L628
L627:
	.dbline 1106
;  
;  while (i < string_length){
	.dbline 1107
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
	.dbline 1108
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1109
; 	   }
L628:
	.dbline 1106
	cp R22,R20
	cpc R23,R21
	brlt L627
X151:
	.dbline 1110
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1112
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1113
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
L613:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p4 12 pc
	.dbsym r p1 20 pc
	.dbsym r p3 14 pc
	.dbsym r p2 10 pc
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1118
;  
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1120
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 1122
;  
;  WDR();
	wdr
	.dbline 1124
;  
;  SAVE_DATA(14, smpte_alarm_enabled); 
	lds R18,_smpte_alarm_enabled
	ldi R16,14
	xcall _SAVE_DATA
	.dbline 1126
;  
;  WDR();
	wdr
	.dbline -2
L634:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1130
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1131
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L636
X152:
	.dbline 1131
	.dbline 1133
;  	
; 	WDR();
	wdr
	.dbline 1134
; 	smpte_alarm_enabled = EEPROMread(14);
	ldi R16,14
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _smpte_alarm_enabled,R16
	.dbline 1135
;     WDR();
	wdr
	.dbline 1136
; 	}
L636:
	.dbline -2
L635:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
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
_MenuName3::
	.blkb 4
	.dbsym e MenuName3 _MenuName3 S[.1]
_MenuName2::
	.blkb 4
	.dbsym e MenuName2 _MenuName2 S[.1]
_MenuName1::
	.blkb 4
	.dbsym e MenuName1 _MenuName1 S[.1]
_MenuName0::
	.blkb 4
	.dbsym e MenuName0 _MenuName0 S[.1]
_MenuName::
	.blkb 4
	.dbsym e MenuName _MenuName S[.1]
_MenuSet2::
	.blkb 4
	.dbsym e MenuSet2 _MenuSet2 S[.1]
_MenuSet1::
	.blkb 4
	.dbsym e MenuSet1 _MenuSet1 S[.1]
_MenuSet::
	.blkb 4
	.dbsym e MenuSet _MenuSet S[.1]
_Menu4OID::
	.blkb 4
	.dbsym e Menu4OID _Menu4OID S[.1]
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
_Parameter38::
	.blkb 4
	.dbsym e Parameter38 _Parameter38 S[.1]
_Parameter39::
	.blkb 4
	.dbsym e Parameter39 _Parameter39 S[.1]
_Parameter37::
	.blkb 4
	.dbsym e Parameter37 _Parameter37 S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
_Parameter35::
	.blkb 4
	.dbsym e Parameter35 _Parameter35 S[.1]
_Parameter34::
	.blkb 4
	.dbsym e Parameter34 _Parameter34 S[.1]
_Parameter33::
	.blkb 4
	.dbsym e Parameter33 _Parameter33 S[.1]
_Parameter32::
	.blkb 4
	.dbsym e Parameter32 _Parameter32 S[.1]
_Parameter31::
	.blkb 4
	.dbsym e Parameter31 _Parameter31 S[.1]
_Parameter2A::
	.blkb 4
	.dbsym e Parameter2A _Parameter2A S[.1]
_Parameter29::
	.blkb 4
	.dbsym e Parameter29 _Parameter29 S[.1]
_Parameter28::
	.blkb 4
	.dbsym e Parameter28 _Parameter28 S[.1]
_Parameter27::
	.blkb 4
	.dbsym e Parameter27 _Parameter27 S[.1]
_Parameter26::
	.blkb 4
	.dbsym e Parameter26 _Parameter26 S[.1]
_Parameter25::
	.blkb 4
	.dbsym e Parameter25 _Parameter25 S[.1]
_Parameter24::
	.blkb 4
	.dbsym e Parameter24 _Parameter24 S[.1]
_Parameter23::
	.blkb 4
	.dbsym e Parameter23 _Parameter23 S[.1]
_Parameter22::
	.blkb 4
	.dbsym e Parameter22 _Parameter22 S[.1]
_Parameter21::
	.blkb 4
	.dbsym e Parameter21 _Parameter21 S[.1]
_Current_Message_Parameter::
	.blkb 4
	.dbsym e Current_Message_Parameter _Current_Message_Parameter S[.1]
_Current_Message::
	.blkb 260
	.dbsym e Current_Message _Current_Message A[260:260]c
_pss::
	.blkb 1
	.dbsym e pss _pss c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L617:
	.blkb 19
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,32,60,35,'F,'F,48,48,48
	.byte 48,62,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L616:
	.blkb 13
	.area idata
	.byte 'S,'D,32,60,35,48,48,'F,'F,48,48,62,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L615:
	.blkb 13
	.area idata
	.byte 'H,'D,32,60,35,48,48,'F,'F,48,48,62,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L614:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,32,60,35,48,48,'F,'F,48,48,62
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L577:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L572:
	.blkb 3
	.area idata
	.byte 'S,'D,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L567:
	.blkb 3
	.area idata
	.byte 'H,'D,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L565:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L564:
	.blkb 10
	.area idata
	.byte 'S,'D,'I,32,'I,'n,'p,'u,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L530:
	.blkb 8
	.area idata
	.byte 'E,'n,'a,'b,'l,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L526:
	.blkb 9
	.area idata
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
L524:
	.blkb 21
	.area idata
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6203\Software\atmel\working\Dashboard.c
; 
; }
; 	  					
