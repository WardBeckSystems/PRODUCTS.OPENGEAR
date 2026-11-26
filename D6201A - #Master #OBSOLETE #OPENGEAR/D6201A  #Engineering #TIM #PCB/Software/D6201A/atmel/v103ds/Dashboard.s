	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_restore_occurred::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e restore_occurred _restore_occurred c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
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
_Menu1OID_Message::
	.byte 0,1
	.byte 0,3
	.byte 4,0
	.byte 3,2
	.byte 3,5
	.byte 3,6
	.dbsym e Menu1OID_Message _Menu1OID_Message A[12:12]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,3
	.byte 4,0
	.byte 3,2
	.byte 3,5
	.byte 3,6
	.dbsym e Menu3OID_Message _Menu3OID_Message A[12:12]kc
_Menu2OID_Message::
	.byte 0,0
	.byte 1,3
	.byte 2,1
	.byte 2,2
	.byte 6,2
	.dbsym e Menu2OID_Message _Menu2OID_Message A[10:10]kc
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
	.byte 0,13
	.byte 2,1
	.byte 2,2
	.byte 3,2
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,7
	.byte 3,1
	.byte 4,0
	.byte 1,4
	.byte 3,6
	.byte 6,2
	.byte 6,1
	.byte 255,5
	.byte 255,6
	.byte 2,3
	.byte 3,3
	.byte 3,5
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[40:40]kc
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
_Menu0OID_Message::
	.byte 0,0
	.byte 0,5
	.byte 1,5
	.byte 1,7
	.byte 1,2
	.byte 1,11
	.byte 1,4
	.dbsym e Menu0OID_Message _Menu0OID_Message A[14:14]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,7
	.byte 'D,54
	.byte 50,48
	.byte 49,'A
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,7
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,52
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.blkb 2
	.area idata
	.byte 'd,'s
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e ParamSoftwareRev_Message _ParamSoftwareRev_Message A[11:11]c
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
	.byte 0,1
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
	.byte 0,1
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
	.byte 0,1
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
	.byte 0,1
	.byte 13,'S
	.byte 'o,'f
	.byte 't,'w
	.byte 'a,'r
	.byte 'e,32
	.byte 'R,'e
	.byte 'v,0
	.byte 0,0
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]kc
_ParamName_Message::
	.byte 0,1
	.byte 7,44
	.byte 'U,'n
	.byte 'b,'a
	.byte 'l,'a
	.byte 'n,'c
	.byte 'e,'d
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'A
	.byte 'u,'d
	.byte 'i,'o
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
	.dbsym e ParamName_Message _ParamName_Message A[48:48]kc
_Parameter21_Message::
	.byte 0,2
	.byte 1,'r
	.byte 0,2
	.byte 2,0
	.byte 0,1
	.byte 12,'C
	.byte 'a,'r
	.byte 'd,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 94,5
	.byte 0,0
	.byte 3,'O
	.byte 'K,0
	.byte 1,2
	.byte 18,'N
	.byte 'o,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'L,'o
	.byte 'c,'k
	.byte 0,2
	.byte 1,18
	.byte 'N,'o
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 32,'L
	.byte 'o,'c
	.byte 'k,0
	.byte 3,1
	.byte 20,'A
	.byte 'E,'S
	.byte 50,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,4
	.byte 1,19
	.byte 'V,'o
	.byte 'i,'c
	.byte 'e,'o
	.byte 'v,'e
	.byte 'r,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter21_Message _Parameter21_Message A[119:119]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
	.area lit(rom, con, rel)
_Parameter24_Message::
	.byte 0,2
	.byte 4,'t
	.byte 0,2
	.byte 2,0
	.byte 0,1
	.byte 12,'C
	.byte 'a,'r
	.byte 'd,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 96,5
	.byte 0,0
	.byte 3,'O
	.byte 'K,0
	.byte 1,2
	.byte 18,'N
	.byte 'o,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'L,'o
	.byte 'c,'k
	.byte 0,2
	.byte 1,20
	.byte 'A,'E
	.byte 'S,49
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 3,1
	.byte 20,'A
	.byte 'E,'S
	.byte 50,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,4
	.byte 1,19
	.byte 'V,'o
	.byte 'i,'c
	.byte 'e,'o
	.byte 'v,'e
	.byte 'r,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter24_Message _Parameter24_Message A[121:121]kc
_Parameter22_Message::
	.byte 0,2
	.byte 2,'N
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 10,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,2
	.byte 61,4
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
	.byte 0,3
	.byte 15,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,45
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,0
	.byte 0,2
	.byte 17,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,45
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'A,'C
	.byte 51,0
	.dbsym e Parameter22_Message _Parameter22_Message A[84:84]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e aes1_lock _aes1_lock c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
	.area lit(rom, con, rel)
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e save_settings _save_settings c
	.area lit(rom, con, rel)
_Parameter40_Message::
	.byte 0,4
	.byte 0,38
	.byte 2,2
	.byte 2,1
	.byte 0,8
	.byte 12,'S
	.byte 'M,'P
	.byte 'T,'E
	.byte 32,'A
	.byte 'l,'a
	.byte 'r,'m
	.byte 0,2
	.byte 17,2
	.byte 0,0
	.byte 5,'S
	.byte 'a,'v
	.byte 'e,0
	.byte 0,1
	.byte 5,'S
	.byte 'a,'v
	.byte 'e,0
	.dbsym e Parameter40_Message _Parameter40_Message A[42:42]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
	.area lit(rom, con, rel)
_Parameter32_Message::
	.byte 0,3
	.byte 2,43
	.byte 2,2
	.byte 2,1
	.byte 0,9
	.byte 10,'E
	.byte 'q,'u
	.byte 'a,'l
	.byte 'i,'z
	.byte 'e,'r
	.byte 0,2
	.byte 24,2
	.byte 0,1
	.byte 8,'E
	.byte 'n,'a
	.byte 'b,'l
	.byte 'e,'d
	.byte 0,0
	.byte 0,9
	.byte 'D,'i
	.byte 's,'a
	.byte 'b,'l
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter32_Message _Parameter32_Message A[47:47]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e eq1_active _eq1_active c
_peq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbsym e peq1_active _peq1_active c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbfunc e DATA_SETUP _DATA_SETUP fV
;           temp -> R20
	.even
_DATA_SETUP::
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 270
; // Dashboard.c
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; #include "Ross Video/eeprom.h"
; 
; unsigned char dashboard_enabled = YES;
; unsigned char restore_occurred = NO;
; 
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
; char restore_start, restore_stop;
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; #ifdef AES2_AVAILABLE
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 0x02, 3,3, 3, 5, 3,1,3,6};
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 3, 0x03, 0x02, 3,3, 3, 5, 3,6};
; const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 0x02, 0x02, 2,3};
; //const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x04, 0x02, 0x02, 2,3};
; #endif
; #ifndef AES2_AVAILABLE
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 3, 4, 0, 0x03, 0x02, 3, 5,3,6};
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 3, 4, 0, 0x03, 0x02, 3, 5,3,6};
; const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 2,2,6,2}; 
; //const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 2, 0x02, 0x04, 2,2}; 
; #endif
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; #ifdef AES2_AVAILABLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 14, 0x02, 0x01, 2,2,
; 	 					    0x03, 0x02, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B, 
; 							0x01, 0x07, 3,1, 4, 0, 0x01, 0x04,3,6,
; 							0x06, 0x01, 0xFF, 0x05, 0xFF, 0x06,
; 							2,3, 3,3, 3,5 }; 
; #endif
; #ifndef AES2_AVAILABLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 13, 0x02, 0x01, 2,2,
; 	 					    0x03, 0x02, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B, 
; 							0x01, 0x07, 3,1, 4, 0, 0x01, 0x04, 3,6, 6,2,
; 							0x06, 0x01, 0xFF, 0x05, 0xFF, 0x06,
; 							2,3, 3,3, 3,5 }; 
; #endif
; /*#ifndef SMPTE_ALARM							
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 11, 0x02, 0x04, 2,2,
; 	 					    0x03, 0x02, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B, 
; 							0x01, 0x07, 3,1, 4, 0, 0x01, 0x04,3,6,
; 							
; 							2,3, 3,3, 3,5 }; 
; #endif
; */							
; #ifdef WARD_BECK
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO1, chA, NULL};
; #endif
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 11, chA, chD, chA, DASH, NO8, NO4, NO0, NO1, DASH, chA, NULL};
; #endif
; #ifdef COBALT
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, chi, chg, chi, cht, cha, chl, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 5, NO9, NO2, NO5, NO1, NULL};
; #endif
; 
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 7, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, chd, chs, NULL};
; const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; 							
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; 
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x07, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; 
; // Manufacturer Name
; const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
; 							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 							
; const char ParamName_Message[] = {0x00, 0x01, 0x07, 44, 
; 	 					 chU, chn, chb, cha, chl, cha, chn, chc, che, chd, SPACE, 
; 						 chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE,
; 						 chD, chi, chs, cht, chr, chi, chb, chu, cht, chi, cho, chn, SPACE,
; 						 chA, chm, chp, chl, chi, chf, chi, che, chr, NULL};
; 
; 
; // CARD STATUS
; const char Parameter21_Message[] = {0x00, 2, 1, 114, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 94, 5, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
; 							0x02, 0x01, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL, 
; 							0x03, 0x01, 20, chA, chE, chS, NO2, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							0x04, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL
; 							};
; 
; unsigned char signal_status_change = YES;
; 
; const char Parameter24_Message[] = {0x00, 2, 4, 116, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 96, 5, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
; 							0x02, 0x01, 20, chA, chE, chS, NO1, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 20, chA, chE, chS, NO2, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							0x04, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL
; 							};
; 
; //unsigned char signal_status_change = YES;
; 
; #ifndef AES2_AVAILABLE
; // AES AUDIO OIDS
; // AES1 INPUT
; const char Parameter22_Message[] = {0x00, 2, 2, 78, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 61, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; unsigned char aes1_lock = NO; 
; unsigned char paes1_lock = NO; 
; #endif
; 							
; #ifdef AES2_AVAILABLE
; // AES AUDIO OIDS
; // AES1 INPUT
; const char Parameter22_Message[] = {0x00, 2, 2, 84, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; unsigned char aes1_lock = NO; 
; unsigned char paes1_lock = NO; 
; 
; // AES2 INPUT
; const char Parameter23_Message[] = {0x00, 2, 3, 84, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; unsigned char aes2_lock = NO;
; unsigned char paes2_lock = NO;
; 
; #endif
; 					
; // READWRITE OIDS
; // SET AND SAVE 
; const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_PROMPT, 9, chS, che, cht, cht, chi, chn, chg, chs,
; 							NULL, CHOICE_CONSTRAINT, 9, 1, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL};
; 							
; unsigned char save_settings = NO;
; 
; // SET AND SAVE 
; const char Parameter40_Message[] = {0x00, 4, 0, 38, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_CHECKBOX, 
; 							12, chS, chM, chP, chT, chE, SPACE, chA, chl, cha, chr, chm, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL,
; 							0x00, 0x01, 5, chS, cha, chv, che, NULL,
; 							};
; 							
; unsigned char smpte_alarm_enabled = NO;
; 
; #ifndef AES2_AVAILABLE
; // EQUALIZER1 
; const char Parameter32_Message[] = {0x00, 3, 2, 43, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 10, chE, chq, chu, cha, chl, chi, chz, che, chr, NULL, CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							};
; 
; unsigned char eq1_active = NO;
; unsigned char peq1_active = NO;
; #endif
; 
; #ifdef AES2_AVAILABLE
; // EQUALIZER1 
; const char Parameter32_Message[] = {0x00, 3, 2, 38, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chE, chQ, SPACE, NO1, NULL, CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; unsigned char eq1_active = NO;
; unsigned char peq1_active = NO;
; 
; // EQUALIZER2 
; const char Parameter33_Message[] = {0x00, 3,3, 38, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chE, chQ, SPACE, NO2, NULL, CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; unsigned char eq2_active = NO;
; unsigned char peq2_active = NO;
; #endif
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
; MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24, Parameter32, Parameter33, Parameter35, Parameter31, Parameter36;
; MultiFrameMessage ParamOIDS, Parameter40;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
; MultiFrameMessage MenuName, MenuName0, MenuName1;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void CAN_TX_TIMER(void);
; 
; void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void);
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_21(void);
; void MESSAGE_CREATOR_PARAMETER_40(void);
; void MESSAGE_CREATOR_PARAMETER_61(void);
; void MESSAGE_CREATOR_PARAMETER_FF09(void);
; void MESSAGE_CREATOR_PARAMETER_FF05(void);
; void MESSAGE_CREATOR_PARAMETER_62(void);
; 
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 273
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 274
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 275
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
	.dbline 277
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 278
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 279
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
	.dbline 281
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 282
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 283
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
	.dbline 285
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 286
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 287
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
	.dbline 289
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 290
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 291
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
	.dbline 293
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 294
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 295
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
	.dbline 297
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,12
	.dbline 298
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 299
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
	.dbline 301
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,10
	.dbline 302
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 303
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
	.dbline 305
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,12
	.dbline 306
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 307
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
	.dbline 309
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,40
	.dbline 310
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 311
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
	.dbline 313
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,119
	.dbline 314
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 315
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
	.dbline 317
;    
;    temp = sizeof(Parameter24_Message);
	ldi R20,121
	.dbline 318
;    Parameter24.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24+1,R3
	sts _Parameter24,R2
	.dbline 319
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
	.dbline 321
;    
;    temp = sizeof(Parameter40_Message);
	ldi R20,42
	.dbline 322
;    Parameter40.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter40+1,R3
	sts _Parameter40,R2
	.dbline 323
;    Parameter40.CRC = getMessageCrc(Parameter40_Message, Parameter40.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter40
	lds R19,_Parameter40+1
	ldi R16,<_Parameter40_Message
	ldi R17,>_Parameter40_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter40+2+1,R11
	sts _Parameter40+2,R10
	.dbline 325
;    
;    temp = sizeof(Parameter22_Message);
	ldi R20,84
	.dbline 326
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 327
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
	.dbline 339
; 
; #ifdef AES2_AVAILABLE
;    temp = sizeof(Parameter23_Message);
;    Parameter23.length = temp;
;    Parameter23.CRC = getMessageCrc(Parameter23_Message, Parameter23.length, 0);
;    
;    temp = sizeof(Parameter33_Message);
;    Parameter33.length = temp;
;    Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
; #endif
;    
;    temp = sizeof(Parameter32_Message);
	ldi R20,47
	.dbline 340
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 341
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
	.dbline 343
;    
;    temp = sizeof(Parameter35_Message);
	ldi R20,52
	.dbline 344
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 345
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
	.dbline 347
;   
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 348
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 349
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
	.dbline 351
;   
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 352
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 353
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
	.dbline 355
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 356
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 357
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
	.dbline 359
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 360
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 361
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
	.dbline 363
;    
;    WDR();
	wdr
	.dbline 365
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 366
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 367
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
	.dbline 369
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 370
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 371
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
	.dbline 373
;    
;    WDR();
	wdr
	.dbline 375
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,48
	.dbline 376
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 377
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
	.dbline 379
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 380
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 381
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
	.dbline 383
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 384
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 385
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
	.dbline 387
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 388
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 389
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
	.dbline 391
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 392
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 393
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
	.dbline 395
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,11
	.dbline 396
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 397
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
L3:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 402
;   	   
; }
; /*************************************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 403
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X8
	xjmp L33
X8:
X0:
	.dbline 403
	.dbline 404
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L35
X1:
	.dbline 404
	.dbline 405
;  	   parameter_refresh = AES1_LOCK;
	clr R2
	sts _parameter_refresh,R2
	.dbline 406
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 407
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 408
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 409
; 	   }
	xjmp L36
L35:
	.dbline 423
; #ifdef AES2_AVAILABLE
;  	else if (aes2_lock != paes2_lock){
;  	   parameter_refresh = AES2_LOCK;
; 	   parameter_change = YES;
; 	   paes2_lock = aes2_lock;
; 	   signal_status_change = YES;
; 	   }
; 	else if (eq2_active != peq2_active){
;  	   parameter_refresh = EQ2_ENABLE;
; 	   parameter_change = YES;
; 	   peq2_active = eq2_active;
; 	   }
; #endif
;  	else if (eq1_active != peq1_active){
	lds R2,_peq1_active
	lds R3,_eq1_active
	cp R3,R2
	breq L37
X2:
	.dbline 423
	.dbline 424
;  	   parameter_refresh = EQ1_ENABLE;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 425
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 426
; 	   peq1_active = eq1_active;
	mov R2,R3
	sts _peq1_active,R2
	.dbline 427
; 	   }
	xjmp L38
L37:
	.dbline 428
; 	else if (tone_generation != ptone_generation){
	lds R2,_ptone_generation
	lds R3,_tone_generation
	cp R3,R2
	breq L39
X3:
	.dbline 428
	.dbline 429
;  	   parameter_refresh = TONE_GENERATION;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 430
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 431
; 	   ptone_generation = tone_generation;
	mov R2,R3
	sts _ptone_generation,R2
	.dbline 432
; 	   }
	xjmp L40
L39:
	.dbline 433
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L41
X4:
	.dbline 433
	.dbline 434
; 	   parameter_refresh = SIGNAL_STATUS;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 435
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 436
; 	   signal_status_change = NO;
	clr R2
	sts _signal_status_change,R2
	.dbline 437
; 	   }
	xjmp L42
L41:
	.dbline 438
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L43
X5:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L43
X6:
	.dbline 438
	.dbline 439
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,2
	brne L45
X7:
	.dbline 440
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L46
L45:
	.dbline 442
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L46:
	.dbline 443
; 	   }
L43:
L42:
L40:
L38:
L36:
	.dbline 444
;  	}
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 449
; }
;  
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 450
;  if ((completed_CAN_tx == YES) && (restore_start == NO)){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X27
	xjmp L48
X27:
X9:
	lds R2,_restore_start
	tst R2
	breq X28
	xjmp L48
X28:
X10:
	.dbline 450
	.dbline 451
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 452
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L50
X11:
	lds R2,_start_parameter_dump
	tst R2
	brne L50
X12:
	.dbline 452
	.dbline 454
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 455
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 457
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 458
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 459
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
	.dbline 461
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
	.dbline 464
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 465
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 466
; 	   	  }
	xjmp L49
L50:
	.dbline 467
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X29
	xjmp L53
X29:
X13:
	.dbline 467
	.dbline 468
;     		COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 469
; 			COM_ERROR_LED_OFF;
	cbi 0x5,1
	.dbline 470
; 			destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 471
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 473
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R2,_parameter_refresh
	tst R2
	breq X30
	xjmp L55
X30:
X14:
	.dbline 473
	.dbline 492
; /*			   flags = 2;
; 			   destination_address = GEAR_CONTROLLER;
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
; 			   message_type = CANMSG_GET_PARAM;
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
; 			   MOb_buffer[mob_temp].buffer[1] = 2;
; 			   MOb_buffer[mob_temp].buffer[2] = 2;
; 			   
; 			   if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE();
; 				 create_message = NO;
; 				 }
; 				 
; 			   frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	   if (flags == 1)
; 			  	 create_message = YES;*/
; 			   
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 493
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 494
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
	.dbline 496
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
	.dbline 497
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
	.dbline 499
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
	.dbline 501
; 		 	   // value
; 		 	   if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  // AES1
	lds R2,_aes1_lock
	tst R2
	brne L64
X15:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L64
X16:
	.dbline 501
	.dbline 502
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
	.dbline 503
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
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
	.dbline 504
; 			   	  }
	xjmp L56
L64:
	.dbline 505
; 			   else if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled != YES)){  // AES1
	lds R2,_aes1_lock
	tst R2
	brne L70
X17:
	lds R24,_smpte_alarm_enabled
	cpi R24,1
	breq L70
X18:
	.dbline 505
	.dbline 506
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
	.dbline 507
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 508
; 			   	  }
	xjmp L56
L70:
	.dbline 509
; 			   else{
	.dbline 510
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
	.dbline 511
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 512
; 			   	  }
	.dbline 514
; 			  
; 		 	   }
	xjmp L56
L55:
	.dbline 536
; #ifdef AES2_AVAILABLE
; 			else if (parameter_refresh == AES2_LOCK){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 			   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (aes2_lock != NO_LOCK){  // AES1
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   	  }
; 			   }
; #endif
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X31
	xjmp L80
X31:
X19:
	.dbline 536
	.dbline 537
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 538
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 539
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
	.dbline 541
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
	.dbline 542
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
	.dbline 544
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
	.dbline 546
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L89
X20:
	.dbline 546
	.dbline 547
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
	.dbline 548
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
	.dbline 549
; 			   	  }
	xjmp L81
L89:
	.dbline 550
; 			   else{
	.dbline 551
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
	.dbline 552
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
	.dbline 553
; 			   	  }
	.dbline 554
; 			   }
	xjmp L81
L80:
	.dbline 576
; #ifdef AES2_AVAILABLE
; 			else if (parameter_refresh == EQ2_ENABLE){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   if (eq2_active == YES){  // EQ1
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; 			   	  }
; 			   else{
; 			      MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; 			   	  }
; 			   }
; #endif
; 			else if (parameter_refresh == TONE_GENERATION){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X32
	xjmp L99
X32:
X21:
	.dbline 576
	.dbline 577
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 579
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 580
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
	.dbline 582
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
	.dbline 583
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
	.dbline 585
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
	.dbline 587
; 		 	   // value
; 		 	   if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L108
X22:
	.dbline 587
	.dbline 588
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
	.dbline 589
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
	.dbline 590
; 			   	  }
	xjmp L100
L108:
	.dbline 591
; 			   else{
	.dbline 592
; 			      tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 593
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
	.dbline 594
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
	.dbline 595
; 			   	  }
	.dbline 596
; 			   }
	xjmp L100
L99:
	.dbline 598
; 			
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R24,_parameter_refresh
	cpi R24,2
	breq X33
	xjmp L118
X33:
X23:
	.dbline 598
	.dbline 599
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 600
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 601
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 602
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
	.dbline 605
; 		 		 // OID for which the value will be provided
; 		 		 #ifdef SMPTE_ALARM
; 				 MOb_buffer[MOB_buffer_free].buffer[1] = 2; //0x02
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
	.dbline 606
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 1; //0x02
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
	.dbline 614
; 				 #endif
; 				 #ifndef SMPTE_ALARM
; 				 MOb_buffer[MOB_buffer_free].buffer[1] = 2; //0x02
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 4; //0x02
; 				 #endif
; 				 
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
	.dbline 620
; 		 		 // value
; #ifdef AES2_AVAIABLE
; 				 if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (smpte_alarm_enabled)){  
; #endif
; #ifndef AES2_AVAILABLE
; 				 if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L127
X24:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L127
X25:
	.dbline 620
	.dbline 622
; #endif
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
	.dbline 623
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 no lock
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
	.dbline 624
; 			   	 	}
	xjmp L128
L127:
	.dbline 625
; 				 else{
	.dbline 626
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
	.dbline 627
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
	.dbline 628
; 			   	 	}
L128:
	.dbline 629
; 			     }
L118:
L100:
L81:
L56:
	.dbline 630
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 631
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 633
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
	.dbline 636
; 			//start_parameter_dump = YES;
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 637
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 638
; 	   		}
	xjmp L49
L53:
	.dbline 639
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L49
X26:
	.dbline 639
	.dbline 640
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 642
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 643
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 645
; 	   
; 			}
	.dbline 647
; 	   
; 	}
	xjmp L49
L48:
	.dbline 648
;  else{
	.dbline 649
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 650
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 651
; 	 }
L49:
	.dbline -2
L47:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L972:
	.word `L965
	.word `L140
	.word `L140
	.word `L957
	.word `L140
	.word `L143
	.word `L150
	.word `L158
	.word `L140
	.word `L280
	.word `L564
	.word `L140
	.word `L140
	.word `L140
	.word `L140
	.word `L140
	.word `L881
	.word `L891
	.word `L915
	.word `L935
	.word `L140
	.word `L140
	.word `L959
	.word `L961
	.word `L963
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 655
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 656
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 657
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	brge X172
	xjmp L140
X172:
X34:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X173
	xjmp L140
X173:
X35:
	ldi R24,<L972
	ldi R25,>L972
	movw R30,R20
	subi R30,64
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
	.dbline 657
L143:
	.dbline 659
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 661
; 		 //initial_start = YES; 		   // TRAP RESTART has been acknowledged
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 662
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 663
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 666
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
	.dbline 668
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
	.dbline 669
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
	.dbline 672
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L141
L150:
	.dbline 674
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 676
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
	brne L151
X37:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L151
X38:
	.dbline 676
	.dbline 677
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
	.dbline 678
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 679
; 			}
	xjmp L141
L151:
	.dbline 680
; 		 else{
	.dbline 682
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 683
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 685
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
	.dbline 686
; 		 	 }
	.dbline 687
; 		 break;
	xjmp L141
L158:
	.dbline 689
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 690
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
	breq X174
	xjmp L159
X174:
X39:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L159
X40:
	.dbline 690
	.dbline 691
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L165
X41:
	.dbline 691
	.dbline 692
; 			  	 MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 693
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 694
; 				 }
L165:
	.dbline 696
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
	.dbline 697
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 699
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X175
	xjmp L141
X175:
X42:
	.dbline 700
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 701
; 		 	}
	xjmp L141
L159:
	.dbline 702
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
	brne L169
X43:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L169
X44:
	.dbline 702
	.dbline 703
; 		 	frame_count = MultiFrameMessageTransmission(Parameter24, Parameter24_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter24_Message
	ldi R19,>_Parameter24_Message
	ldi R24,<_Parameter24
	ldi R25,>_Parameter24
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 704
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 705
; 		 	}
	xjmp L141
L169:
	.dbline 706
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
	breq X176
	xjmp L175
X176:
X45:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L175
X46:
	.dbline 706
	.dbline 707
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L181
X47:
	.dbline 707
	.dbline 708
; 			  	 MESSAGE_CREATOR_PARAMETER_22(2,2);
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 709
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 710
; 				 }
L181:
	.dbline 712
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
	.dbline 713
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 715
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X177
	xjmp L141
X177:
X48:
	.dbline 716
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 717
; 		 	}
	xjmp L141
L175:
	.dbline 728
; #ifdef AES2_AVAILABLE
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter23, Parameter23_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif
;   		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	brne L185
X49:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L185
X50:
	.dbline 728
	.dbline 729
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
	.dbline 730
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 731
; 		 	}
	xjmp L141
L185:
	.dbline 732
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
	brne L191
X51:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L191
X52:
	.dbline 732
	.dbline 733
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
	.dbline 734
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 735
; 		 	}
	xjmp L141
L191:
	.dbline 736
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
	brne L197
X53:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L197
X54:
	.dbline 736
	.dbline 737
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
	.dbline 738
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 739
; 		 	}
	xjmp L141
L197:
	.dbline 740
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
	brne L203
X55:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L203
X56:
	.dbline 740
	.dbline 741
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
	.dbline 742
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 743
; 		 	}
	xjmp L141
L203:
	.dbline 744
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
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
	breq X178
	xjmp L209
X178:
X57:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L209
X58:
	.dbline 744
	.dbline 745
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L215
X59:
	.dbline 745
	.dbline 746
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 747
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 748
; 				 }
L215:
	.dbline 750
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
	.dbline 751
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 753
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X179
	xjmp L141
X179:
X60:
	.dbline 754
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 755
; 		 	}
	xjmp L141
L209:
	.dbline 756
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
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
	breq X180
	xjmp L219
X180:
X61:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L219
X62:
	.dbline 756
	.dbline 757
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L225
X63:
	.dbline 757
	.dbline 758
; 			  	 MESSAGE_CREATOR_PARAMETER_61();
	xcall _MESSAGE_CREATOR_PARAMETER_61
	.dbline 759
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 760
; 				 }
L225:
	.dbline 762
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
	.dbline 763
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 765
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X181
	xjmp L141
X181:
X64:
	.dbline 766
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 767
; 		 	}
	xjmp L141
L219:
	.dbline 768
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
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
	breq X182
	xjmp L229
X182:
X65:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L229
X66:
	.dbline 768
	.dbline 769
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L235
X67:
	.dbline 769
	.dbline 770
; 			  	 MESSAGE_CREATOR_PARAMETER_62();
	xcall _MESSAGE_CREATOR_PARAMETER_62
	.dbline 771
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 772
; 				 }
L235:
	.dbline 774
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
	.dbline 775
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 777
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X183
	xjmp L141
X183:
X68:
	.dbline 778
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 779
; 		 	}
	xjmp L141
L229:
	.dbline 780
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X184
	xjmp L239
X184:
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L239
X70:
	.dbline 780
	.dbline 781
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L245
X71:
	.dbline 781
	.dbline 782
; 			  	 MESSAGE_CREATOR_PARAMETER_FF05();
	xcall _MESSAGE_CREATOR_PARAMETER_FF05
	.dbline 783
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 784
; 				 }
L245:
	.dbline 786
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
	.dbline 787
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 789
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X185
	xjmp L141
X185:
X72:
	.dbline 790
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 791
; 		 	}
	xjmp L141
L239:
	.dbline 792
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
	brne L249
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L249
X74:
	.dbline 792
	.dbline 793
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
	.dbline 794
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 795
; 		 	}
	xjmp L141
L249:
	.dbline 796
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
	brne L255
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L255
X76:
	.dbline 796
	.dbline 797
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
	.dbline 798
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 799
; 		 	}
	xjmp L141
L255:
	.dbline 800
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
	brne L261
X77:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L261
X78:
	.dbline 800
	.dbline 801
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
	.dbline 802
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 803
; 		 	}
	xjmp L141
L261:
	.dbline 804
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
	brne L267
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L267
X80:
	.dbline 804
	.dbline 805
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
	.dbline 806
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 807
; 		 	}
	xjmp L141
L267:
	.dbline 808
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
	brne L273
X81:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L273
X82:
	.dbline 808
	.dbline 809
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
	.dbline 810
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 811
; 		 	}
	xjmp L141
L273:
	.dbline 812
; 		 else{
	.dbline 814
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 815
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 817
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
	.dbline 818
; 		 	 }
	.dbline 819
; 		 break;
	xjmp L141
L280:
	.dbline 821
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 822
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
	breq X186
	xjmp L281
X186:
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X187
	xjmp L281
X187:
X84:
	.dbline 822
	.dbline 833
; /*		 	if (create_message == YES){
; 			  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE();
; 				 create_message = NO;
; 				 }
; 				 
; 			  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	  mob_temp = MOB_index;
; 			  
; 			  if (flags == 1)
; 			  	 create_message = YES;*/
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 834
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 835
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
	.dbline 837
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
	.dbline 838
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
	.dbline 840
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
	.dbline 842
; 		 	   // value
; 		 	   if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  // AES1
	lds R2,_aes1_lock
	tst R2
	brne L294
X85:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L294
X86:
	.dbline 842
	.dbline 843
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
	.dbline 844
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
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
	.dbline 845
; 			   	  }
	xjmp L141
L294:
	.dbline 846
; 			   else if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled != YES)){  // AES1
	lds R2,_aes1_lock
	tst R2
	brne L300
X87:
	lds R24,_smpte_alarm_enabled
	cpi R24,1
	breq L300
X88:
	.dbline 846
	.dbline 847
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
	.dbline 848
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 849
; 			   	  }
	xjmp L141
L300:
	.dbline 850
; 			   else{
	.dbline 851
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
	.dbline 852
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 853
; 			   	  }
	.dbline 855
; 			  
; 		 	}
	xjmp L141
L281:
	.dbline 878
; #ifdef AES2_AVAILABLE
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		 	if (aes2_lock == NO_LOCK){  // AES1
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 			   }
; 			else{
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // LOCKED
; 			   }
; 			}
; #endif
; 			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	breq X188
	xjmp L310
X188:
X89:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X189
	xjmp L310
X189:
X90:
	.dbline 878
	.dbline 879
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 880
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 881
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 883
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 884
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 886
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
	.dbline 892
; 		 	// value
; #ifdef AES2_AVAILABLE
; 		 	if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){  
; #endif
; #ifndef AES2_AVAILABLE
; 		 	if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L327
X91:
	.dbline 892
	.dbline 894
; #endif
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
	.dbline 895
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
	.dbline 896
; 			   }
	xjmp L141
L327:
	.dbline 897
; 			else{
	.dbline 898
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
	.dbline 899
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
	.dbline 900
; 			   }
	.dbline 901
; 			}
	xjmp L141
L310:
	.dbline 902
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
	breq X190
	xjmp L337
X190:
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X191
	xjmp L337
X191:
X93:
	.dbline 902
	.dbline 903
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 904
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 905
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 907
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 908
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 910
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
	.dbline 916
; 		 	// value
; #ifdef AES2_AVAILABLE
; 		 	if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){  
; #endif
; #ifndef AES2_AVAILABLE
; 		 	if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L354
X94:
	.dbline 916
	.dbline 918
; #endif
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
	.dbline 919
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
	.dbline 920
; 			   }
	xjmp L141
L354:
	.dbline 921
; 			else{
	.dbline 922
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
	.dbline 923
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
	.dbline 924
; 			   }
	.dbline 925
; 			}
	xjmp L141
L337:
	.dbline 926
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
	breq X192
	xjmp L364
X192:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X193
	xjmp L364
X193:
X96:
	.dbline 926
	.dbline 927
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 928
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 929
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 931
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 932
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 934
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 936
; 		 	// value
; 		 	if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L381
X97:
	.dbline 936
	.dbline 937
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
	.dbline 938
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
	.dbline 939
; 			   }
	xjmp L141
L381:
	.dbline 940
; 			else{
	.dbline 941
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 942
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
	.dbline 943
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
	.dbline 944
; 			   }
	.dbline 945
; 			}
	xjmp L141
L364:
	.dbline 946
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
	breq X194
	xjmp L391
X194:
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X195
	xjmp L391
X195:
X99:
	.dbline 946
	.dbline 947
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 948
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 949
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 951
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 952
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 954
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 956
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
	.dbline 957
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
	.dbline 958
; 			}
	xjmp L141
L391:
	.dbline 959
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
	breq X196
	xjmp L412
X196:
X100:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X197
	xjmp L412
X197:
X101:
	.dbline 959
	.dbline 960
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 961
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 962
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 965
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 967
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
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
	.dbline 970
; 			MOb_buffer[MOB_buffer_free].buffer[5] = restore_occurred;  // ENABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_restore_occurred
	std z+0,R2
	.dbline 971
; 			}
	xjmp L141
L412:
	.dbline 974
; 		 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
	breq X198
	xjmp L433
X198:
X102:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X199
	xjmp L433
X199:
X103:
	.dbline 974
	.dbline 975
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 976
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 977
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 979
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 980
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 982
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 984
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L450
X104:
	.dbline 984
	.dbline 985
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
	.dbline 986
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
	.dbline 987
; 			   }
	xjmp L141
L450:
	.dbline 988
; 			else{
	.dbline 989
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
	.dbline 990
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
	.dbline 991
; 			   }
	.dbline 992
; 			}
	xjmp L141
L433:
	.dbline 1014
; #ifdef AES2_AVAILABLE
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 3)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		 	if (eq2_active == YES){
; 		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; 			   }
; 			else{
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; 			   }
; 			}
; #endif
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X200
	xjmp L460
X200:
X105:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X201
	xjmp L460
X201:
X106:
	.dbline 1014
	.dbline 1015
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1016
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1017
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1019
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1020
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1022
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1024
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
	.dbline 1025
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
	.dbline 1026
; 			}
	xjmp L141
L460:
	.dbline 1027
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
	breq X202
	xjmp L481
X202:
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X203
	xjmp L481
X203:
X108:
	.dbline 1027
	.dbline 1028
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1029
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1030
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1032
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1033
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1035
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1037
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
	.dbline 1038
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
	.dbline 1039
; 			}
	xjmp L141
L481:
	.dbline 1040
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X204
	xjmp L502
X204:
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X205
	xjmp L502
X205:
X110:
	.dbline 1040
	.dbline 1041
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1042
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1043
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1046
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1048
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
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
	.dbline 1051
; 			MOb_buffer[MOB_buffer_free].buffer[5] = NO_LOCK;  // ENABLED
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
	.dbline 1052
; 			}
	xjmp L141
L502:
	.dbline 1054
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X206
	xjmp L523
X206:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L523
X112:
	.dbline 1054
	.dbline 1055
; 		 	 if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L529
X113:
	.dbline 1055
	.dbline 1056
; 			   MESSAGE_CREATOR_PARAMETER_FF09();
	xcall _MESSAGE_CREATOR_PARAMETER_FF09
	.dbline 1057
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1058
; 			   }
L529:
	.dbline 1060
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
	.dbline 1061
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1062
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X207
	xjmp L141
X207:
X114:
	.dbline 1063
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1064
; 		 	}
	xjmp L141
L523:
	.dbline 1065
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
	brne L533
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L533
X116:
	.dbline 1065
	.dbline 1066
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
	.dbline 1067
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1068
; 		 	  }
	xjmp L141
L533:
	.dbline 1070
; 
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
	brne L539
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L539
X118:
	.dbline 1070
	.dbline 1071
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
	.dbline 1072
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1073
; 		 	  }
	xjmp L141
L539:
	.dbline 1075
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
	brne L545
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L545
X120:
	.dbline 1075
	.dbline 1076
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
	.dbline 1077
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1078
; 		 	  }
	xjmp L141
L545:
	.dbline 1080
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
	brne L551
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L551
X122:
	.dbline 1080
	.dbline 1081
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
	.dbline 1082
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1083
; 		 	  }
	xjmp L141
L551:
	.dbline 1084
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
	brne L557
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L557
X124:
	.dbline 1084
	.dbline 1085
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
	.dbline 1086
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1087
; 		 	  }
	xjmp L141
L557:
	.dbline 1088
; 		 else{
	.dbline 1090
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1091
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1093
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
	.dbline 1094
; 		 	 }
	.dbline 1095
; 		 break;
	xjmp L141
L564:
	.dbline 1097
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1098
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	breq X208
	xjmp L565
X208:
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X209
	xjmp L565
X209:
X126:
	.dbline 1098
	.dbline 1099
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1100
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1101
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1103
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1104
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x04
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1106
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
	.dbline 1108
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1109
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
	.dbline 1110
; 			}
	xjmp L141
L565:
	.dbline 1111
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
	breq X210
	xjmp L590
X210:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X211
	xjmp L590
X211:
X128:
	.dbline 1111
	.dbline 1112
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1113
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1114
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1116
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1117
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x04
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1119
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
	.dbline 1121
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1122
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
	.dbline 1123
; 			}
	xjmp L141
L590:
	.dbline 1124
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
	breq X212
	xjmp L615
X212:
X129:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X213
	xjmp L615
X213:
X130:
	.dbline 1124
	.dbline 1125
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1126
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1127
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1130
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1132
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
	.dbline 1134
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
	.dbline 1135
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
	.dbline 1136
; 			}
	xjmp L141
L615:
	.dbline 1137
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
	breq X214
	xjmp L636
X214:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X215
	xjmp L636
X215:
X132:
	.dbline 1137
	.dbline 1138
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1139
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1140
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1142
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1143
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1145
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1147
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
	.dbline 1148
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
	.dbline 1149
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
	.dbline 1150
; 			}
	xjmp L141
L636:
	.dbline 1151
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
	breq X216
	xjmp L663
X216:
X133:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X217
	xjmp L663
X217:
X134:
	.dbline 1151
	.dbline 1152
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1153
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1154
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1156
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1157
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1159
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1161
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
	.dbline 1162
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
	.dbline 1163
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
	.dbline 1164
; 			}
	xjmp L141
L663:
	.dbline 1165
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
	breq X218
	xjmp L690
X218:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X219
	xjmp L690
X219:
X136:
	.dbline 1165
	.dbline 1166
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1167
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1168
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1170
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1171
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1173
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1175
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X220
	xjmp L707
X220:
X137:
	.dbline 1175
	.dbline 1176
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
	brne L709
X138:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L709
X139:
	.dbline 1176
	.dbline 1177
; 		 	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 1178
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
	.dbline 1179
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
	.dbline 1180
; 			   }
	xjmp L141
L709:
	.dbline 1181
; 			 else{
	.dbline 1182
; 			   tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	.dbline 1183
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
	.dbline 1184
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
	.dbline 1185
; 			   }
	.dbline 1186
; 			 }
	xjmp L141
L707:
	.dbline 1187
; 			else{
	.dbline 1188
; 			  if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L723
X140:
	.dbline 1188
	.dbline 1189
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
	.dbline 1190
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
	.dbline 1191
; 			   }
	xjmp L141
L723:
	.dbline 1192
; 			  else{
	.dbline 1193
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 1194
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
	.dbline 1195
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
	.dbline 1196
; 			   }
	.dbline 1197
; 			  }
	.dbline 1198
; 			}
	xjmp L141
L690:
	.dbline 1199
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
	breq X221
	xjmp L733
X221:
X141:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X222
	xjmp L733
X222:
X142:
	.dbline 1199
	.dbline 1200
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1201
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1202
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1204
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1205
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1207
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1209
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X223
	xjmp L750
X223:
X143:
	.dbline 1209
	.dbline 1210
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
	brne L752
X144:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L752
X145:
	.dbline 1210
	.dbline 1211
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 1212
; 			   peq1_active = NO;
	sts _peq1_active,R2
	.dbline 1213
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
	.dbline 1214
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
	.dbline 1215
; 			   }
	xjmp L141
L752:
	.dbline 1216
; 			 else{
	.dbline 1217
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 1218
; 			   peq1_active = YES;
	sts _peq1_active,R24
	.dbline 1219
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
	.dbline 1220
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
	.dbline 1221
; 			   }
	.dbline 1222
; 			  }
	xjmp L141
L750:
	.dbline 1223
; 			else{
	.dbline 1224
; 			 if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L766
X146:
	.dbline 1224
	.dbline 1225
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
	.dbline 1226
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
	.dbline 1227
; 			   }
	xjmp L141
L766:
	.dbline 1228
; 			 else{
	.dbline 1229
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
	.dbline 1230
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
	.dbline 1231
; 			   }
	.dbline 1232
; 			 }
	.dbline 1233
; 			}
	xjmp L141
L733:
	.dbline 1271
; #ifdef AES2_AVAILABLE
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		 	if (dashboard_enabled == YES){
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
; 		 	   eq2_active = NO;
; 			   peq2_active = NO;
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; 			   }
; 			 else{
; 			   eq2_active = YES;
; 			   peq2_active = YES;
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; 			   }
; 			  }
; 			else{
; 			 if (eq2_active == YES){
; 		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; 			   }
; 			 else{
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; 			   }
; 			 }
; 			}
; #endif
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X224
	xjmp L776
X224:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X225
	xjmp L776
X225:
X148:
	.dbline 1271
	.dbline 1272
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1273
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1274
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1276
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1277
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1279
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1281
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
	.dbline 1282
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
	.dbline 1283
; 			restore_start = (MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _restore_start,R2
	.dbline 1284
; 			restore_occurred = YES;
	ldi R24,1
	sts _restore_occurred,R24
	.dbline 1285
; 			}
	xjmp L141
L776:
	.dbline 1286
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X226
	xjmp L803
X226:
X149:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X227
	xjmp L803
X227:
X150:
	.dbline 1286
	.dbline 1287
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1288
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1289
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1291
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1292
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1294
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1296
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
	.dbline 1297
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
	.dbline 1298
; 			restore_start = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]) & BIT0;
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _INVERT_DATA
	mov R20,R16
	mov R24,R20
	andi R24,1
	sts _restore_start,R24
	.dbline 1299
; 			}
	xjmp L141
L803:
	.dbline 1300
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 2)){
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
	breq X228
	xjmp L830
X228:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X229
	xjmp L830
X229:
X152:
	.dbline 1300
	.dbline 1301
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1302
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1303
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1305
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1306
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1308
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1310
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
	.dbline 1311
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
	.dbline 1312
; 			}
	xjmp L141
L830:
	.dbline 1313
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 6) && (MOb_buffer[MOB_index].buffer[2] == 1)){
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
	breq X230
	xjmp L855
X230:
X153:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X231
	xjmp L855
X231:
X154:
	.dbline 1313
	.dbline 1314
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1315
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1316
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1318
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1319
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1321
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1323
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
	.dbline 1324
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
	.dbline 1325
; 			}
	xjmp L141
L855:
	.dbline 1328
; 		
; 		 
; 		 else{
	.dbline 1330
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1331
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1333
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
	.dbline 1334
; 		 	 }
	.dbline 1335
; 		 break;
	xjmp L141
L881:
	.dbline 1338
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1339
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
	brne L882
X155:
	.dbline 1339
	.dbline 1340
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
	.dbline 1341
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1342
; 		 	}
	xjmp L141
L882:
	.dbline 1343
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
	brne L886
X156:
	.dbline 1343
	.dbline 1344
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
	.dbline 1345
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1346
; 		 	}
	xjmp L141
L886:
	.dbline 1347
; 		 else{
	.dbline 1349
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1350
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1352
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
	.dbline 1353
; 		 	 }
	.dbline 1354
; 		 break;
	xjmp L141
L891:
	.dbline 1356
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1357
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1358
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1360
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
	brne L892
X157:
	.dbline 1360
	.dbline 1362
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
	.dbline 1364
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
	.dbline 1366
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
	.dbline 1367
; 			}
	xjmp L141
L892:
	.dbline 1368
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
	brne L903
X158:
	.dbline 1368
	.dbline 1370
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
	.dbline 1372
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
	.dbline 1374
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
	.dbline 1375
; 			}
	xjmp L141
L903:
	.dbline 1377
; 		 
; 		 else{
	.dbline 1379
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1380
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1382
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
	.dbline 1383
; 		 	 }
	.dbline 1384
; 		 break;
	xjmp L141
L915:
	.dbline 1386
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1387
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
	brne L916
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L916
X160:
	.dbline 1387
	.dbline 1388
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
	.dbline 1389
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1390
; 		 	}
	xjmp L141
L916:
	.dbline 1391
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
	brne L922
X161:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L922
X162:
	.dbline 1391
	.dbline 1392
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
	.dbline 1393
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1394
; 		 	}
	xjmp L141
L922:
	.dbline 1395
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
	brne L928
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L928
X164:
	.dbline 1395
	.dbline 1396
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
	.dbline 1397
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1398
; 		 	}
	xjmp L141
L928:
	.dbline 1399
; 		 else{
	.dbline 1401
; 		     //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1402
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1404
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
	.dbline 1405
; 		 	 }
	.dbline 1406
; 		 break;
	xjmp L141
L935:
	.dbline 1408
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1409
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
	brne L936
X165:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L936
X166:
	.dbline 1409
	.dbline 1410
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
	.dbline 1411
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1412
; 		 	}
	xjmp L141
L936:
	.dbline 1413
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
	brne L942
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L942
X168:
	.dbline 1413
	.dbline 1414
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
	.dbline 1415
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1416
; 		 	}
	xjmp L141
L942:
	.dbline 1417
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
	breq X232
	xjmp L948
X232:
X169:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X233
	xjmp L948
X233:
X170:
	.dbline 1417
	.dbline 1418
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L954
X171:
	.dbline 1419
; 			   frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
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
	xjmp L955
L954:
	.dbline 1421
; 		 	else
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
L955:
	.dbline 1422
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1423
; 		 	}
	xjmp L141
L948:
	.dbline 1424
; 		 else{
	.dbline 1426
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1427
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1429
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
	.dbline 1430
; 		 	 }
	.dbline 1431
; 		 break;
	xjmp L141
L957:
	.dbline 1433
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1434
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1435
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1437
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
	.dbline 1438
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1439
; 		 break;
	xjmp L141
L959:
	.dbline 1441
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1443
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1444
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1446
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
	.dbline 1447
; 		 break;
	xjmp L141
L961:
	.dbline 1449
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1451
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1452
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1454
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
	.dbline 1455
; 		 break;
	xjmp L141
L963:
	.dbline 1457
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1459
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1460
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1462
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
	.dbline 1463
; 		 break;
	xjmp L141
L965:
	.dbline 1465
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1466
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1467
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1468
; 		 MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,20
	std z+0,R24
	.dbline 1469
; 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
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
	.dbline 1470
; 		 MOb_buffer[MOB_buffer_free].buffer[2] = 0xE8;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,232
	std z+0,R24
	.dbline 1471
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1472
; 		 upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1473
; 		 break;
	xjmp L141
L140:
	.dbline 1476
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1478
; 		 //COM_ERROR_LED_ON;
; 	    length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1479
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1481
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
	.dbline 1482
; 		}
L141:
	.dbline -2
L139:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1486
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1488
; 	
;  eepromWriteByte(10, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1494
;  
;  //WDR();
;  
;  //SAVE_DATA(11, smpte_alarm_enabled); 
;  
;  WDR();
	wdr
	.dbline 1496
;  
;  eepromWriteByte(14, tone_generation); 
	lds R18,_tone_generation
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1498
;  
;  WDR();
	wdr
	.dbline -2
L973:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1502
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1503
;  if (eepromReadByte(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L975
X234:
	.dbline 1503
	.dbline 1505
;  	
; 	WDR();
	wdr
	.dbline 1507
; 	//smpte_alarm_enabled = EEPROMread(11);
;     tone_generation = eepromReadByte(14);
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	sts _tone_generation,R16
	.dbline 1508
;     WDR();
	wdr
	.dbline 1509
; 	}
L975:
	.dbline -2
L974:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22 _MESSAGE_CREATOR_PARAMETER_22 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+14
;      p_entries -> y+8
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+22
;              i -> y+20
;           OID2 -> y+36
;           OID1 -> y+34
	.even
_MESSAGE_CREATOR_PARAMETER_22::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,24
	.dbline -1
	.dbline 1515
; 
; }
; /******************************************************************************/
; #define P22_ENTRIES 3
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1517
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	.dbline 1517
	std y+23,R1
	std y+22,R0
	.dbline 1517
	clr R20
	clr R21
	.dbline 1518
;  char version_number = 0;
	clr R14
	.dbline 1519
;  __flash char *p = "AES Input";
	ldi R24,<L978
	ldi R25,>L978
	movw R12,R24
	.dbline 1525
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  __flash char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1527
;  
;  p_entries[0] = "Locked";
	ldi R24,<L979
	ldi R25,>L979
	std y+9,R25
	std y+8,R24
	.dbline 1528
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 1529
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 1531
;  
;  p_entries[1] = "Unlocked";
	ldi R24,<L981
	ldi R25,>L981
	std y+11,R25
	std y+10,R24
	.dbline 1532
;  value[1] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+17,R25
	std y+16,R24
	.dbline 1533
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1535
;  
;  p_entries[2] = "Unlocked";
	ldi R24,<L981
	ldi R25,>L981
	std y+13,R25
	std y+12,R24
	.dbline 1536
;  value[2] = 0x0202;
	ldi R24,514
	ldi R25,2
	std y+19,R25
	std y+18,R24
	.dbline 1537
;  string_length_entries[2] = cstrlen(p_entries[2]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _cstrlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 1539
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1540
;  *(Current_Message + 1) = OID1;
	ldd R0,y+34
	sts _Current_Message+1,R0
	.dbline 1541
;  *(Current_Message + 2) = OID2;
	ldd R0,y+36
	sts _Current_Message+2,R0
	.dbline 1542
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1543
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1544
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1545
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1546
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1547
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1548
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1549
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L999
L998:
	.dbline 1550
;  while (i < string_length_parameter){
	.dbline 1551
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+20
	ldd R31,y+21
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+20
	ldd R31,y+21
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1552
; 	   i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1553
; 	   }
L999:
	.dbline 1550
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R22
	cpc R1,R23
	brlt L998
X235:
	.dbline 1554
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1555
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1556
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1557
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1558
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1559
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1560
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1010
L1009:
	.dbline 1561
;  while (j < P22_ENTRIES){
	.dbline 1563
;  	  
; 	  WDR();
	wdr
	.dbline 1564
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
	adiw R24,14
	ldd R26,y+22
	ldd R27,y+23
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
	.dbline 1565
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
	adiw R24,14
	ldd R26,y+22
	ldd R27,y+23
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1566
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
	ldd R26,y+22
	ldd R27,y+23
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 1567
;  	  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1013
L1012:
	.dbline 1568
; 	  while (i < string_length_entries[j]){
	.dbline 1569
;  	   		WDR();
	wdr
	.dbline 1570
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
	ldd R30,y+20
	ldd R31,y+21
	add R30,R24
	adc R31,R25
	movw R24,R28
	adiw R24,8
	ldd R26,y+22
	ldd R27,y+23
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R2,x+
	ld R3,x
	ldd R26,y+20
	ldd R27,y+21
	add R26,R2
	adc R27,R3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1571
; 	   		i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1572
; 	   		}
L1013:
	.dbline 1568
	movw R24,R28
	adiw R24,2
	ldd R30,y+22
	ldd R31,y+23
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R2
	cpc R1,R3
	brge X238
	xjmp L1012
X238:
X236:
	.dbline 1573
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
	.dbline 1574
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1575
; 	  j++;
	ldd R24,y+22
	ldd R25,y+23
	adiw R24,1
	std y+23,R25
	std y+22,R24
	.dbline 1576
;  	  }
L1010:
	.dbline 1561
	ldd R24,y+22
	ldd R25,y+23
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brge X239
	xjmp L1009
X239:
X237:
	.dbline 1578
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1579
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1581
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1582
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
L977:
	.dbline 0 ; func end
	adiw R28,24
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 14 A[6:3]I
	.dbsym l p_entries 8 A[6:3]pc
	.dbsym l string_length_entries 2 A[6:3]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 22 I
	.dbsym l i 20 I
	.dbsym l OID2 36 c
	.dbsym l OID1 34 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22_RESPONSE _MESSAGE_CREATOR_PARAMETER_22_RESPONSE fV
;             p3 -> R12,R13
;             p2 -> R10,R11
;             p1 -> R20,R21
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_22_RESPONSE::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1618
; }
; /******************************************************************************
; #define P22_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "AES Input";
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
; void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void)
; {
	.dbline 1619
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1620
;  __flash char *p1 = "Unlocked <#FF0000>";
	ldi R20,<L1022
	ldi R21,>L1022
	.dbline 1621
;  __flash char *p2 = "Locked <#00FF00>";
	ldi R24,<L1023
	ldi R25,>L1023
	movw R10,R24
	.dbline 1622
;  __flash char *p3 = "L/R <#00FF00>";
	ldi R24,<L1024
	ldi R25,>L1024
	movw R12,R24
	.dbline 1626
;  __flash char *p;
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1627
;  *(Current_Message + 1) = 2;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1628
;  *(Current_Message + 2) = 2;
	sts _Current_Message+2,R24
	.dbline 1630
;  
;  if (aes1_lock == YES){
	lds R24,_aes1_lock
	cpi R24,1
	brne L1027
X240:
	.dbline 1630
	.dbline 1631
;  	p = p2;
	.dbline 1632
; 	}
	xjmp L1028
L1027:
	.dbline 1633
;  else{
	.dbline 1634
;  	p = p1;
	movw R10,R20
	.dbline 1635
; 	}
L1028:
	.dbline 1637
;  
;  string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1638
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1031
L1030:
	.dbline 1640
;  
;  while (i < string_length){
	.dbline 1641
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1642
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1643
; 	   }
L1031:
	.dbline 1640
	cp R22,R20
	cpc R23,R21
	brlt L1030
X241:
	.dbline 1644
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1646
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1647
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
L1021:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r p3 12 pc
	.dbsym r p2 10 pc
	.dbsym r p1 20 pc
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_21 _MESSAGE_CREATOR_PARAMETER_21 fV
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
_MESSAGE_CREATOR_PARAMETER_21::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 1653
;  
; }
; /*******************************************************************************/
; #define P21_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_21(void)
; {
	.dbline 1655
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1655
	std y+17,R1
	std y+16,R0
	.dbline 1655
	clr R20
	clr R21
	.dbline 1656
;  char version_number = 0;
	clr R14
	.dbline 1657
;  __flash char *p = "Card Status";
	ldi R24,<L1038
	ldi R25,>L1038
	movw R12,R24
	.dbline 1663
;  
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  __flash char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1665
;  
;  p_entries[0] = "OK";
	ldi R24,<L1039
	ldi R25,>L1039
	std y+7,R25
	std y+6,R24
	.dbline 1666
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 1667
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 1669
;  
;  p_entries[1] = "No AES Audio Lock";
	ldi R24,<L1041
	ldi R25,>L1041
	std y+9,R25
	std y+8,R24
	.dbline 1670
;  value[1] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+13,R25
	std y+12,R24
	.dbline 1671
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1674
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1675
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1676
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 1677
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1678
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1679
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1680
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1681
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1682
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1683
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1684
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1055
L1054:
	.dbline 1685
;  while (i < string_length_parameter){
	.dbline 1686
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1687
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1688
; 	   }
L1055:
	.dbline 1685
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1054
X242:
	.dbline 1689
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1690
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1691
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1692
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1693
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1694
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1695
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1066
L1065:
	.dbline 1696
;  while (j < P21_ENTRIES){
	.dbline 1698
;  	  
; 	  WDR();
	wdr
	.dbline 1699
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
	.dbline 1700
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
	.dbline 1701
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
	.dbline 1702
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1069
L1068:
	.dbline 1703
; 	  while (i < string_length_entries[j]){
	.dbline 1704
;  	   		WDR();
	wdr
	.dbline 1705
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1706
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1707
; 	   		}
L1069:
	.dbline 1703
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
	brge X245
	xjmp L1068
X245:
X243:
	.dbline 1708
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
	.dbline 1709
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1710
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1711
;  	  }
L1066:
	.dbline 1696
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X246
	xjmp L1065
X246:
X244:
	.dbline 1713
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1714
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1716
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1717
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
L1037:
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
	.dbline 1722
; }
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1724
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1724
	std y+17,R1
	std y+16,R0
	.dbline 1724
	clr R20
	clr R21
	.dbline 1725
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1726
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L1078
	ldi R25,>L1078
	movw R12,R24
	.dbline 1732
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  __flash char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1734
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L1080
	ldi R25,>L1080
	std y+9,R25
	std y+8,R24
	.dbline 1735
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 1736
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1738
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L1084
	ldi R25,>L1084
	std y+7,R25
	std y+6,R24
	.dbline 1739
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 1740
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1743
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1744
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1745
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1746
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1747
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1748
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1749
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1750
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1751
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1752
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1753
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1095
L1094:
	.dbline 1754
;  while (i < string_length_parameter){
	.dbline 1755
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1756
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1757
; 	   }
L1095:
	.dbline 1754
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1094
X247:
	.dbline 1758
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1759
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1760
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1761
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1762
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1763
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1764
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1106
L1105:
	.dbline 1765
;  while (j < P40_ENTRIES){
	.dbline 1767
;  	  
; 	  WDR();
	wdr
	.dbline 1768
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
	.dbline 1769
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
	.dbline 1770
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
	.dbline 1771
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1109
L1108:
	.dbline 1772
; 	  while (i < string_length_entries[j]){
	.dbline 1773
;  	   		WDR();
	wdr
	.dbline 1774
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1775
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1776
; 	   		}
L1109:
	.dbline 1772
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
	brge X250
	xjmp L1108
X250:
X248:
	.dbline 1777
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
	.dbline 1778
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1779
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1780
;  	  }
L1106:
	.dbline 1765
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X251
	xjmp L1105
X251:
X249:
	.dbline 1782
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1783
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1785
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1786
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
L1077:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_61 _MESSAGE_CREATOR_PARAMETER_61 fV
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
_MESSAGE_CREATOR_PARAMETER_61::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 1791
; }
; /*******************************************************************************/
; #define P61_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_61(void)
; {
	.dbline 1793
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1793
	std y+17,R1
	std y+16,R0
	.dbline 1793
	clr R20
	clr R21
	.dbline 1794
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1795
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L1078
	ldi R25,>L1078
	movw R12,R24
	.dbline 1801
;  
;  int string_length_entries[P61_ENTRIES];
;  int value[P61_ENTRIES];
;  __flash char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1803
;  
;  p_entries[1] = "Unlocked";
	ldi R24,<L981
	ldi R25,>L981
	std y+9,R25
	std y+8,R24
	.dbline 1804
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+13,R25
	std y+12,R24
	.dbline 1805
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1807
;  
;  p_entries[0] = "Locked";
	ldi R24,<L979
	ldi R25,>L979
	std y+7,R25
	std y+6,R24
	.dbline 1808
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 1809
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1812
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1813
;  *(Current_Message + 1) = 0x06;
	ldi R24,6
	sts _Current_Message+1,R24
	.dbline 1814
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 1815
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1816
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1817
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1818
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1819
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1820
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1821
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1822
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1132
L1131:
	.dbline 1823
;  while (i < string_length_parameter){
	.dbline 1824
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1825
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1826
; 	   }
L1132:
	.dbline 1823
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1131
X252:
	.dbline 1827
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1828
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1829
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1830
;  *(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1831
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1832
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1833
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1143
L1142:
	.dbline 1834
;  while (j < P61_ENTRIES){
	.dbline 1836
;  	  
; 	  WDR();
	wdr
	.dbline 1837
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
	.dbline 1838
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
	.dbline 1839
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
	.dbline 1840
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1146
L1145:
	.dbline 1841
; 	  while (i < string_length_entries[j]){
	.dbline 1842
;  	   		WDR();
	wdr
	.dbline 1843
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1844
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1845
; 	   		}
L1146:
	.dbline 1841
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
	brge X255
	xjmp L1145
X255:
X253:
	.dbline 1846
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
	.dbline 1847
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1848
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1849
;  	  }
L1143:
	.dbline 1834
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X256
	xjmp L1142
X256:
X254:
	.dbline 1851
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1852
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1854
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1855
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
L1117:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_FF09 _MESSAGE_CREATOR_PARAMETER_FF09 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_FF09::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1859
; }
; /**************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_FF09(void)
; {
	.dbline 1860
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1861
;  __flash char *p = "";
	ldi R24,<L1155
	ldi R25,>L1155
	movw R10,R24
	.dbline 1863
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1865
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1866
;  *(Current_Message + 1) = 0xFF;
	ldi R24,255
	sts _Current_Message+1,R24
	.dbline 1867
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 1868
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1160
L1159:
	.dbline 1869
;  while (i < string_length){
	.dbline 1870
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1871
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1872
; 	   }
L1160:
	.dbline 1869
	cp R22,R20
	cpc R23,R21
	brlt L1159
X257:
	.dbline 1873
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1875
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1876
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
L1154:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_FF05 _MESSAGE_CREATOR_PARAMETER_FF05 fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_FF05::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1881
;  
; }
; /**************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_FF05(void)
; {
	.dbline 1882
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1883
;  __flash char *p = "1.04";
	ldi R24,<L1167
	ldi R25,>L1167
	movw R10,R24
	.dbline 1885
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1887
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1888
;  *(Current_Message + 1) = 0xFF;
	ldi R24,255
	sts _Current_Message+1,R24
	.dbline 1889
;  *(Current_Message + 2) = 0x05;
	ldi R24,5
	sts _Current_Message+2,R24
	.dbline 1890
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1172
L1171:
	.dbline 1891
;  while (i < string_length){
	.dbline 1892
;  	   *(Current_Message + 4 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1893
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1894
; 	   }
L1172:
	.dbline 1891
	cp R22,R20
	cpc R23,R21
	brlt L1171
X258:
	.dbline 1895
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1897
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1898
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
L1166:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_62 _MESSAGE_CREATOR_PARAMETER_62 fV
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
_MESSAGE_CREATOR_PARAMETER_62::
	xcall push_xgsetF0FC
	sbiw R28,18
	.dbline -1
	.dbline 1904
;  
; }
; /*******************************************************************************/
; #define P62_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_62(void)
; {
	.dbline 1906
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1906
	std y+17,R1
	std y+16,R0
	.dbline 1906
	clr R20
	clr R21
	.dbline 1907
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1908
;  __flash char *p = "Data Restore";
	ldi R24,<L1179
	ldi R25,>L1179
	movw R12,R24
	.dbline 1914
;  
;  int string_length_entries[P61_ENTRIES];
;  int value[P61_ENTRIES];
;  __flash char *p_entries[P61_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1916
;  
;  p_entries[1] = "Occurred";
	ldi R24,<L1181
	ldi R25,>L1181
	std y+9,R25
	std y+8,R24
	.dbline 1917
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+13,R25
	std y+12,R24
	.dbline 1918
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1920
;  
;  p_entries[0] = "Did not occur";
	ldi R24,<L1185
	ldi R25,>L1185
	std y+7,R25
	std y+6,R24
	.dbline 1921
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 1922
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1925
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1926
;  *(Current_Message + 1) = 0x06;
	ldi R24,6
	sts _Current_Message+1,R24
	.dbline 1927
;  *(Current_Message + 2) = 0x02;
	ldi R24,2
	sts _Current_Message+2,R24
	.dbline 1928
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1929
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	sts _Current_Message+5,R24
	.dbline 1930
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1931
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1932
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1933
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1934
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1935
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1196
L1195:
	.dbline 1936
;  while (i < string_length_parameter){
	.dbline 1937
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+14
	ldd R31,y+15
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+14
	ldd R31,y+15
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1938
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1939
; 	   }
L1196:
	.dbline 1936
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1195
X259:
	.dbline 1940
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1941
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1942
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1943
;  *(Current_Message + 11 + string_length_parameter + 3) = P61_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1944
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1945
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1946
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1207
L1206:
	.dbline 1947
;  while (j < P61_ENTRIES){
	.dbline 1949
;  	  
; 	  WDR();
	wdr
	.dbline 1950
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
	.dbline 1951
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
	.dbline 1952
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
	.dbline 1953
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1210
L1209:
	.dbline 1954
; 	  while (i < string_length_entries[j]){
	.dbline 1955
;  	   		WDR();
	wdr
	.dbline 1956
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1957
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1958
; 	   		}
L1210:
	.dbline 1954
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
	brge X262
	xjmp L1209
X262:
X260:
	.dbline 1959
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
	.dbline 1960
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1961
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1962
;  	  }
L1207:
	.dbline 1947
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X263
	xjmp L1206
X263:
X261:
	.dbline 1964
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1965
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1967
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1968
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
L1178:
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
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6201A\Software\D6201A\atmel\v103ds\Dashboard.c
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
_Parameter40::
	.blkb 4
	.dbsym e Parameter40 _Parameter40 S[.1]
_ParamOIDS::
	.blkb 4
	.dbsym e ParamOIDS _ParamOIDS S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
_Parameter31::
	.blkb 4
	.dbsym e Parameter31 _Parameter31 S[.1]
_Parameter35::
	.blkb 4
	.dbsym e Parameter35 _Parameter35 S[.1]
_Parameter33::
	.blkb 4
	.dbsym e Parameter33 _Parameter33 S[.1]
_Parameter32::
	.blkb 4
	.dbsym e Parameter32 _Parameter32 S[.1]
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
_ptone_generation::
	.blkb 1
	.dbsym e ptone_generation _ptone_generation c
_restore_stop::
	.blkb 1
	.dbsym e restore_stop _restore_stop c
_restore_start::
	.blkb 1
	.dbsym e restore_start _restore_start c
_Current_Message_Parameter::
	.blkb 4
	.dbsym e Current_Message_Parameter _Current_Message_Parameter S[.1]
_Current_Message::
	.blkb 260
	.dbsym e Current_Message _Current_Message A[260:260]c
_tone_generation::
	.blkb 1
	.dbsym e tone_generation _tone_generation c
	.area lit(rom, con, rel)
L1185:
	.byte 'D,'i,'d,32,'n,'o,'t,32,'o,'c,'c,'u,'r,0
L1181:
	.byte 'O,'c,'c,'u,'r,'r,'e,'d,0
L1179:
	.byte 'D,'a,'t,'a,32,'R,'e,'s,'t,'o,'r,'e,0
L1167:
	.byte 49,46,48,52,0
L1155:
	.byte 0
L1084:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
L1080:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L1078:
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
L1041:
	.byte 'N,'o,32,'A,'E,'S,32,'A,'u,'d,'i,'o,32,'L,'o,'c
	.byte 'k,0
L1039:
	.byte 'O,'K,0
L1038:
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
L1024:
	.byte 'L,47,'R,32,60,35,48,48,'F,'F,48,48,62,0
L1023:
	.byte 'L,'o,'c,'k,'e,'d,32,60,35,48,48,'F,'F,48,48,62
	.byte 0
L1022:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,32,60,35,'F,'F,48,48,48
	.byte 48,62,0
L981:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
L979:
	.byte 'L,'o,'c,'k,'e,'d,0
L978:
	.byte 'A,'E,'S,32,'I,'n,'p,'u,'t,0
; }
