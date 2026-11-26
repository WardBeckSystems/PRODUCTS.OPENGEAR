	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbsym e create_message _create_message c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbsym e restart_sent _restart_sent c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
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
	.byte 1,11
	.byte 2,4
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 2,5
	.byte 2,6
	.byte 2,7
	.byte 2,8
	.byte 2,9
	.byte 2,10
	.byte 2,11
	.dbsym e Menu1OID_Message _Menu1OID_Message A[26:26]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 0,6
	.byte 3,2
	.byte 3,3
	.byte 3,1
	.byte 3,13
	.byte 3,14
	.byte 3,12
	.dbsym e Menu2OID_Message _Menu2OID_Message A[16:16]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,5
	.byte 3,2
	.byte 3,3
	.byte 3,1
	.byte 3,13
	.byte 3,14
	.dbsym e Menu3OID_Message _Menu3OID_Message A[14:14]kc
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
	.byte 0,15
	.byte 1,5
	.byte 1,7
	.byte 1,11
	.byte 1,2
	.byte 2,2
	.byte 2,4
	.byte 2,11
	.byte 3,12
	.byte 3,13
	.byte 3,14
	.byte 1,4
	.byte 2,3
	.byte 3,3
	.byte 3,6
	.byte 3,2
	.byte 3,1
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[36:36]kc
_ParamName_Message::
	.byte 0,1
	.byte 7,14
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'D,'e
	.byte 'c,'o
	.byte 'd,'e
	.byte 'r,0
	.dbsym e ParamName_Message _ParamName_Message A[18:18]kc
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
	.byte 55,'A
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,50
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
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
_Parameter2B_Message::
	.byte 0,2
	.byte 11,'S
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'D
	.byte 'e,'c
	.byte 'o,'d
	.byte 'e,'r
	.byte 0,10
	.byte 60,4
	.byte 0,0
	.byte 3,'O
	.byte 'K,0
	.byte 1,2
	.byte 6,'E
	.byte 'r,'r
	.byte 'o,'r
	.byte 0,2
	.byte 0,19
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,32
	.byte 'A,'c
	.byte 't,'i
	.byte 'v,'e
	.byte 0,3
	.byte 0,19
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,32
	.byte 'A,'c
	.byte 't,'i
	.byte 'v,'e
	.byte 0
	.dbsym e Parameter2B_Message _Parameter2B_Message A[87:87]kc
_Parameter31_Message::
	.byte 0,3
	.byte 1,43
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 10,'A
	.byte 'u,'t
	.byte 'o,32
	.byte 'S,'w
	.byte 'a,'p
	.byte 0,2
	.byte 24,2
	.byte 0,0
	.byte 9,'D
	.byte 'i,'s
	.byte 'a,'b
	.byte 'l,'e
	.byte 'd,0
	.byte 0,1
	.byte 8,'E
	.byte 'n,'a
	.byte 'b,'l
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter31_Message _Parameter31_Message A[47:47]kc
_Parameter32_Message::
	.byte 0,3
	.byte 2,214
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 13,'P
	.byte 'r,'o
	.byte 'g,'r
	.byte 'a,'m
	.byte 32,'M
	.byte 'o,'d
	.byte 'e,0
	.byte 2,192
	.byte 4,0
	.byte 2,36
	.byte 'S,'i
	.byte 'n,'g
	.byte 'l,'e
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,40
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,32
	.byte 'o,'n
	.byte 'l,'y
	.byte 41,0
	.byte 0,0
	.byte 64,'S
	.byte 'i,'n
	.byte 'g,'l
	.byte 'e,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 'w,47
	.byte 32,'S
	.byte 'R,'C
	.byte 32,40
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,47
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,32
	.byte 'S,'R
	.byte 'C,32
	.byte 'R,'e
	.byte 'f,41
	.byte 0,0
	.byte 3,51
	.byte 'D,'u
	.byte 'a,'l
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,40
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,47
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,32
	.byte 'P,'C
	.byte 'M,41
	.byte 0,0
	.byte 1,28
	.byte 'D,'u
	.byte 'a,'l
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'w
	.byte 47,32
	.byte 'A,'u
	.byte 't,'o
	.byte 32,'S
	.byte 'w,'a
	.byte 'p,0
	.dbsym e Parameter32_Message _Parameter32_Message A[218:218]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbsym e mode _mode c
_main_audio_sel::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbsym e main_audio_sel _main_audio_sel c
	.area lit(rom, con, rel)
_Parameter33A_Message::
	.byte 0,3
	.byte 3,'a
	.byte 0,2
	.byte 2,1
	.byte 0,9
	.byte 19,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,50
	.byte 32,'S
	.byte 'o,'u
	.byte 'r,'c
	.byte 'e,0
	.byte 2,'E
	.byte 3,0
	.byte 1,20
	.byte 'R,'e
	.byte 'a,'r
	.byte 32,'M
	.byte 'o,'d
	.byte 'u,'l
	.byte 'e,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,0
	.byte 0,2
	.byte 12,'F
	.byte 'r,'a
	.byte 'm,'e
	.byte 32,'R
	.byte 'e,'f
	.byte 32,49
	.byte 0,0
	.byte 3,12
	.byte 'F,'r
	.byte 'a,'m
	.byte 'e,32
	.byte 'R,'e
	.byte 'f,32
	.byte 50,0
	.byte 0,0
	.byte 12,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,49
	.byte 0
	.dbsym e Parameter33A_Message _Parameter33A_Message A[101:101]kc
_Parameter33B_Message::
	.byte 0,3
	.byte 3,'V
	.byte 0,2
	.byte 2,0
	.byte 0,9
	.byte 16,'S
	.byte 'e,'c
	.byte 'o,'n
	.byte 'd,'a
	.byte 'r,'y
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,2
	.byte 61,2
	.byte 0,0
	.byte 12,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,49
	.byte 0,0
	.byte 1,12
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,0
	.byte 0,2
	.byte 12,'F
	.byte 'r,'a
	.byte 'm,'e
	.byte 32,'R
	.byte 'e,'f
	.byte 32,49
	.byte 0,0
	.byte 3,12
	.byte 'F,'r
	.byte 'a,'m
	.byte 'e,32
	.byte 'R,'e
	.byte 'f,32
	.byte 50,0
	.dbsym e Parameter33B_Message _Parameter33B_Message A[90:90]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
_reference_sel::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbsym e reference_sel _reference_sel c
	.area lit(rom, con, rel)
_Parameter3C_Message::
	.byte 0,3
	.byte 12,23
	.byte 0,2
	.byte 2,1
	.byte 0,9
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
	.dbsym e Parameter3C_Message _Parameter3C_Message A[31:31]kc
_Parameter3D_Message::
	.byte 0,3
	.byte 13,32
	.byte 0,2
	.byte 2,1
	.byte 0,9
	.byte 9,'D
	.byte 'i,'a
	.byte 'l,'n
	.byte 'o,'r
	.byte 'm,0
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
	.dbsym e Parameter3D_Message _Parameter3D_Message A[46:46]kc
_Parameter3E_Message::
	.byte 0,3
	.byte 14,29
	.byte 0,2
	.byte 2,1
	.byte 0,9
	.byte 13,'D
	.byte 'o,'w
	.byte 'n,'m
	.byte 'i,'x
	.byte 32,'T
	.byte 'y,'p
	.byte 'e,0
	.byte 2,17
	.byte 2,0
	.byte 0,5
	.byte 'L,'t
	.byte 'R,'t
	.byte 0,0
	.byte 1,5
	.byte 'L,'o
	.byte 'R,'o
	.byte 0
	.dbsym e Parameter3E_Message _Parameter3E_Message A[43:43]kc
_Parameter36_Message::
	.byte 0,3
	.byte 6,25
	.byte 0,2
	.byte 2,0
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
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 226
; // Dashboard.c
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Ross Video/eeprom.h"
; 
; unsigned char create_message = YES;
; char Current_Message[260];
; MultiFrameMessage Current_Message_Parameter;
; unsigned char restore_start = NO;
; unsigned char restart_sent = NO;
; 
; void MESSAGE_CREATOR_PARAMETER_22A(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data);
; void MESSAGE_CREATOR_PARAMETER_24A(void);
; void MESSAGE_CREATOR_PARAMETER_2B(void);
; void MESSAGE_CREATOR_PARAMETER_32(unsigned char OID1, unsigned char OID2);
; 
; unsigned char dashboard_enabled = YES;
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};
; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 11, 0x02, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A, 0x02, 0x0B};
; //const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 3,2, 3,3, 0x03, 0x0D, 0x03, 0x0E, 0x03, 0x0C}; 
; //const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 3,2, 3,3, 0x03, 0x0D, 0x03, 0x0E}; 
; 
; //const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 3, 0x03, 0x03, 0x03, 0x06, 0x03, 0x07}; 
; #ifndef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 6, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E, 0x03, 0x0C}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 5, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E}; 
; #endif
; #ifdef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 7, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E, 0x03, 0x0C, 3,6}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 6, 3,2, 3,3, 3,1, 0x03, 0x0D, 0x03, 0x0E, 3,6}; 
; #endif
; unsigned char menu_change;
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 15, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
; 							0x01, 0x02, 0x02, 0x02, 0x02, 0x04, 0x02, 0x0B, 0x03, 0x0C, 
; 							0x03, 0x0D, 0x03, 0x0E, 0x01, 0x04, 2,3, 3,3, 3, 6, 3,2, 3,1, }; 
; 							
; const char ParamName_Message[] = {0x00, 0x01, 0x07, 14, 
; 	 					 chD, cho, chl, chb, chy, SPACE,
; 						 chD, che, chc, cho, chd, che, chr, NULL};
; 						 
; #ifdef WARD_BECK
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO7, chA, NULL};
; #endif
; 
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chD, chE, chD, DASH, NO8, NO4, NO2, NO0, NULL};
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
; unsigned char descriptor_change3;
; 
; 							
; // DOLBY DECODER INSTALLED
; const char Parameter2B_Message[] = {0x00, 0x02, 0x0B, 83, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr, NULL, 
; 							ALARM_TABLE, 60, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL,
; 							0x01, 0x02, 6, chE, chr, chr, cho, chr, NULL, 
; 							0x02, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chA, chc, cht, chi, chv, che, NULL, 
; 							0x03, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chA, chc, cht, chi, chv, che, NULL,
; 							};
; //READ-WRITE OIDS
; // AUTO SWAP 
; const char Parameter31_Message[] = {0x00, 0x03, 0x01, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL,
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL,
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL, 
; 							};
; 
; unsigned char auto_swap, pauto_swap, descriptor_change;
; // MODE 
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 214, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chP, chr ,cho, chg, chr, cha, chm, SPACE, chM, cho, chd, che, NULL,
; 							CHOICE_CONSTRAINT, 192, 4, 
; 							0x00, 0x02, 36, chS, chi, chn, chg, chl, che, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, 
; 								  			SPACE, OPEN_BRACKET, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, 
; 											SPACE, NO1, SPACE, cho, chn, chl, chy, CLOSED_BRACKET, NULL, 
; 							
; 							0x00, 0x00, 64, chS, chi, chn, chg, chl, che, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, 
; 								  		    chw, F_SLASH, SPACE, chS, chR, chC, SPACE, OPEN_BRACKET,
; 								  			chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chD, cho, chl, chb, chy, F_SLASH,
; 											chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chS, chR, chC, SPACE, chR, che, chf, CLOSED_BRACKET,
; 											NULL,
; 											
; 							0x00, 0x03, 51, chD, chu, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, OPEN_BRACKET,
; 								  			chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chD, cho, chl, chb, chy, F_SLASH,
; 											chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chP, chC, chM, CLOSED_BRACKET,
; 											NULL, 
; 							
; 							0x00, 0x01, 28, chD, chu, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chw, F_SLASH,
; 								  			SPACE, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL, 
; 							
; 							
; 							};
; 
; unsigned char mode=MODE1, pmode;
; 
; /*// Main Audio Selector
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 87, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 17, chM, cha, chi, chn, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 61,	2, 
; 							0x00, 0x00, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							0x00, 0x01, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL,
; 							0x00, 0x02, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
; 							0x00, 0x03, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
; 							};*/
; 
; unsigned char main_audio_sel = AES1, pmain_audio_sel;
; 
; // Reference Selector
; const char Parameter33A_Message[] = {0x00, 0x03, 0x03, 97, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chS, cho, chu, chr, chc, che, NULL, 
; 							CHOICE_CONSTRAINT, 69,	3, 
; 							0x00, 0x01, 20, chR, che, cha, chr, SPACE, chM, cho, chd, chu, chl, che, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL,
; 							0x00, 0x02, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
; 							0x00, 0x03, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
; 							0x00, 0x00, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							};
; 
; const char Parameter33B_Message[] = {0x00, 0x03, 0x03, 86, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 16, chS, che, chc, cho, chn, chd, cha, chr, chy, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 61,	2, 
; 							0x00, 0x00, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							0x00, 0x01, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL,
; 							0x00, 0x02, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
; 							0x00, 0x03, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
; 							};
; 
; unsigned char reference_sel = REF2, preference_sel;
; unsigned char descriptor_change2;
; 							
; // SET AND SAVE 
; const char Parameter3C_Message[] = {0x00, 0x03, 0x0C, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 9, chS, che, cht, cht, chi, chn, chg, chs,
; 							NULL, CHOICE_CONSTRAINT, 9, 1, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL};
; 												
; // DIALNORM ENABLED
; const char Parameter3D_Message[] = {0x00, 0x03, 0x0D, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, CHOICE_CONSTRAINT, 24,	2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; // TYPE OF DOWNMIX
; const char Parameter3E_Message[] = {0x00, 0x03, 0x0E, 29, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 13, chD, cho, chw, chn, chm, chi, chx, SPACE, chT, chy, chp, che, NULL, 
; 							CHOICE_CONSTRAINT, 17,	2, 
; 							0x00, 0x00, 5, chL, cht, chR, cht, NULL, 
; 							0x00, 0x01, 5, chL, cho, chR, cho, NULL};
; 
; // AD RESULT 
; const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};
; 
; unsigned char ad_result_upper_dashboard;
; unsigned char ad_result_lower_dashboard;
; 														
; //MultiFrameMessage Parameter22A, Parameter22B,  Parameter24A, Parameter24B;
; MultiFrameMessage Parameter2B, Parameter36, Parameter23A, Parameter23B;
; 
; MultiFrameMessage Parameter31, Parameter32, Parameter33A, Parameter33B, Parameter3C, Parameter3D, Parameter3E;
; 
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1, MenuSet2;
; MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 227
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X22
	xjmp L4
X22:
X0:
	.dbline 227
	.dbline 228
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L6
X1:
	.dbline 228
	.dbline 229
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 230
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 231
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 232
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 233
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 234
; 	   if ((aes1_lock > NO_LOCK) && (active == INPUT1))
	ldi R24,0
	cp R24,R3
	brlo X23
	xjmp L7
X23:
X2:
	lds R2,_active
	tst R2
	breq X24
	xjmp L7
X24:
X3:
	.dbline 235
; 	   	  dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 236
; 	   }
	xjmp L7
L6:
	.dbline 238
; #ifdef AES2_AVAILABLE
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L10
X4:
	.dbline 238
	.dbline 239
;  	   parameter_refresh = AES2_LOCK;
	ldi R24,9
	sts _parameter_refresh,R24
	.dbline 240
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 241
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 242
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 243
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 244
; 	   if ((aes2_lock > NO_LOCK) && (active == INPUT2))
	ldi R24,0
	cp R24,R3
	brlo X25
	xjmp L11
X25:
X5:
	lds R24,_active
	cpi R24,1
	breq X26
	xjmp L11
X26:
X6:
	.dbline 245
; 	   	  dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 246
; 	   }
	xjmp L11
L10:
	.dbline 296
; #endif
; #ifdef AES3_AVAIABLE
;     else if (aes3_lock != paes3_lock){
;  	   parameter_refresh = AES3_LOCK;
; 	   parameter_change = YES;
; 	   paes3_lock = aes3_lock;
; 	   signal_status_change = YES;
; 	   }
; #endif
; #ifdef AES4_AVAILABLE
;  	else if (aes4_lock != paes4_lock){
;  	   parameter_refresh = AES4_LOCK;
; 	   parameter_change = YES;
; 	   paes4_lock = aes4_lock;
; 	   signal_status_change = YES;
; 	   }
; #endif
; #ifdef AES5_AVAILABLE
;     else if (aes5_lock != paes5_lock){
;  	   parameter_refresh = AES5_LOCK;
; 	   parameter_change = YES;
; 	   paes5_lock = aes5_lock;
; 	   signal_status_change = YES;
; 	   }
; #endif
; #ifdef AES6_AVAILABLE
;  	else if (aes6_lock != paes6_lock){
;  	   parameter_refresh = AES6_LOCK;
; 	   parameter_change = YES;
; 	   paes6_lock = aes6_lock;
; 	   signal_status_change = YES;
; 	   }
; #endif
; #ifdef AES7_AVAILABLE
;     else if (aes7_lock != paes7_lock){
;  	   parameter_refresh = AES7_LOCK;
; 	   parameter_change = YES;
; 	   paes7_lock = aes7_lock;
; 	   signal_status_change = YES;
; 	   }
; #endif
; #ifdef AES8_AVAILABLE
;  	else if (aes8_lock != paes8_lock){
;  	   parameter_refresh = AES8_LOCK;
; 	   parameter_change = YES;
; 	   paes8_lock = aes8_lock;
; 	   signal_status_change = YES;
; 	   }
; #endif
;     else if (dialnorm_enable != pdialnorm_enable){
	lds R2,_pdialnorm_enable
	lds R3,_dialnorm_enable
	cp R3,R2
	breq L14
X7:
	.dbline 296
	.dbline 297
;  	   parameter_refresh = DIALNORM;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 298
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 299
; 	   pdialnorm_enable = dialnorm_enable;
	mov R2,R3
	sts _pdialnorm_enable,R2
	.dbline 300
; 	   reset_dialnorm = YES;
	sts _reset_dialnorm,R24
	.dbline 301
; 	   }
	xjmp L15
L14:
	.dbline 302
;  	else if (downmix_type != pdownmix_type){
	lds R2,_pdownmix_type
	lds R3,_downmix_type
	cp R3,R2
	breq L16
X8:
	.dbline 302
	.dbline 303
;  	   parameter_refresh = DOWNMIX_TYPE;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 304
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 305
; 	   pdownmix_type = downmix_type;
	mov R2,R3
	sts _pdownmix_type,R2
	.dbline 306
; 	   reset_downmix = YES;
	sts _reset_downmix,R24
	.dbline 307
; 	   }
	xjmp L17
L16:
	.dbline 308
; 	else if (mode != pmode){
	lds R2,_pmode
	lds R3,_mode
	cp R3,R2
	breq L18
X9:
	.dbline 308
	.dbline 309
;  	   parameter_refresh = MODE;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 310
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 311
; 	   pmode = mode;
	mov R2,R3
	sts _pmode,R2
	.dbline 312
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 314
; 	   //descriptor_change2 = YES;
; 	   descriptor_change = YES;
	sts _descriptor_change,R24
	.dbline 315
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 316
; 	   }
	xjmp L19
L18:
	.dbline 317
; 	else if (auto_swap != pauto_swap){
	lds R2,_pauto_swap
	lds R3,_auto_swap
	cp R3,R2
	breq L20
X10:
	.dbline 317
	.dbline 318
;  	   parameter_refresh = AUTO_SWAP;
	ldi R24,8
	sts _parameter_refresh,R24
	.dbline 319
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 320
; 	   pauto_swap = auto_swap;
	mov R2,R3
	sts _pauto_swap,R2
	.dbline 321
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 325
; 	   //descriptor_change3 = YES;
; 	   //menu_change = YES;
; 	   //signal_status_change = YES;
; 	   }
	xjmp L21
L20:
	.dbline 326
; 	else if (reference_sel != preference_sel){
	lds R2,_preference_sel
	lds R3,_reference_sel
	cp R3,R2
	breq L22
X11:
	.dbline 326
	.dbline 327
;  	   parameter_refresh = REFERENCE_SELECTOR;
	ldi R24,6
	sts _parameter_refresh,R24
	.dbline 328
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 329
; 	   preference_sel = reference_sel;
	mov R2,R3
	sts _preference_sel,R2
	.dbline 330
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 331
; 	   }
	xjmp L23
L22:
	.dbline 332
; 	else if (main_audio_sel != pmain_audio_sel){
	lds R2,_pmain_audio_sel
	lds R3,_main_audio_sel
	cp R3,R2
	breq L24
X12:
	.dbline 332
	.dbline 333
;  	   parameter_refresh = MAIN_AUDIO_SELECTOR;
	ldi R24,7
	sts _parameter_refresh,R24
	.dbline 334
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 335
; 	   pmain_audio_sel = main_audio_sel;
	mov R2,R3
	sts _pmain_audio_sel,R2
	.dbline 336
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 337
; 	   }
	xjmp L25
L24:
	.dbline 338
; 	else if (Dolby_card_installed != pDolby_card_installed){
	lds R2,_pDolby_card_installed
	lds R3,_Dolby_card_installed
	cp R3,R2
	breq L26
X13:
	.dbline 338
	.dbline 339
;  	   parameter_refresh = DOLBY_DECODER;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 340
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 341
; 	   pDolby_card_installed = Dolby_card_installed;
	mov R2,R3
	sts _pDolby_card_installed,R2
	.dbline 342
; 	   }
	xjmp L27
L26:
	.dbline 343
;     else if (menu_change == YES){
	lds R24,_menu_change
	cpi R24,1
	brne L28
X14:
	.dbline 343
	.dbline 344
; 	   parameter_refresh = MENU_CHANGE;
	ldi R24,13
	sts _parameter_refresh,R24
	.dbline 345
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 346
; 	   menu_change = NO;
	clr R2
	sts _menu_change,R2
	.dbline 347
; 	   }
	xjmp L29
L28:
	.dbline 348
; 	else if (descriptor_change == YES){
	lds R24,_descriptor_change
	cpi R24,1
	brne L30
X15:
	.dbline 348
	.dbline 349
; 	   parameter_refresh = DESCRIPTOR_CHANGE;
	ldi R24,10
	sts _parameter_refresh,R24
	.dbline 350
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 351
; 	   descriptor_change = NO;
	clr R2
	sts _descriptor_change,R2
	.dbline 352
; 	   }
	xjmp L31
L30:
	.dbline 353
; 	else if (descriptor_change2 == YES){
	lds R24,_descriptor_change2
	cpi R24,1
	brne L32
X16:
	.dbline 353
	.dbline 354
; 	   parameter_refresh = DESCRIPTOR_CHANGE2;
	ldi R24,11
	sts _parameter_refresh,R24
	.dbline 355
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 356
; 	   descriptor_change2 = NO;
	clr R2
	sts _descriptor_change2,R2
	.dbline 357
; 	   }
	xjmp L33
L32:
	.dbline 358
; 	else if (descriptor_change3 == YES){
	lds R24,_descriptor_change3
	cpi R24,1
	brne L34
X17:
	.dbline 358
	.dbline 359
; 	   parameter_refresh = DESCRIPTOR_CHANGE3;
	ldi R24,12
	sts _parameter_refresh,R24
	.dbline 360
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 361
; 	   descriptor_change3 = NO;
	clr R2
	sts _descriptor_change3,R2
	.dbline 362
; 	   }
	xjmp L35
L34:
	.dbline 363
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L36
X18:
	.dbline 363
	.dbline 364
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 365
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 366
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 367
; 	   }
	xjmp L37
L36:
	.dbline 368
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L38
X19:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L38
X20:
	.dbline 368
	.dbline 369
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,9
	brlo L40
X21:
	.dbline 370
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L41
L40:
	.dbline 372
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L41:
	.dbline 373
; 	   }
L38:
L37:
L35:
L33:
L31:
L29:
L27:
L25:
L23:
L21:
L19:
L17:
L15:
L11:
L7:
	.dbline 374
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
	.dbline 378
; }
; /****************************************************************************/
; void DATA_SETUP(void)
; {
	.dbline 383
;    unsigned char temp;
;    
; //   *(ParamBoardRev_Message+8) = board_revision;
;    
;    WDR();
	wdr
	.dbline 385
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 386
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 387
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
	.dbline 389
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 390
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 391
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
	.dbline 393
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 394
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 395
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
	.dbline 397
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 398
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 399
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
	.dbline 401
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 402
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 403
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
	.dbline 405
; 
;    WDR();
	wdr
	.dbline 407
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 408
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 409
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
	.dbline 411
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,26
	.dbline 412
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 413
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
	.dbline 415
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,16
	.dbline 416
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 417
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
	.dbline 419
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,14
	.dbline 420
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 421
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
	.dbline 423
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,36
	.dbline 424
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 425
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
	.dbline 427
;    
;    WDR();
	wdr
	.dbline 453
; 
; /*   temp = sizeof(Parameter22A_Message);
;    Parameter22A.length = temp;
;    Parameter22A.CRC = getMessageCrc(Parameter22A_Message, Parameter22A.length, 0);
;    
;    temp = sizeof(Parameter22B_Message);
;    Parameter22B.length = temp;
;    Parameter22B.CRC = getMessageCrc(Parameter22B_Message, Parameter22B.length, 0);
;   
;    temp = sizeof(Parameter23A_Message);
;    Parameter23A.length = temp;
;    Parameter23A.CRC = getMessageCrc(Parameter23A_Message, Parameter23A.length, 0);
;    
;    temp = sizeof(Parameter23B_Message);
;    Parameter23B.length = temp;
;    Parameter23B.CRC = getMessageCrc(Parameter23B_Message, Parameter23B.length, 0);
; /*   
;    temp = sizeof(Parameter24A_Message);
;    Parameter24A.length = temp;
;    Parameter24A.CRC = getMessageCrc(Parameter24A_Message, Parameter24A.length, 0);
;    
;    temp = sizeof(Parameter24B_Message);
;    Parameter24B.length = temp;
;    Parameter24B.CRC = getMessageCrc(Parameter24B_Message, Parameter24B.length, 0);
; */  
;    temp = sizeof(Parameter2B_Message);
	ldi R20,87
	.dbline 454
;    Parameter2B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2B+1,R3
	sts _Parameter2B,R2
	.dbline 455
;    Parameter2B.CRC = getMessageCrc(Parameter2B_Message, Parameter2B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2B
	lds R19,_Parameter2B+1
	ldi R16,<_Parameter2B_Message
	ldi R17,>_Parameter2B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2B+2+1,R11
	sts _Parameter2B+2,R10
	.dbline 457
; 
;    temp = sizeof(Parameter31_Message);
	ldi R20,47
	.dbline 458
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 459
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
	.dbline 461
;   
;    temp = sizeof(Parameter32_Message);
	ldi R20,218
	.dbline 462
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 463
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
	.dbline 465
;   
;    temp = sizeof(Parameter33A_Message);
	ldi R20,101
	.dbline 466
;    Parameter33A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33A+1,R3
	sts _Parameter33A,R2
	.dbline 467
;    Parameter33A.CRC = getMessageCrc(Parameter33A_Message, Parameter33A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter33A
	lds R19,_Parameter33A+1
	ldi R16,<_Parameter33A_Message
	ldi R17,>_Parameter33A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter33A+2+1,R11
	sts _Parameter33A+2,R10
	.dbline 469
;    
;    temp = sizeof(Parameter33B_Message);
	ldi R20,90
	.dbline 470
;    Parameter33B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33B+1,R3
	sts _Parameter33B,R2
	.dbline 471
;    Parameter33B.CRC = getMessageCrc(Parameter33B_Message, Parameter33B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter33B
	lds R19,_Parameter33B+1
	ldi R16,<_Parameter33B_Message
	ldi R17,>_Parameter33B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter33B+2+1,R11
	sts _Parameter33B+2,R10
	.dbline 473
;    
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 474
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 475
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
	.dbline 477
;   
;    temp = sizeof(Parameter3E_Message);
	ldi R20,43
	.dbline 478
;    Parameter3E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3E+1,R3
	sts _Parameter3E,R2
	.dbline 479
;    Parameter3E.CRC = getMessageCrc(Parameter3E_Message, Parameter3E.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter3E
	lds R19,_Parameter3E+1
	ldi R16,<_Parameter3E_Message
	ldi R17,>_Parameter3E_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter3E+2+1,R11
	sts _Parameter3E+2,R10
	.dbline 481
;   
;    temp = sizeof(Parameter3C_Message);
	ldi R20,31
	.dbline 482
;    Parameter3C.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3C+1,R3
	sts _Parameter3C,R2
	.dbline 483
;    Parameter3C.CRC = getMessageCrc(Parameter3C_Message, Parameter3C.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter3C
	lds R19,_Parameter3C+1
	ldi R16,<_Parameter3C_Message
	ldi R17,>_Parameter3C_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter3C+2+1,R11
	sts _Parameter3C+2,R10
	.dbline 485
;    
;    temp = sizeof(Parameter3D_Message);
	ldi R20,46
	.dbline 486
;    Parameter3D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3D+1,R3
	sts _Parameter3D,R2
	.dbline 487
;    Parameter3D.CRC = getMessageCrc(Parameter3D_Message, Parameter3D.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter3D
	lds R19,_Parameter3D+1
	ldi R16,<_Parameter3D_Message
	ldi R17,>_Parameter3D_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter3D+2+1,R11
	sts _Parameter3D+2,R10
	.dbline 489
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 490
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 491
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
	.dbline 493
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 494
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 495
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
	.dbline 497
;    
;    WDR();
	wdr
	.dbline 499
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 500
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 501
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
	.dbline 503
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 504
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 505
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
	.dbline 507
;    
;    WDR();
	wdr
	.dbline 509
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,18
	.dbline 510
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 511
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
	.dbline 513
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 514
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 515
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
	.dbline 517
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 518
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 519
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
	.dbline 521
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 522
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 523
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
	.dbline 525
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 526
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 527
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
	.dbline 529
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 530
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 531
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
L42:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	sbiw R28,5
	.dbline -1
	.dbline 537
;  	 	   
; }
; 
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 538
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X94
	xjmp L73
X94:
X27:
	.dbline 538
	.dbline 539
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 541
; 	   //if ((frame_count == 0) && (start_parameter_dump == NO)){
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X95
	xjmp L75
X95:
X28:
	lds R2,_restart_sent
	tst R2
	brne L75
X29:
	.dbline 541
	.dbline 543
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 544
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 545
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 547
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 548
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 549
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
	.dbline 551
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
	.dbline 554
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 555
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 556
; 	   	  }
	xjmp L74
L75:
	.dbline 557
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X96
	xjmp L78
X96:
X30:
	lds R2,_restore_start
	tst R2
	breq X97
	xjmp L78
X97:
X31:
	.dbline 557
	.dbline 561
;     	
; //    		COM_ACTIVITY_LED_ON;
; //			CASCADE_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 563
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 565
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X98
	xjmp L80
X98:
X32:
	.dbline 565
	.dbline 566
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 567
; 			   destination_address = GEAR_CONTROLLER;
	clr R2
	sts _destination_address,R2
	.dbline 568
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
	ldi R24,201
	sts _message_type_response,R24
	.dbline 569
; 			   message_type = CANMSG_GET_PARAM;
	ldi R24,73
	sts _message_type,R24
	.dbline 571
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
	ldi R24,13
	sts _mob_temp,R24
	.dbline 572
; 			   MOb_buffer[mob_temp].buffer[1] = 2;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 573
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
	.dbline 575
; 			   //message_type_response = CANMSG_TRAP;
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L86
X33:
	.dbline 575
	.dbline 576
; 			   	  if (aes1_lock == DOLBY_E)
	lds R24,_aes1_lock
	cpi R24,3
	brne L88
X34:
	.dbline 577
; 			   	  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,3);
	ldi R24,3
	std y+0,R24
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L89
L88:
	.dbline 578
; 			   	  else if (aes1_lock == DOLBY_AC3)
	lds R24,_aes1_lock
	cpi R24,2
	brne L90
X35:
	.dbline 579
; 			   	  	   MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,2);
	ldi R24,2
	std y+0,R24
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L91
L90:
	.dbline 580
; 			   	  else if (aes1_lock != NO_LOCK)
	lds R2,_aes1_lock
	tst R2
	breq L92
X36:
	.dbline 581
; 			      	   MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,1);
	ldi R24,1
	std y+0,R24
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L93
L92:
	.dbline 583
; 			   	  else
; 			      	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,0);
	clr R2
	std y+0,R2
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
L93:
L91:
L89:
	.dbline 585
; 			   
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 586
; 			   	  }
L86:
	.dbline 588
; 			
; 				  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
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
	.dbline 589
; 		 		  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X99
	xjmp L81
X99:
X37:
	.dbline 590
; 			   	  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 591
; 			    }
	xjmp L81
L80:
	.dbline 593
; #ifdef AES2_AVAILABLE
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,9
	breq X100
	xjmp L96
X100:
X38:
	.dbline 593
	.dbline 594
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 595
; 			   destination_address = GEAR_CONTROLLER;
	clr R2
	sts _destination_address,R2
	.dbline 596
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
	ldi R24,201
	sts _message_type_response,R24
	.dbline 597
; 			   message_type = CANMSG_GET_PARAM;
	ldi R24,73
	sts _message_type,R24
	.dbline 599
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
	ldi R24,13
	sts _mob_temp,R24
	.dbline 600
; 			   MOb_buffer[mob_temp].buffer[1] = 2;
	mov R2,R24
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 601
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
	.dbline 603
; 			   //message_type_response = CANMSG_TRAP;
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L102
X39:
	.dbline 603
	.dbline 604
; 			   	  if (aes2_lock == DOLBY_E)
	lds R24,_aes2_lock
	cpi R24,3
	brne L104
X40:
	.dbline 605
; 			   	  	 MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,3);
	ldi R24,3
	std y+0,R24
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L105
L104:
	.dbline 606
; 			   	  else if (aes2_lock == DOLBY_AC3)
	lds R24,_aes2_lock
	cpi R24,2
	brne L106
X41:
	.dbline 607
; 			   	  	   MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,2);
	ldi R24,2
	std y+0,R24
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L107
L106:
	.dbline 608
; 			   	  else if (aes2_lock != NO_LOCK)
	lds R2,_aes2_lock
	tst R2
	breq L108
X42:
	.dbline 609
; 			      	   MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,1);
	ldi R24,1
	std y+0,R24
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L109
L108:
	.dbline 611
; 			   	  else
; 			      	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,0);
	clr R2
	std y+0,R2
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
L109:
L107:
L105:
	.dbline 613
; 			   
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 614
; 			   	  }
L102:
	.dbline 616
; 			
; 				  frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
	movw R30,R28
	adiw R30,1
	ldi R16,4
	ldi R17,0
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
	.dbline 617
; 		 		  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X101
	xjmp L97
X101:
X43:
	.dbline 618
; 			   	  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 619
; 			     }
	xjmp L97
L96:
	.dbline 621
; #endif
; 			else if (parameter_refresh == DOLBY_DECODER){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X102
	xjmp L112
X102:
X44:
	.dbline 621
	.dbline 622
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 623
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 624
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
	.dbline 626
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
	.dbline 627
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0B;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 629
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 631
; 		 	   // value
; 		 	   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	breq X103
	xjmp L121
X103:
X45:
	.dbline 631
	.dbline 632
; 		   	   	  if (active == INPUT1){
	lds R2,_active
	tst R2
	breq X104
	xjmp L123
X104:
X46:
	.dbline 632
	.dbline 633
; 			   	  	 if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L125
X47:
	.dbline 633
	.dbline 634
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
	.dbline 635
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
	.dbline 636
; 			   	  	 	}
	xjmp L113
L125:
	.dbline 637
; 			   		 else{
	.dbline 638
; 					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 639
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // YES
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
	.dbline 640
; 			   	  	 	}
	.dbline 641
; 					  }
	xjmp L113
L123:
	.dbline 642
; 			   	  else if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	breq X105
	xjmp L135
X105:
X48:
	.dbline 642
	.dbline 643
; 			   	     if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L137
X49:
	.dbline 643
	.dbline 644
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
	.dbline 645
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
	.dbline 646
; 			   	  	 	}
	xjmp L113
L137:
	.dbline 647
; 			   		 else{
	.dbline 648
; 					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // YES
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
	.dbline 650
; 						}
	.dbline 651
; 			   	  	 }
	xjmp L113
L135:
	.dbline 652
; 			   	  else{
	.dbline 653
; 			   	     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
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
	.dbline 655
; 			   	  	 }
	.dbline 656
; 			   	  }
	xjmp L113
L121:
	.dbline 657
; 			   else{
	.dbline 658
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
	.dbline 659
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
	.dbline 660
; 			   	  }
	.dbline 661
; 			   }
	xjmp L113
L112:
	.dbline 662
;             else if (parameter_refresh == DIALNORM){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X106
	xjmp L155
X106:
X50:
	.dbline 662
	.dbline 663
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 665
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 666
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
	.dbline 668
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
	.dbline 669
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
	.dbline 671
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
	.dbline 673
; 		 	   // value
; 		 	   if (dialnorm_enable == YES){
	lds R24,_dialnorm_enable
	cpi R24,1
	brne L164
X51:
	.dbline 673
	.dbline 674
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
	.dbline 675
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
	.dbline 676
; 			   	  }
	xjmp L156
L164:
	.dbline 677
; 			   else{
	.dbline 678
; 			      dialnorm_enable = NO;
	clr R2
	sts _dialnorm_enable,R2
	.dbline 679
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
	.dbline 680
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
	.dbline 681
; 			   	  }
	.dbline 682
; 			   }
	xjmp L156
L155:
	.dbline 683
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE){ 
	lds R24,_parameter_refresh
	cpi R24,10
	breq X107
	xjmp L174
X107:
X52:
	.dbline 683
	.dbline 685
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 686
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 687
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGED; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 689
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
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
	.dbline 690
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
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
	.dbline 692
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 693
; 		 	   }
	xjmp L175
L174:
	.dbline 695
; 			
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE3){ 
	lds R24,_parameter_refresh
	cpi R24,12
	breq X108
	xjmp L183
X108:
X53:
	.dbline 695
	.dbline 697
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 698
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 699
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGED; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 701
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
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
	.dbline 702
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
	.dbline 704
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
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
; 		 	   }
	xjmp L184
L183:
	.dbline 706
; 			else if (parameter_refresh == MENU_CHANGE){ 
	lds R24,_parameter_refresh
	cpi R24,13
	breq X109
	xjmp L192
X109:
X54:
	.dbline 706
	.dbline 708
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 709
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 710
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_MENU_CHANGED; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 712
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 1;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,1
	std z+0,R24
	.dbline 713
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0;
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
	.dbline 715
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 3; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 716
; 		 	   }
	xjmp L193
L192:
	.dbline 718
; 			
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE2){ 
	lds R24,_parameter_refresh
	cpi R24,11
	breq X110
	xjmp L201
X110:
X55:
	.dbline 718
	.dbline 720
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 721
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 722
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGED; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 724
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 2;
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
	.dbline 725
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
	.dbline 727
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 729
; 			   //paes1_lock = 255;
; 		 	   }
	xjmp L202
L201:
	.dbline 745
; 			
; 			/*else if (parameter_refresh == MAIN_AUDIO_SELECTOR){ 
; 			   message_type_response = CANMSG_REPORT_PARAM;
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 3;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 2;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	   // value
; 		 	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
; 			   }*/
; 			else if (parameter_refresh == MODE){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X111
	xjmp L210
X111:
X56:
	.dbline 745
	.dbline 746
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 748
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 749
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
	.dbline 751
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
	.dbline 752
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
	.dbline 754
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
	.dbline 756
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
	.dbline 757
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = mode;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_mode
	std z+0,R2
	.dbline 758
; 			   }
	xjmp L211
L210:
	.dbline 759
; 			else if (parameter_refresh == AUTO_SWAP){ 
	lds R24,_parameter_refresh
	cpi R24,8
	breq X112
	xjmp L223
X112:
X57:
	.dbline 759
	.dbline 760
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 762
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 763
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
	.dbline 765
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
	.dbline 766
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 1;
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
	.dbline 768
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
	.dbline 770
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
	.dbline 771
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_swap;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_auto_swap
	std z+0,R2
	.dbline 772
; 			   }
	xjmp L224
L223:
	.dbline 774
; 			
; 			else if (parameter_refresh == REFERENCE_SELECTOR){ 
	lds R24,_parameter_refresh
	cpi R24,6
	breq X113
	xjmp L236
X113:
X58:
	.dbline 774
	.dbline 775
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 777
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 778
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
	.dbline 780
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
	.dbline 781
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 3;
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
	.dbline 783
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
	.dbline 785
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
	.dbline 786
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = reference_sel;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_reference_sel
	std z+0,R2
	.dbline 787
; 			   }
	xjmp L237
L236:
	.dbline 789
; 
; 			else if (parameter_refresh == DOWNMIX_TYPE){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X114
	xjmp L249
X114:
X59:
	.dbline 789
	.dbline 790
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 792
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 793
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
	.dbline 795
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
	.dbline 796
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
	.dbline 798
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
	.dbline 800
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
	.dbline 801
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = downmix_type;  // OUTPUT1
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_downmix_type
	std z+0,R2
	.dbline 802
; 			   }
	xjmp L250
L249:
	.dbline 804
; 			
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X115
	xjmp L262
X115:
X60:
	.dbline 804
	.dbline 805
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 806
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 807
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 808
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
	.dbline 810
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
	.dbline 811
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
	.dbline 813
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
	.dbline 815
; 		 		 // value
; 		 		 if (mode == MODE4){ // Dual Aes input Dolby+PCM
	lds R24,_mode
	cpi R24,3
	breq X116
	xjmp L271
X116:
X61:
	.dbline 815
	.dbline 816
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L273
X62:
	lds R2,_aes2_lock
	tst R2
	brne L273
X63:
	.dbline 816
	.dbline 817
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
	.dbline 818
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 819
; 			   	 	}
	xjmp L272
L273:
	.dbline 820
; 			  else if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L279
X64:
	.dbline 820
	.dbline 821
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
	.dbline 822
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  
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
	.dbline 823
; 			   	 	}
	xjmp L272
L279:
	.dbline 824
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L285
X65:
	.dbline 824
	.dbline 825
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
	.dbline 826
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 827
; 			   	 	}
	xjmp L272
L285:
	.dbline 828
; 			  else if (aes2_lock >= DOLBY_E){  
	lds R24,_aes2_lock
	cpi R24,3
	brlo L291
X66:
	.dbline 828
	.dbline 829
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
	.dbline 830
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // aes1 no lock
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
	.dbline 831
; 			   	 	}
	xjmp L272
L291:
	.dbline 832
; 			  else if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L297
X67:
	.dbline 832
	.dbline 833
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
	.dbline 834
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  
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
	.dbline 835
; 			   	 	}
	xjmp L272
L297:
	.dbline 836
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L303
X68:
	.dbline 836
	.dbline 837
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
	.dbline 838
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 839
; 			   	 	}
	xjmp L272
L303:
	.dbline 840
; 			  else{
	.dbline 841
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
	.dbline 842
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
	.dbline 843
; 			   	 	}
	.dbline 844
; 				  }
	xjmp L272
L271:
	.dbline 845
; 			else if (mode == MODE1){  //Single AES input w/ src
	lds R2,_mode
	tst R2
	breq X117
	xjmp L313
X117:
X69:
	.dbline 845
	.dbline 846
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L315
X70:
	lds R2,_aes2_lock
	tst R2
	brne L315
X71:
	.dbline 846
	.dbline 847
; 			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
; 			 	}
	xjmp L314
L315:
	.dbline 850
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L321
X72:
	.dbline 850
	.dbline 851
; 			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 853
; 			   	}
	xjmp L314
L321:
	.dbline 854
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L327
X73:
	.dbline 854
	.dbline 855
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 856
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 857
; 			   	}
	xjmp L314
L327:
	.dbline 858
; 			  else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L333
X74:
	.dbline 858
	.dbline 859
; 			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 860
; 			  	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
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
	.dbline 861
; 			  	}
	xjmp L314
L333:
	.dbline 862
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L339
X75:
	.dbline 862
	.dbline 863
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 864
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 865
; 			   	}
	xjmp L314
L339:
	.dbline 866
; 			  else{
	.dbline 867
; 			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 868
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 869
; 			 	}
	.dbline 870
; 			  }
	xjmp L314
L313:
	.dbline 871
; 			else if (mode == MODE3){  //single AES input
	lds R24,_mode
	cpi R24,2
	breq X118
	xjmp L349
X118:
X76:
	.dbline 871
	.dbline 872
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L351
X77:
	lds R2,_aes2_lock
	tst R2
	brne L351
X78:
	.dbline 872
	.dbline 873
; 			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 874
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 875
; 			 	}
	xjmp L350
L351:
	.dbline 876
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L357
X79:
	.dbline 876
	.dbline 877
; 			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 878
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 879
; 			   	}
	xjmp L350
L357:
	.dbline 880
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L363
X80:
	.dbline 880
	.dbline 881
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 883
; 			   	}
	xjmp L350
L363:
	.dbline 884
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L369
X81:
	.dbline 884
	.dbline 885
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 887
; 			   	}
	xjmp L350
L369:
	.dbline 888
; 			  else{
	.dbline 889
; 			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 890
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 891
; 			 	}
	.dbline 892
; 			  }
	xjmp L350
L349:
	.dbline 894
; 			
; 			else{ //dual aes input w/ auto swap
	.dbline 895
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L379
X82:
	lds R2,_aes2_lock
	tst R2
	brne L379
X83:
	.dbline 895
	.dbline 896
; 			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 897
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 898
; 			 	}
	xjmp L380
L379:
	.dbline 899
; 			  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
	lds R2,_active
	tst R2
	brne L385
X84:
	lds R2,_aes1_lock
	tst R2
	brne L385
X85:
	.dbline 899
	.dbline 900
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 901
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes2 no lock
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
	.dbline 902
; 			   	 	}
	xjmp L386
L385:
	.dbline 904
; 			  
; 			  else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
	lds R2,_active
	tst R2
	brne L391
X86:
	lds R24,_aes1_lock
	cpi R24,3
	brsh L391
X87:
	.dbline 904
	.dbline 905
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 906
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 907
; 			   	 	}
	xjmp L392
L391:
	.dbline 908
; 			  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
	lds R24,_active
	cpi R24,1
	brne L397
X88:
	lds R2,_aes2_lock
	tst R2
	brne L397
X89:
	.dbline 908
	.dbline 909
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 910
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
	.dbline 911
; 			   	 	}
	xjmp L398
L397:
	.dbline 913
; 			  
; 			  else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
	lds R24,_active
	cpi R24,1
	brne L403
X90:
	lds R24,_aes2_lock
	cpi R24,3
	brsh L403
X91:
	.dbline 913
	.dbline 914
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 915
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // aes2 no lock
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
	.dbline 916
; 			   	 	}
	xjmp L404
L403:
	.dbline 917
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L409
X92:
	.dbline 917
	.dbline 918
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
	.dbline 919
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 920
; 			   	 	}
	xjmp L410
L409:
	.dbline 922
; 				    
; 			  else{
	.dbline 923
; 			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 924
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 925
; 			 	}
L410:
L404:
L398:
L392:
L386:
L380:
	.dbline 926
; 			  }
L350:
L314:
L272:
	.dbline 927
; 			 }
L262:
L250:
L237:
L224:
L211:
L202:
L193:
L184:
L175:
L156:
L113:
L97:
L81:
	.dbline 929
; 		
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 930
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 932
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
	.dbline 934
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 935
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 937
; 	   
; 	   		}
	xjmp L74
L78:
	.dbline 938
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L74
X93:
	.dbline 938
	.dbline 939
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 942
; 			
; 			//CANTX(9);
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 943
; 		  	time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 945
; 	   
; 			}
	.dbline 946
; 	}
	xjmp L74
L73:
	.dbline 947
;  else{
	.dbline 948
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 950
; //	 COM_ACTIVITY_LED_OFF;
; 	 }
L74:
	.dbline -2
L72:
	.dbline 0 ; func end
	adiw R28,5
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1386:
	.word `L1379
	.word `L422
	.word `L422
	.word `L1371
	.word `L422
	.word `L425
	.word `L432
	.word `L440
	.word `L422
	.word `L558
	.word `L987
	.word `L422
	.word `L422
	.word `L422
	.word `L422
	.word `L422
	.word `L1295
	.word `L1305
	.word `L1329
	.word `L1349
	.word `L422
	.word `L422
	.word `L1373
	.word `L1375
	.word `L1377
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 954
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 955
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 956
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	brge X289
	xjmp L422
X289:
X119:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X290
	xjmp L422
X290:
X120:
	ldi R24,<L1386
	ldi R25,>L1386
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
X121:
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
	.dbline 956
L425:
	.dbline 958
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 959
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 960
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 961
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 964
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
	.dbline 966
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
	.dbline 967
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
	.dbline 970
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L423
L432:
	.dbline 972
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 974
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
	brne L433
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L433
X123:
	.dbline 974
	.dbline 975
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
	.dbline 976
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 977
; 			}
	xjmp L423
L433:
	.dbline 978
; 		 else{
	.dbline 980
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 981
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 983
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
	.dbline 984
; 		 	 }
	.dbline 986
; 		 
; 		 break;
	xjmp L423
L440:
	.dbline 988
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 989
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
	breq X291
	xjmp L441
X291:
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L441
X125:
	.dbline 989
	.dbline 990
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L447
X126:
	.dbline 990
	.dbline 991
; 			   MESSAGE_CREATOR_PARAMETER_22A(2,2);
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22A
	.dbline 992
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 993
; 			   }
L447:
	.dbline 995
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
	.dbline 996
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 997
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X292
	xjmp L423
X292:
X127:
	.dbline 998
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 999
; 		 	}
	xjmp L423
L441:
	.dbline 1000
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
	breq X293
	xjmp L451
X293:
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L451
X129:
	.dbline 1000
	.dbline 1001
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L457
X130:
	.dbline 1001
	.dbline 1002
; 			   MESSAGE_CREATOR_PARAMETER_22A(2,3);
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22A
	.dbline 1003
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1004
; 			   }
L457:
	.dbline 1006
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
	.dbline 1007
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1008
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X294
	xjmp L423
X294:
X131:
	.dbline 1009
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1010
; 		 	}
	xjmp L423
L451:
	.dbline 1011
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
	breq X295
	xjmp L461
X295:
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L461
X133:
	.dbline 1011
	.dbline 1012
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L467
X134:
	.dbline 1012
	.dbline 1013
; 			   MESSAGE_CREATOR_PARAMETER_24A();
	xcall _MESSAGE_CREATOR_PARAMETER_24A
	.dbline 1014
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1015
; 			   }
L467:
	.dbline 1017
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
	.dbline 1018
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1019
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X296
	xjmp L423
X296:
X135:
	.dbline 1020
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1021
; 		 	}
	xjmp L423
L461:
	.dbline 1022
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
	breq X297
	xjmp L471
X297:
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L471
X137:
	.dbline 1022
	.dbline 1023
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L477
X138:
	.dbline 1023
	.dbline 1024
; 			   MESSAGE_CREATOR_PARAMETER_2B();
	xcall _MESSAGE_CREATOR_PARAMETER_2B
	.dbline 1025
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1026
; 			   }
L477:
	.dbline 1028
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
	.dbline 1029
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1030
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X298
	xjmp L423
X298:
X139:
	.dbline 1031
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1032
; 		 	}
	xjmp L423
L471:
	.dbline 1033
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
	brne L481
X140:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L481
X141:
	.dbline 1033
	.dbline 1034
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
	.dbline 1035
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1036
; 		 	}
	xjmp L423
L481:
	.dbline 1037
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
	brne L487
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L487
X143:
	.dbline 1037
	.dbline 1038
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
	.dbline 1039
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1040
; 		 	}
	xjmp L423
L487:
	.dbline 1041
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
	brne L493
X144:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L493
X145:
	.dbline 1041
	.dbline 1042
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
	.dbline 1043
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1044
; 		 	}
	xjmp L423
L493:
	.dbline 1045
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
	brne L499
X146:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L499
X147:
	.dbline 1045
	.dbline 1046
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
	.dbline 1047
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1048
; 		 	}
	xjmp L423
L499:
	.dbline 1049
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
	brne L505
X148:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L505
X149:
	.dbline 1049
	.dbline 1050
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
	.dbline 1051
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1052
; 		 	}
	xjmp L423
L505:
	.dbline 1053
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
	brne L511
X150:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L511
X151:
	.dbline 1053
	.dbline 1054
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
	.dbline 1055
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1056
; 		 	}
	xjmp L423
L511:
	.dbline 1057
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
	breq X299
	xjmp L517
X299:
X152:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L517
X153:
	.dbline 1057
	.dbline 1058
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L523
X154:
	.dbline 1058
	.dbline 1059
; 			   MESSAGE_CREATOR_PARAMETER_32(3,2);
	ldi R18,2
	ldi R16,3
	xcall _MESSAGE_CREATOR_PARAMETER_32
	.dbline 1060
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1061
; 			   }
L523:
	.dbline 1063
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
	.dbline 1064
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1065
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X300
	xjmp L423
X300:
X155:
	.dbline 1066
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1067
; 		 	}
	xjmp L423
L517:
	.dbline 1068
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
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
	brne L527
X156:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L527
X157:
	.dbline 1068
	.dbline 1069
; 		 	frame_count = MultiFrameMessageTransmission(Parameter33A, Parameter33A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter33A_Message
	ldi R19,>_Parameter33A_Message
	ldi R24,<_Parameter33A
	ldi R25,>_Parameter33A
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 1070
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1071
; 			}
	xjmp L423
L527:
	.dbline 1072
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
	brne L533
X158:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L533
X159:
	.dbline 1072
	.dbline 1073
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
	.dbline 1074
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1075
; 		 	}
	xjmp L423
L533:
	.dbline 1076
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
	brne L539
X160:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L539
X161:
	.dbline 1076
	.dbline 1077
; 		 	frame_count = MultiFrameMessageTransmission(Parameter3E, Parameter3E_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter3E_Message
	ldi R19,>_Parameter3E_Message
	ldi R24,<_Parameter3E
	ldi R25,>_Parameter3E
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 1078
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1079
; 		 	}
	xjmp L423
L539:
	.dbline 1080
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
	brne L545
X162:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L545
X163:
	.dbline 1080
	.dbline 1081
; 		 	frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter3C_Message
	ldi R19,>_Parameter3C_Message
	ldi R24,<_Parameter3C
	ldi R25,>_Parameter3C
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1083
; 		 	}
	xjmp L423
L545:
	.dbline 1084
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
	brne L551
X164:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L551
X165:
	.dbline 1084
	.dbline 1085
; 		 	frame_count = MultiFrameMessageTransmission(Parameter3D, Parameter3D_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter3D_Message
	ldi R19,>_Parameter3D_Message
	ldi R24,<_Parameter3D
	ldi R25,>_Parameter3D
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 1086
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1087
; 		 	}
	xjmp L423
L551:
	.dbline 1088
; 		 else{
	.dbline 1090
; //		 	 CASCADE_LED_ON;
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
	.dbline 1097
; 		 
; 			 
; 		 break;
	xjmp L423
L558:
	.dbline 1099
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1100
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
	breq X301
	xjmp L559
X301:
X166:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X302
	xjmp L559
X302:
X167:
	.dbline 1100
	.dbline 1101
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L565
X168:
	.dbline 1101
	.dbline 1102
; 			   if (aes1_lock == DOLBY_E)
	lds R24,_aes1_lock
	cpi R24,3
	brne L567
X169:
	.dbline 1103
; 			   	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,3);
	ldi R24,3
	std y+0,R24
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L568
L567:
	.dbline 1104
; 			   else if (aes1_lock == DOLBY_AC3)
	lds R24,_aes1_lock
	cpi R24,2
	brne L569
X170:
	.dbline 1105
; 			   	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,2);
	ldi R24,2
	std y+0,R24
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L570
L569:
	.dbline 1106
; 			   else if (aes1_lock != NO_LOCK)
	lds R2,_aes1_lock
	tst R2
	breq L571
X171:
	.dbline 1107
; 			      MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,1);
	ldi R24,1
	std y+0,R24
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L572
L571:
	.dbline 1109
; 			   else
; 			      MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,2,0);
	clr R2
	std y+0,R2
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
L572:
L570:
L568:
	.dbline 1111
; 			   
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1112
; 			   }
L565:
	.dbline 1114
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
	.dbline 1115
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1116
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X303
	xjmp L423
X303:
X172:
	.dbline 1117
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1118
; 		 	}
	xjmp L423
L559:
	.dbline 1119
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
	breq X304
	xjmp L575
X304:
X173:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X305
	xjmp L575
X305:
X174:
	.dbline 1119
	.dbline 1120
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L581
X175:
	.dbline 1120
	.dbline 1121
; 			   if (aes1_lock == DOLBY_E)
	lds R24,_aes1_lock
	cpi R24,3
	brne L583
X176:
	.dbline 1122
; 			   	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,3);
	ldi R24,3
	std y+0,R24
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L584
L583:
	.dbline 1123
; 			   else if (aes1_lock == DOLBY_AC3)
	lds R24,_aes1_lock
	cpi R24,2
	brne L585
X177:
	.dbline 1124
; 			   	  MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,2);
	ldi R24,2
	std y+0,R24
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L586
L585:
	.dbline 1125
; 			   else if (aes1_lock != NO_LOCK)
	lds R2,_aes1_lock
	tst R2
	breq L587
X178:
	.dbline 1126
; 			      MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,1);
	ldi R24,1
	std y+0,R24
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
	xjmp L588
L587:
	.dbline 1128
; 			   else
; 			      MESSAGE_CREATOR_PARAMETER_22_RESPONSE(2,3,0);
	clr R2
	std y+0,R2
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22_RESPONSE
L588:
L586:
L584:
	.dbline 1130
; 			   
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1131
; 			   }
L581:
	.dbline 1133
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
	.dbline 1134
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1135
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X306
	xjmp L423
X306:
X179:
	.dbline 1136
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1137
; 		 	}
	xjmp L423
L575:
	.dbline 1139
; #ifdef AES2_AVAILABLE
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
	breq X307
	xjmp L591
X307:
X180:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X308
	xjmp L591
X308:
X181:
	.dbline 1139
	.dbline 1140
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1141
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1142
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1144
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1145
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1147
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
	.dbline 1149
; 		 	// value
; 			if (mode == MODE4){ // Dual Aes input Dolby+PCM
	lds R24,_mode
	cpi R24,3
	breq X309
	xjmp L608
X309:
X182:
	.dbline 1149
	.dbline 1150
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L610
X183:
	lds R2,_aes2_lock
	tst R2
	brne L610
X184:
	.dbline 1150
	.dbline 1151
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
	.dbline 1152
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 1153
; 			   	 	}
	xjmp L423
L610:
	.dbline 1154
; 			  else if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L616
X185:
	.dbline 1154
	.dbline 1155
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
	.dbline 1156
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  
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
	.dbline 1157
; 			   	 	}
	xjmp L423
L616:
	.dbline 1158
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L622
X186:
	.dbline 1158
	.dbline 1159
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
	.dbline 1160
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 1161
; 			   	 	}
	xjmp L423
L622:
	.dbline 1162
; 			  else if (aes2_lock >= DOLBY_E){  
	lds R24,_aes2_lock
	cpi R24,3
	brlo L628
X187:
	.dbline 1162
	.dbline 1163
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
	.dbline 1164
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT4;  // aes1 no lock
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
	.dbline 1165
; 			   	 	}
	xjmp L423
L628:
	.dbline 1166
; 			  else if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L634
X188:
	.dbline 1166
	.dbline 1167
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
	.dbline 1168
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  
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
	.dbline 1169
; 			   	 	}
	xjmp L423
L634:
	.dbline 1170
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L640
X189:
	.dbline 1170
	.dbline 1171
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
	.dbline 1172
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 1173
; 			   	 	}
	xjmp L423
L640:
	.dbline 1174
; 			  else{
	.dbline 1175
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
	.dbline 1176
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
	.dbline 1177
; 			   	 	}
	.dbline 1178
; 				  }
	xjmp L423
L608:
	.dbline 1179
; 			else if (mode == MODE1){  //Single AES input w/ src
	lds R2,_mode
	tst R2
	breq X310
	xjmp L650
X310:
X190:
	.dbline 1179
	.dbline 1180
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L652
X191:
	lds R2,_aes2_lock
	tst R2
	brne L652
X192:
	.dbline 1180
	.dbline 1181
; 			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1182
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 1183
; 			 	}
	xjmp L423
L652:
	.dbline 1184
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L658
X193:
	.dbline 1184
	.dbline 1185
; 			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1186
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 1187
; 			   	}
	xjmp L423
L658:
	.dbline 1188
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L664
X194:
	.dbline 1188
	.dbline 1189
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 1191
; 			   	}
	xjmp L423
L664:
	.dbline 1192
; 			  else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L670
X195:
	.dbline 1192
	.dbline 1193
; 			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1194
; 			  	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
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
	.dbline 1195
; 			  	}
	xjmp L423
L670:
	.dbline 1196
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L676
X196:
	.dbline 1196
	.dbline 1197
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1198
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 1199
; 			   	}
	xjmp L423
L676:
	.dbline 1200
; 			  else{
	.dbline 1201
; 			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1202
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 1203
; 			 	}
	.dbline 1204
; 			  }
	xjmp L423
L650:
	.dbline 1205
; 			else if (mode == MODE3){  //single AES input
	lds R24,_mode
	cpi R24,2
	breq X311
	xjmp L686
X311:
X197:
	.dbline 1205
	.dbline 1206
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L688
X198:
	lds R2,_aes2_lock
	tst R2
	brne L688
X199:
	.dbline 1206
	.dbline 1207
; 			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1208
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 1209
; 			 	}
	xjmp L423
L688:
	.dbline 1210
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L694
X200:
	.dbline 1210
	.dbline 1211
; 			  	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1212
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 1213
; 			   	}
	xjmp L423
L694:
	.dbline 1214
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L700
X201:
	.dbline 1214
	.dbline 1215
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1216
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 1217
; 			   	}
	xjmp L423
L700:
	.dbline 1218
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L706
X202:
	.dbline 1218
	.dbline 1219
; 			   	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 1221
; 			   	}
	xjmp L423
L706:
	.dbline 1222
; 			  else{
	.dbline 1223
; 			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1224
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 1225
; 			 	}
	.dbline 1226
; 			  }
	xjmp L423
L686:
	.dbline 1228
; 			
; 			else{ //dual aes input w/ auto swap
	.dbline 1229
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L716
X203:
	lds R2,_aes2_lock
	tst R2
	brne L716
X204:
	.dbline 1229
	.dbline 1230
; 			 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1231
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  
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
	.dbline 1232
; 			 	}
	xjmp L423
L716:
	.dbline 1233
; 			  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
	lds R2,_active
	tst R2
	brne L722
X205:
	lds R2,_aes1_lock
	tst R2
	brne L722
X206:
	.dbline 1233
	.dbline 1234
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1235
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes2 no lock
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
	.dbline 1236
; 			   	 	}
	xjmp L423
L722:
	.dbline 1238
; 			  
; 			  else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
	lds R2,_active
	tst R2
	brne L728
X207:
	lds R24,_aes1_lock
	cpi R24,3
	brsh L728
X208:
	.dbline 1238
	.dbline 1239
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1240
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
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
	.dbline 1241
; 			   	 	}
	xjmp L423
L728:
	.dbline 1242
; 			  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
	lds R24,_active
	cpi R24,1
	brne L734
X209:
	lds R2,_aes2_lock
	tst R2
	brne L734
X210:
	.dbline 1242
	.dbline 1243
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1244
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
	.dbline 1245
; 			   	 	}
	xjmp L423
L734:
	.dbline 1247
; 			  
; 			  else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
	lds R24,_active
	cpi R24,1
	brne L740
X211:
	lds R24,_aes2_lock
	cpi R24,3
	brsh L740
X212:
	.dbline 1247
	.dbline 1248
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1249
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // aes2 no lock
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
	.dbline 1250
; 			   	 	}
	xjmp L423
L740:
	.dbline 1251
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L746
X213:
	.dbline 1251
	.dbline 1252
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
	.dbline 1253
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES2 GREATER THAN 48kHz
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
	.dbline 1254
; 			   	 	}
	xjmp L423
L746:
	.dbline 1256
; 				    
; 			  else{
	.dbline 1257
; 			    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1258
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 1259
; 			 	}
	.dbline 1260
; 			  }
	.dbline 1261
; 			 }
	xjmp L423
L591:
	.dbline 1298
; #endif
; #ifndef AES2_AVAILABLE
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
; 		 	// value
; //		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
; //			   }
; 			if (aes1_lock == NO_LOCK){  
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
; 			   }
; //			else if (aes2_lock == NO_LOCK){  
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
; //			   }
; 			else{
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
; 			   }
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
; #endif
; 					
; 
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
	breq X312
	xjmp L756
X312:
X214:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X313
	xjmp L756
X313:
X215:
	.dbline 1298
	.dbline 1299
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1300
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1301
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1303
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1304
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1306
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
	.dbline 1308
; 		 	// value
; 		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
	lds R24,_Dolby_card_installed
	cpi R24,1
	breq X314
	xjmp L773
X314:
X216:
	.dbline 1308
	.dbline 1309
; 			   if (active == INPUT1){
	lds R2,_active
	tst R2
	breq X315
	xjmp L775
X315:
X217:
	.dbline 1309
	.dbline 1310
; 			   	  	 if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L777
X218:
	.dbline 1310
	.dbline 1311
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
	.dbline 1312
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
	.dbline 1313
; 			   	  	 	}
	xjmp L423
L777:
	.dbline 1314
; 			   		 else{
	.dbline 1315
; 					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1316
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // YES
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
	.dbline 1317
; 			   	  	 	}
	.dbline 1318
; 					  }
	xjmp L423
L775:
	.dbline 1319
; 			   	  else if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	breq X316
	xjmp L787
X316:
X219:
	.dbline 1319
	.dbline 1320
; 			   	     if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L789
X220:
	.dbline 1320
	.dbline 1321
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
	.dbline 1322
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
	.dbline 1323
; 			   	  	 	}
	xjmp L423
L789:
	.dbline 1324
; 			   		 else{
	.dbline 1325
; 					    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1326
; 			   	  	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // YES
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
	.dbline 1327
; 						}
	.dbline 1328
; 			   	  	 }
	xjmp L423
L787:
	.dbline 1329
; 			   	  else{
	.dbline 1330
; 			   	     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1331
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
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
	.dbline 1332
; 			   	  	 }
	.dbline 1333
; 			   	  }
	xjmp L423
L773:
	.dbline 1334
; 			else{
	.dbline 1335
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
	.dbline 1336
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // NO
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
	.dbline 1337
; 			   }
	.dbline 1338
; 			}
	xjmp L423
L756:
	.dbline 1340
; 
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X317
	xjmp L807
X317:
X221:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X318
	xjmp L807
X318:
X222:
	.dbline 1340
	.dbline 1341
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1342
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1343
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1345
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1346
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1348
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1350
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
	.dbline 1351
; 			MOb_buffer[MOB_buffer_free].buffer[5] = auto_swap;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_auto_swap
	std z+0,R2
	.dbline 1352
; 			}
	xjmp L423
L807:
	.dbline 1353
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
	breq X319
	xjmp L828
X319:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X320
	xjmp L828
X320:
X224:
	.dbline 1353
	.dbline 1354
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1355
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1356
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1358
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1359
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1361
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1363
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
	.dbline 1364
; 			MOb_buffer[MOB_buffer_free].buffer[5] = downmix_type;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_downmix_type
	std z+0,R2
	.dbline 1365
; 			}
	xjmp L423
L828:
	.dbline 1366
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
	breq X321
	xjmp L849
X321:
X225:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X322
	xjmp L849
X322:
X226:
	.dbline 1366
	.dbline 1367
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1368
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1369
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1371
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1372
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1374
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1376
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
	.dbline 1377
; 			MOb_buffer[MOB_buffer_free].buffer[5] = mode;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_mode
	std z+0,R2
	.dbline 1379
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
; 			}
	xjmp L423
L849:
	.dbline 1380
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
	breq X323
	xjmp L870
X323:
X227:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X324
	xjmp L870
X324:
X228:
	.dbline 1380
	.dbline 1381
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1382
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1383
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1385
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1386
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1388
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1390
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
	.dbline 1391
; 			MOb_buffer[MOB_buffer_free].buffer[5] = reference_sel;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_reference_sel
	std z+0,R2
	.dbline 1392
; 			}
	xjmp L423
L870:
	.dbline 1394
; 		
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
	breq X325
	xjmp L891
X325:
X229:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X326
	xjmp L891
X326:
X230:
	.dbline 1394
	.dbline 1395
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1396
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1397
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1399
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1400
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1402
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1404
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper_dashboard;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_upper_dashboard
	std z+0,R2
	.dbline 1405
; 			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower_dashboard;  // ENABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_lower_dashboard
	std z+0,R2
	.dbline 1406
; 			}
	xjmp L423
L891:
	.dbline 1408
; 		 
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
	breq X327
	xjmp L912
X327:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X328
	xjmp L912
X328:
X232:
	.dbline 1408
	.dbline 1409
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1410
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1411
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1413
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1414
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1416
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1418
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
	.dbline 1419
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
	.dbline 1420
; 			}
	xjmp L423
L912:
	.dbline 1422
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
	breq X329
	xjmp L933
X329:
X233:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X330
	xjmp L933
X330:
X234:
	.dbline 1422
	.dbline 1423
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1424
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1425
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1427
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1428
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1430
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1432
; 		 	// value
;  		    MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1433
; 			MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_enable;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_dialnorm_enable
	std z+0,R2
	.dbline 1434
; 			}
	xjmp L423
L933:
	.dbline 1436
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
	brne L956
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L956
X236:
	.dbline 1436
	.dbline 1437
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
	.dbline 1438
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1439
; 		 	  }
	xjmp L423
L956:
	.dbline 1441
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
	brne L962
X237:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L962
X238:
	.dbline 1441
	.dbline 1442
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
	.dbline 1443
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1444
; 		 	  }
	xjmp L423
L962:
	.dbline 1446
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
	brne L968
X239:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L968
X240:
	.dbline 1446
	.dbline 1447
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
	.dbline 1448
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1449
; 		 	  }
	xjmp L423
L968:
	.dbline 1451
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
	brne L974
X241:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L974
X242:
	.dbline 1451
	.dbline 1452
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
	.dbline 1453
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1454
; 		 	  }
	xjmp L423
L974:
	.dbline 1455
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
	brne L980
X243:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L980
X244:
	.dbline 1455
	.dbline 1456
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
	.dbline 1457
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1458
; 		 	  }
	xjmp L423
L980:
	.dbline 1459
; 		 else{
	.dbline 1461
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1462
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1464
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
	.dbline 1465
; 		 	 }
	.dbline 1467
; 		 
; 		 break;
	xjmp L423
L987:
	.dbline 1469
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1470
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
	breq X331
	xjmp L988
X331:
X245:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X332
	xjmp L988
X332:
X246:
	.dbline 1470
	.dbline 1471
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1472
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1473
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1475
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1476
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1478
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
	.dbline 1480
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
	.dbline 1481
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
	.dbline 1482
; 			}
	xjmp L423
L988:
	.dbline 1483
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
	breq X333
	xjmp L1013
X333:
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X334
	xjmp L1013
X334:
X248:
	.dbline 1483
	.dbline 1484
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1485
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1486
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1488
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1489
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1491
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1493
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
	.dbline 1494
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
	.dbline 1495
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
	.dbline 1496
; 			}
	xjmp L423
L1013:
	.dbline 1497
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
	breq X335
	xjmp L1040
X335:
X249:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X336
	xjmp L1040
X336:
X250:
	.dbline 1497
	.dbline 1498
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1499
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1500
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1502
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1503
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1505
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1507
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
	.dbline 1508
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
	.dbline 1509
; 			restore_start = (INVERT_DATA(MOb_buffer[MOB_index].buffer[5])) & BIT0;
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
	.dbline 1510
; 			}
	xjmp L423
L1040:
	.dbline 1511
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
	breq X337
	xjmp L1067
X337:
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X338
	xjmp L1067
X338:
X252:
	.dbline 1511
	.dbline 1512
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1513
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1514
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1516
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1517
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1519
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1521
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X339
	xjmp L1084
X339:
X253:
	.dbline 1521
	.dbline 1522
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1523
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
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
	.dbline 1524
; 			   downmix_type = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _downmix_type,R2
	.dbline 1525
; 			   }
	xjmp L423
L1084:
	.dbline 1526
; 			else{
	.dbline 1527
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1528
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = downmix_type;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_downmix_type
	std z+0,R2
	.dbline 1529
; 			   }
	.dbline 1530
; 			}
	xjmp L423
L1067:
	.dbline 1531
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X340
	xjmp L1102
X340:
X254:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X341
	xjmp L1102
X341:
X255:
	.dbline 1531
	.dbline 1532
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1533
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1534
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1536
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1537
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1539
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1541
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X342
	xjmp L1119
X342:
X256:
	.dbline 1541
	.dbline 1542
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1543
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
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
	.dbline 1544
; 			   auto_swap = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _auto_swap,R2
	.dbline 1545
; 			   }
	xjmp L423
L1119:
	.dbline 1546
; 			else{
	.dbline 1547
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1548
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = auto_swap;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_auto_swap
	std z+0,R2
	.dbline 1549
; 			   }
	.dbline 1550
; 			}
	xjmp L423
L1102:
	.dbline 1552
; 		
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
	breq X343
	xjmp L1137
X343:
X257:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X344
	xjmp L1137
X344:
X258:
	.dbline 1552
	.dbline 1553
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1554
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1555
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1557
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1558
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1560
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1562
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X345
	xjmp L1154
X345:
X259:
	.dbline 1562
	.dbline 1563
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1564
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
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
	.dbline 1565
; 			   reference_sel = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _reference_sel,R2
	.dbline 1566
; 			   }
	xjmp L423
L1154:
	.dbline 1567
; 			else{
	.dbline 1568
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1569
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = reference_sel;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_reference_sel
	std z+0,R2
	.dbline 1570
; 			   }
	.dbline 1571
; 			}
	xjmp L423
L1137:
	.dbline 1572
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
	breq X346
	xjmp L1172
X346:
X260:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X347
	xjmp L1172
X347:
X261:
	.dbline 1572
	.dbline 1573
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1574
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1575
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1577
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1578
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1580
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1582
; 		 	// value
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper_dashboard;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_upper_dashboard
	std z+0,R2
	.dbline 1583
; 			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower_dashboard;  // ENABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_ad_result_lower_dashboard
	std z+0,R2
	.dbline 1584
; 			}
	xjmp L423
L1172:
	.dbline 1606
; 		 
; 		/*else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 			if (dashboard_enabled == YES){
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
; 			   main_audio_sel = MOb_buffer[MOB_index].buffer[5];
; 			   }
; 			else{
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
; 			   }
; 			}*/
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X348
	xjmp L1193
X348:
X262:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X349
	xjmp L1193
X349:
X263:
	.dbline 1606
	.dbline 1607
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1608
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1609
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1611
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1612
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1614
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1616
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X350
	xjmp L1210
X350:
X264:
	.dbline 1616
	.dbline 1617
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1618
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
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
	.dbline 1619
; 			   mode = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _mode,R2
	.dbline 1620
; 			   }
	xjmp L423
L1210:
	.dbline 1621
; 			else{
	.dbline 1622
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 1623
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = mode;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_mode
	std z+0,R2
	.dbline 1624
; 			   }
	.dbline 1625
; 			}
	xjmp L423
L1193:
	.dbline 1626
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
	breq X351
	xjmp L1228
X351:
X265:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X352
	xjmp L1228
X352:
X266:
	.dbline 1626
	.dbline 1627
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1628
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1629
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1631
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1632
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1634
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1636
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
	.dbline 1637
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
	.dbline 1638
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
	.dbline 1639
; 			}
	xjmp L423
L1228:
	.dbline 1640
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
	breq X353
	xjmp L1255
X353:
X267:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X354
	xjmp L1255
X354:
X268:
	.dbline 1640
	.dbline 1641
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1642
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1643
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1645
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1646
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1648
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1650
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
	.dbline 1651
; 			if (dashboard_enabled){
	lds R2,_dashboard_enabled
	tst R2
	brne X355
	xjmp L1276
X355:
X269:
	.dbline 1651
	.dbline 1652
; 			   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L1278
X270:
	.dbline 1652
	.dbline 1653
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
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
	.dbline 1654
; 			   	  dialnorm_enable = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _dialnorm_enable,R2
	.dbline 1655
; 			  	  }
	xjmp L423
L1278:
	.dbline 1656
; 			   else{
	.dbline 1657
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = NO;  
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
	.dbline 1658
; 			   	  dialnorm_enable = NO;
	sts _dialnorm_enable,R2
	.dbline 1659
; 			   	  }
	.dbline 1660
; 			   }
	xjmp L423
L1276:
	.dbline 1661
; 			else{
	.dbline 1662
; 			   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L1288
X271:
	.dbline 1662
	.dbline 1663
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = dialnorm_enable;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_dialnorm_enable
	std z+0,R2
	.dbline 1664
; 				  }
	xjmp L423
L1288:
	.dbline 1665
; 			   else{
	.dbline 1666
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = NO;  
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
	.dbline 1667
; 			   	  dialnorm_enable = NO;
	sts _dialnorm_enable,R2
	.dbline 1668
; 			   	  }
	.dbline 1669
; 			   }
	.dbline 1670
; 			}
	xjmp L423
L1255:
	.dbline 1672
; 		 
; 		 else{
	.dbline 1674
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1675
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1677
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
	.dbline 1678
; 		 	 }
	.dbline 1680
; 		 
; 		 break;
	xjmp L423
L1295:
	.dbline 1683
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1684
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
	brne L1296
X272:
	.dbline 1684
	.dbline 1685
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
	.dbline 1686
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1687
; 		 	}
	xjmp L423
L1296:
	.dbline 1688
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
	brne L1300
X273:
	.dbline 1688
	.dbline 1689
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
	.dbline 1690
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1691
; 		 	}
	xjmp L423
L1300:
	.dbline 1693
; 		 
; 		 else {
	.dbline 1695
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1696
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1698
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
	.dbline 1699
; 		 	 }
	.dbline 1700
; 		 break;
	xjmp L423
L1305:
	.dbline 1702
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1703
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1704
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1706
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
	brne L1306
X274:
	.dbline 1706
	.dbline 1708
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
	.dbline 1710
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
	.dbline 1712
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
	.dbline 1713
; 			}
	xjmp L423
L1306:
	.dbline 1714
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
	brne L1317
X275:
	.dbline 1714
	.dbline 1716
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
	.dbline 1718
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
	.dbline 1720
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
	.dbline 1721
; 			}
	xjmp L423
L1317:
	.dbline 1723
; 		 
; 		 else {
	.dbline 1725
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1726
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1728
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
	.dbline 1729
; 		 	 }
	.dbline 1730
; 		 break;
	xjmp L423
L1329:
	.dbline 1732
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1733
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
	brne L1330
X276:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1330
X277:
	.dbline 1733
	.dbline 1734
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
	.dbline 1735
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1736
; 		 	}
	xjmp L423
L1330:
	.dbline 1737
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
	brne L1336
X278:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1336
X279:
	.dbline 1737
	.dbline 1738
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
	.dbline 1739
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1740
; 		 	}
	xjmp L423
L1336:
	.dbline 1741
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
	brne L1342
X280:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1342
X281:
	.dbline 1741
	.dbline 1742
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
	.dbline 1743
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1744
; 		 	}
	xjmp L423
L1342:
	.dbline 1745
; 		 else{
	.dbline 1747
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1748
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1750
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
	.dbline 1751
; 		 	 }
	.dbline 1752
; 		 break;
	xjmp L423
L1349:
	.dbline 1754
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1755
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
	brne L1350
X282:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1350
X283:
	.dbline 1755
	.dbline 1756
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
	.dbline 1757
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1758
; 		 	}
	xjmp L423
L1350:
	.dbline 1759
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
	brne L1356
X284:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1356
X285:
	.dbline 1759
	.dbline 1760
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
	.dbline 1761
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1762
; 		 	}
	xjmp L423
L1356:
	.dbline 1763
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
	breq X356
	xjmp L1362
X356:
X286:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X357
	xjmp L1362
X357:
X287:
	.dbline 1763
	.dbline 1764
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L1368
X288:
	.dbline 1764
	.dbline 1765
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
	.dbline 1766
; 			   }
	xjmp L1369
L1368:
	.dbline 1767
; 			else{
	.dbline 1768
; 				frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu3OID_Message
	ldi R19,>_Menu3OID_Message
	ldi R24,<_Menu3OID
	ldi R25,>_Menu3OID
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 1769
; 				}
L1369:
	.dbline 1770
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1771
; 		 	}
	xjmp L423
L1362:
	.dbline 1772
; 		 else {
	.dbline 1774
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1775
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1777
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
	.dbline 1778
; 		 	 }
	.dbline 1779
; 		 break;
	xjmp L423
L1371:
	.dbline 1781
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1782
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1783
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1785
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
	.dbline 1786
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1787
; 		 break;
	xjmp L423
L1373:
	.dbline 1789
; 	case CANMSG_GET_SNMP_BASE: 
;          message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1790
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1791
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1793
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
	.dbline 1794
; 		 break;
	xjmp L423
L1375:
	.dbline 1796
; 	case CANMSG_GET_SNMP_OID: 
;          message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1797
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1798
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1800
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
	.dbline 1801
; 		 break;
	xjmp L423
L1377:
	.dbline 1803
; 	case CANMSG_GET_SNMP_TRAP: 
;          message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1804
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1805
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1807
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
	.dbline 1808
; 		 break;
	xjmp L423
L1379:
	.dbline 1810
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1811
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1812
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1813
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
	.dbline 1814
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
	.dbline 1815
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
	.dbline 1816
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1817
; 		 upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1818
; 		 break;
	xjmp L423
L422:
	.dbline 1823
; 	
; 	
; 	default:
; //	 	CASCADE_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1824
;   	    frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1826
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
	.dbline 1827
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1828
; 		}
L423:
	.dbline -2
L421:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1832
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1834
; 	
;  eepromWriteByte(10, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1836
;  
;  WDR();
	wdr
	.dbline 1838
;  
;  eepromWriteByte(11, mode);    
	lds R18,_mode
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1840
; 
;  WDR();
	wdr
	.dbline 1842
;  
;  eepromWriteByte(13, downmix_type);    
	lds R18,_downmix_type
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1844
;  
;  WDR();
	wdr
	.dbline 1846
;  
;  eepromWriteByte(14, dialnorm_enable); 
	lds R18,_dialnorm_enable
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1848
;  
;  WDR();
	wdr
	.dbline 1850
;  
;  eepromWriteByte(15, reference_sel); 
	lds R18,_reference_sel
	ldi R16,15
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1852
;  
;  WDR();
	wdr
	.dbline -2
L1387:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 1858
;  
;  
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1859
;  if (eepromReadByte(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L1389
X358:
	.dbline 1859
	.dbline 1861
;  	
; 	WDR();
	wdr
	.dbline 1862
; 	mode = eepromReadByte(11);
	ldi R16,11
	ldi R17,0
	xcall _eepromReadByte
	sts _mode,R16
	.dbline 1863
;  	downmix_type = eepromReadByte(13);
	ldi R16,13
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _downmix_type,R10
	.dbline 1864
;  	dialnorm_enable = eepromReadByte(14);
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _dialnorm_enable,R10
	.dbline 1865
; 	reference_sel = eepromReadByte(15);
	ldi R16,15
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _reference_sel,R10
	.dbline 1866
; 	WDR();
	wdr
	.dbline 1867
; 	}
L1389:
	.dbline -2
L1388:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24A _MESSAGE_CREATOR_PARAMETER_24A fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+34
;      p_entries -> y+18
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> R20,R21
;              j -> y+52
;              i -> y+50
	.even
_MESSAGE_CREATOR_PARAMETER_24A::
	xcall push_xgsetF0FC
	sbiw R28,54
	.dbline -1
	.dbline 1873
; 
; }
; /*******************************************************************************/
; #define P24_ENTRIES 8
; void MESSAGE_CREATOR_PARAMETER_24A(void)
; {
	.dbline 1875
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	.dbline 1875
	std y+53,R1
	std y+52,R0
	.dbline 1875
	clr R20
	clr R21
	.dbline 1876
;  char version_number = 0;
	clr R14
	.dbline 1877
;  __flash char *p = "Card Status";
	ldi R24,<L1392
	ldi R25,>L1392
	movw R12,R24
	.dbline 1883
;  
;  int string_length_entries[P24_ENTRIES];
;  int value[P24_ENTRIES];
;  __flash char *p_entries[P24_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1885
;  
;  p_entries[0] = "OK";
	ldi R24,<L1393
	ldi R25,>L1393
	std y+19,R25
	std y+18,R24
	.dbline 1886
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+35,R3
	std y+34,R2
	.dbline 1887
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+18
	ldd R17,y+19
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 1889
;  
;  p_entries[1] = "No AES Audio Locked";
	ldi R24,<L1395
	ldi R25,>L1395
	std y+21,R25
	std y+20,R24
	.dbline 1890
;  value[1] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+37,R25
	std y+36,R24
	.dbline 1891
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+20
	ldd R17,y+21
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1893
;  
;  p_entries[2] = "Main AES Input Unlocked";
	ldi R24,<L1400
	ldi R25,>L1400
	std y+23,R25
	std y+22,R24
	.dbline 1894
;  value[2] = 0x0202;
	ldi R24,514
	ldi R25,2
	std y+39,R25
	std y+38,R24
	.dbline 1895
;  string_length_entries[2] = cstrlen(p_entries[2]);
	ldd R16,y+22
	ldd R17,y+23
	xcall _cstrlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 1897
;  
;  p_entries[3] = "Sec. AES Input Unlocked";
	ldi R24,<L1405
	ldi R25,>L1405
	std y+25,R25
	std y+24,R24
	.dbline 1898
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+41,R25
	std y+40,R24
	.dbline 1899
;  string_length_entries[3] = cstrlen(p_entries[3]);
	ldd R16,y+24
	ldd R17,y+25
	xcall _cstrlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 1901
;  
;  p_entries[4] = "Sec. AES Input is Dolby";
	ldi R24,<L1410
	ldi R25,>L1410
	std y+27,R25
	std y+26,R24
	.dbline 1902
;  value[4] = 0x0401;
	ldi R24,1025
	ldi R25,4
	std y+43,R25
	std y+42,R24
	.dbline 1903
;  string_length_entries[4] = cstrlen(p_entries[4]);
	ldd R16,y+26
	ldd R17,y+27
	xcall _cstrlen
	movw R10,R16
	std y+11,R11
	std y+10,R10
	.dbline 1905
;  
;  p_entries[5] = "Main AES Input is not Dolby";
	ldi R24,<L1415
	ldi R25,>L1415
	std y+29,R25
	std y+28,R24
	.dbline 1906
;  value[5] = 0x0501;
	ldi R24,1281
	ldi R25,5
	std y+45,R25
	std y+44,R24
	.dbline 1907
;  string_length_entries[5] = cstrlen(p_entries[5]);
	ldd R16,y+28
	ldd R17,y+29
	xcall _cstrlen
	movw R10,R16
	std y+13,R11
	std y+12,R10
	.dbline 1909
;  
;  p_entries[6] = "Sec. AES Input is Dolby";
	ldi R24,<L1410
	ldi R25,>L1410
	std y+31,R25
	std y+30,R24
	.dbline 1910
;  value[6] = 0x0601;
	ldi R24,1537
	ldi R25,6
	std y+47,R25
	std y+46,R24
	.dbline 1911
;  string_length_entries[6] = cstrlen(p_entries[6]);
	ldd R16,y+30
	ldd R17,y+31
	xcall _cstrlen
	movw R10,R16
	std y+15,R11
	std y+14,R10
	.dbline 1913
;  
;  p_entries[7] = "Secondary AES Input is greater than 48 kHz";
	ldi R24,<L1424
	ldi R25,>L1424
	std y+33,R25
	std y+32,R24
	.dbline 1914
;  value[7] = 0x0701;
	ldi R24,1793
	ldi R25,7
	std y+49,R25
	std y+48,R24
	.dbline 1915
;  string_length_entries[7] = cstrlen(p_entries[7]);
	ldd R16,y+32
	ldd R17,y+33
	xcall _cstrlen
	movw R10,R16
	std y+17,R11
	std y+16,R10
	.dbline 1917
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1918
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1919
;  *(Current_Message + 2) = 0x04;
	ldi R24,4
	sts _Current_Message+2,R24
	.dbline 1920
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1921
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1922
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1923
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1924
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1925
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1926
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1927
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L1438
L1437:
	.dbline 1928
;  while (i < string_length_parameter){
	.dbline 1929
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+50
	ldd R31,y+51
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+50
	ldd R31,y+51
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1930
; 	   i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 1931
; 	   }
L1438:
	.dbline 1928
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R22
	cpc R1,R23
	brlt L1437
X359:
	.dbline 1932
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1933
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1934
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1935
;  *(Current_Message + 11 + string_length_parameter + 3) = P24_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1936
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1937
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1938
;  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L1449
L1448:
	.dbline 1939
;  while (j < P24_ENTRIES){
	.dbline 1941
;  	  
; 	  WDR();
	wdr
	.dbline 1942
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
	adiw R24,34
	ldd R26,y+52
	ldd R27,y+53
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
	.dbline 1943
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
	adiw R24,34
	ldd R26,y+52
	ldd R27,y+53
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1944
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
	ldd R26,y+52
	ldd R27,y+53
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	adiw R24,1
	std z+0,R24
	.dbline 1945
;  	  i = 0;
	clr R0
	clr R1
	std y+51,R1
	std y+50,R0
	xjmp L1452
L1451:
	.dbline 1946
; 	  while (i < string_length_entries[j]){
	.dbline 1947
;  	   		WDR();
	wdr
	.dbline 1948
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
	adiw R24,18
	ldd R26,y+52
	ldd R27,y+53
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 1949
; 	   		i++;
	ldd R24,y+50
	ldd R25,y+51
	adiw R24,1
	std y+51,R25
	std y+50,R24
	.dbline 1950
; 	   		}
L1452:
	.dbline 1946
	movw R24,R28
	adiw R24,2
	ldd R30,y+52
	ldd R31,y+53
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldd R3,z+1
	ldd R0,y+50
	ldd R1,y+51
	cp R0,R2
	cpc R1,R3
	brge X362
	xjmp L1451
X362:
X360:
	.dbline 1951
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
	.dbline 1952
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1953
; 	  j++;
	ldd R24,y+52
	ldd R25,y+53
	adiw R24,1
	std y+53,R25
	std y+52,R24
	.dbline 1954
;  	  }
L1449:
	.dbline 1939
	ldd R24,y+52
	ldd R25,y+53
	cpi R24,8
	ldi R30,0
	cpc R25,R30
	brge X363
	xjmp L1448
X363:
X361:
	.dbline 1956
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1957
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1959
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1960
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
L1391:
	.dbline 0 ; func end
	adiw R28,54
	xjmp pop_xgsetF0FC
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 34 A[16:8]I
	.dbsym l p_entries 18 A[16:8]pc
	.dbsym l string_length_entries 2 A[16:8]I
	.dbsym r offset 12 I
	.dbsym r running_total 20 I
	.dbsym l j 52 I
	.dbsym l i 50 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22A _MESSAGE_CREATOR_PARAMETER_22A fV
;             p2 -> R20,R21
;             p1 -> R10,R11
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
;           OID2 -> y+12
;           OID1 -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_22A::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1965
; }
; /******************************************************************************/
; #define P22_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_22A(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1966
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1967
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1968
;  __flash char *p1 = "Main AES Input";
	ldi R24,<L1461
	ldi R25,>L1461
	movw R10,R24
	.dbline 1969
;  __flash char *p2 = "Secondary AES Input";
	ldi R20,<L1462
	ldi R21,>L1462
	.dbline 1972
;  __flash char *p;
;  
;  if (OID2 == 2)
	ldd R24,y+12
	cpi R24,2
	brne L1463
X364:
	.dbline 1973
;  	p=p1;
	xjmp L1464
L1463:
	.dbline 1975
;  else
;  	p=p2;
	movw R10,R20
L1464:
	.dbline 1977
;  
;  string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1979
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1980
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R14
	.dbline 1981
;  *(Current_Message + 2) = OID2;
	ldd R0,y+12
	sts _Current_Message+2,R0
	.dbline 1982
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1983
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1984
;  *(Current_Message + 6) = 0;
	sts _Current_Message+6,R2
	.dbline 1985
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1986
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1987
;  *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
	ldi R24,12
	sts _Current_Message+9,R24
	.dbline 1988
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1475
L1474:
	.dbline 1989
;  while (i < string_length){
	.dbline 1990
;  	   *(Current_Message + 11 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1991
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1992
; 	   }
L1475:
	.dbline 1989
	cp R22,R20
	cpc R23,R21
	brlt L1474
X365:
	.dbline 1993
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1994
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1995
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1996
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1998
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1999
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
L1460:
	.dbline 0 ; func end
	adiw R28,2
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r p2 20 pc
	.dbsym r p1 10 pc
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym l OID2 12 c
	.dbsym r OID1 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22_RESPONSE _MESSAGE_CREATOR_PARAMETER_22_RESPONSE fV
;             p4 -> R12,R13
;             p1 -> R20,R21
;             p3 -> R14,R15
;             p2 -> R10,R11
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> y+2
;           data -> y+16
;           OID2 -> y+14
;           OID1 -> R22
	.even
_MESSAGE_CREATOR_PARAMETER_22_RESPONSE::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R22,R16
	sbiw R28,4
	.dbline -1
	.dbline 2003
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data)
; {
	.dbline 2004
;  int string_length, i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 2005
;  __flash char *p1 = "Unlocked <#FF0000>";
	ldi R20,<L1487
	ldi R21,>L1487
	.dbline 2006
;  __flash char *p2 = "Locked - PCM <#00FF00>";
	ldi R24,<L1488
	ldi R25,>L1488
	movw R10,R24
	.dbline 2007
;  __flash char *p3 = "Locked - Dolby AC3 <#00FF00>";
	ldi R24,<L1489
	ldi R25,>L1489
	movw R14,R24
	.dbline 2008
;  __flash char *p4 = "Locked - Dolby E <#00FF00>";
	ldi R24,<L1490
	ldi R25,>L1490
	movw R12,R24
	.dbline 2012
;  __flash char *p;
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2013
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R22
	.dbline 2014
;  *(Current_Message + 2) = OID2;
	ldd R0,y+14
	sts _Current_Message+2,R0
	.dbline 2016
;  
;  if (data == 1){
	ldd R24,y+16
	cpi R24,1
	brne L1493
X366:
	.dbline 2016
	.dbline 2017
;  	p = p2;
	.dbline 2018
; 	}
	xjmp L1494
L1493:
	.dbline 2019
;  else if (data == 2){
	ldd R24,y+16
	cpi R24,2
	brne L1495
X367:
	.dbline 2019
	.dbline 2020
;  	p = p3;
	movw R10,R14
	.dbline 2021
; 	}
	xjmp L1496
L1495:
	.dbline 2022
;  else if (data == 3){
	ldd R24,y+16
	cpi R24,3
	brne L1497
X368:
	.dbline 2022
	.dbline 2023
;  	p = p4;
	movw R10,R12
	.dbline 2024
; 	}
	xjmp L1498
L1497:
	.dbline 2025
;  else{
	.dbline 2026
;  	p = p1;
	movw R10,R20
	.dbline 2027
; 	}
L1498:
L1496:
L1494:
	.dbline 2029
;  
;  string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 2030
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1501
L1500:
	.dbline 2032
;  
;  while (i < string_length){
	.dbline 2033
;  	   *(Current_Message + 4 + i) = *(p+i);
	ldd R30,y+2
	ldd R31,y+3
	add R30,R10
	adc R31,R11
	elpm R2,Z
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	ldd R30,y+2
	ldd R31,y+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2034
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 2035
; 	   }
L1501:
	.dbline 2032
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R20
	cpc R1,R21
	brlt L1500
X369:
	.dbline 2036
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2038
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2039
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
L1486:
	.dbline 0 ; func end
	adiw R28,4
	xcall pop_xgsetF0FC
	adiw R28,2
	ret
	.dbsym r p4 12 pc
	.dbsym r p1 20 pc
	.dbsym r p3 14 pc
	.dbsym r p2 10 pc
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym l i 2 I
	.dbsym l data 16 c
	.dbsym l OID2 14 c
	.dbsym r OID1 22 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2B _MESSAGE_CREATOR_PARAMETER_2B fV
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
_MESSAGE_CREATOR_PARAMETER_2B::
	xcall push_xgsetF0FC
	sbiw R28,30
	.dbline -1
	.dbline 2045
;  
; }
; /*******************************************************************************/
; #define P2B_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_2B(void)
; {
	.dbline 2047
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 2047
	std y+29,R1
	std y+28,R0
	.dbline 2047
	clr R20
	clr R21
	.dbline 2048
;  char version_number = 0;
	clr R14
	.dbline 2049
;  __flash char *p = "Dolby Decoder Status";
	ldi R24,<L1508
	ldi R25,>L1508
	movw R12,R24
	.dbline 2055
;  
;  int string_length_entries[P2B_ENTRIES];
;  int value[P2B_ENTRIES];
;  __flash char *p_entries[P2B_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 2057
;  
;  p_entries[0] = "OK";
	ldi R24,<L1393
	ldi R25,>L1393
	std y+11,R25
	std y+10,R24
	.dbline 2058
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 2059
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 2061
;  
;  p_entries[1] = "Error";
	ldi R24,<L1510
	ldi R25,>L1510
	std y+13,R25
	std y+12,R24
	.dbline 2062
;  value[1] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+21,R25
	std y+20,R24
	.dbline 2063
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 2065
;  
;  p_entries[2] = "Main AES Input Active";
	ldi R24,<L1515
	ldi R25,>L1515
	std y+15,R25
	std y+14,R24
	.dbline 2066
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+23,R25
	std y+22,R24
	.dbline 2067
;  string_length_entries[2] = cstrlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _cstrlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 2069
;  
;  p_entries[3] = "Sec. AES Input Active";
	ldi R24,<L1520
	ldi R25,>L1520
	std y+17,R25
	std y+16,R24
	.dbline 2070
;  value[3] = 0x0300;
	ldi R24,768
	ldi R25,3
	std y+25,R25
	std y+24,R24
	.dbline 2071
;  string_length_entries[3] = cstrlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _cstrlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 2073
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2074
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 2075
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 2076
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 2077
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 2078
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 2079
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 2080
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 2081
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 2082
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 2083
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L1534
L1533:
	.dbline 2084
;  while (i < string_length_parameter){
	.dbline 2085
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+26
	ldd R31,y+27
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+26
	ldd R31,y+27
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2086
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 2087
; 	   }
L1534:
	.dbline 2084
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L1533
X370:
	.dbline 2088
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2089
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 2090
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2091
;  *(Current_Message + 11 + string_length_parameter + 3) = P2B_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 2092
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 2093
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 2094
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L1545
L1544:
	.dbline 2095
;  while (j < P2B_ENTRIES){
	.dbline 2097
;  	  
; 	  WDR();
	wdr
	.dbline 2098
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
	.dbline 2099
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
	.dbline 2100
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
	.dbline 2101
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L1548
L1547:
	.dbline 2102
; 	  while (i < string_length_entries[j]){
	.dbline 2103
;  	   		WDR();
	wdr
	.dbline 2104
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 2105
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 2106
; 	   		}
L1548:
	.dbline 2102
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
	brge X373
	xjmp L1547
X373:
X371:
	.dbline 2107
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
	.dbline 2108
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 2109
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 2110
;  	  }
L1545:
	.dbline 2095
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X374
	xjmp L1544
X374:
X372:
	.dbline 2112
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 2113
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 2115
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2116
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
L1507:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_32 _MESSAGE_CREATOR_PARAMETER_32 fV
; version_number -> R14
;              p -> R12,R13
; string_length_parameter -> R22,R23
;          value -> y+10
;      p_entries -> y+2
; string_length_entries -> R14,R15
;         offset -> R12,R13
;              j -> R10,R11
;  running_total -> R20,R21
;              i -> y+18
;           OID2 -> y+32
;           OID1 -> y+30
	.even
_MESSAGE_CREATOR_PARAMETER_32::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,20
	.dbline -1
	.dbline 2121
; }
; /******************************************************************************/
; #define P32_ENTRIES	4
; void MESSAGE_CREATOR_PARAMETER_32(unsigned char OID1, unsigned char OID2)
; {
	.dbline 2123
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	.dbline 2123
	clr R10
	clr R11
	.dbline 2123
	clr R20
	clr R21
	.dbline 2124
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 2125
;  __flash char *p = "Program Mode";
	ldi R24,<L1557
	ldi R25,>L1557
	movw R12,R24
	.dbline 2131
;  
;  __flash char *p_entries[P32_ENTRIES];
;  int string_length_entries;
;  int value[P32_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 2133
;  
;  p_entries[0] = "Single AES Input (Main AES Input Only)";
	ldi R24,<L1558
	ldi R25,>L1558
	std y+3,R25
	std y+2,R24
	.dbline 2134
;  value[0] = 2;
	ldi R24,2
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 2135
;  p_entries[1] = "Single AES Input w/ SRC (Main AES Input (Dolby)/ Sec. AES Input (SRC Ref))";
	ldi R24,<L1560
	ldi R25,>L1560
	std y+5,R25
	std y+4,R24
	.dbline 2136
;  value[1] = 0;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 2137
;  p_entries[2] = "Dual AES Input (Main AES Input (Dolby)/ Sec. AES Input (PCM))";
	ldi R24,<L1563
	ldi R25,>L1563
	std y+7,R25
	std y+6,R24
	.dbline 2138
;  value[2] = 3;
	ldi R24,3
	ldi R25,0
	std y+15,R25
	std y+14,R24
	.dbline 2139
;  p_entries[3] = "Dual AES Input w/ Auto Swap";
	ldi R24,<L1566
	ldi R25,>L1566
	std y+9,R25
	std y+8,R24
	.dbline 2140
;  value[3] = 1;
	ldi R24,1
	ldi R25,0
	std y+17,R25
	std y+16,R24
	.dbline 2142
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 2143
;  *(Current_Message + 1) = OID1;
	ldd R0,y+30
	sts _Current_Message+1,R0
	.dbline 2144
;  *(Current_Message + 2) = OID2;
	ldd R0,y+32
	sts _Current_Message+2,R0
	.dbline 2145
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 2146
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 2147
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 2148
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 2149
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 2150
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 2151
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 2152
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L1578
L1577:
	.dbline 2153
;  while (i < string_length_parameter){
	.dbline 2154
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+18
	ldd R31,y+19
	add R30,R12
	adc R31,R13
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+18
	ldd R31,y+19
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2155
; 	   i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 2156
; 	   }
L1578:
	.dbline 2153
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R22
	cpc R1,R23
	brlt L1577
X375:
	.dbline 2157
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2158
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2159
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2160
;  *(Current_Message + 11 + string_length_parameter + 3) = P32_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 2161
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 2162
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 2163
;  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L1589
L1588:
	.dbline 2164
;  while (j < P32_ENTRIES){
	.dbline 2165
;  	  string_length_entries = cstrlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	movw R30,R10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _cstrlen
	movw R14,R16
	.dbline 2166
;    	  WDR();
	wdr
	.dbline 2167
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
	.dbline 2168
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
	movw R26,R10
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 2169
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
	.dbline 2170
;  	  i = 0;
	clr R0
	clr R1
	std y+19,R1
	std y+18,R0
	xjmp L1592
L1591:
	.dbline 2171
; 	  while (i < string_length_entries){
	.dbline 2172
;  	   		WDR();
	wdr
	.dbline 2173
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
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
	.dbline 2174
; 	   		i++;
	ldd R24,y+18
	ldd R25,y+19
	adiw R24,1
	std y+19,R25
	std y+18,R24
	.dbline 2175
; 	   		}
L1592:
	.dbline 2171
	ldd R0,y+18
	ldd R1,y+19
	cp R0,R14
	cpc R1,R15
	brlt L1591
X376:
	.dbline 2176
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
	.dbline 2177
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 2178
; 	  j++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 2179
;  	  }
L1589:
	.dbline 2164
	movw R24,R10
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X378
	xjmp L1588
X378:
X377:
	.dbline 2181
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 2182
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 2184
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2185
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
L1556:
	.dbline 0 ; func end
	adiw R28,20
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 14 c
	.dbsym r p 12 pc
	.dbsym r string_length_parameter 22 I
	.dbsym l value 10 A[8:4]I
	.dbsym l p_entries 2 A[8:4]pc
	.dbsym r string_length_entries 14 I
	.dbsym r offset 12 I
	.dbsym r j 10 I
	.dbsym r running_total 20 I
	.dbsym l i 18 I
	.dbsym l OID2 32 c
	.dbsym l OID1 30 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6207A\Software\atmel\V102-N~1\Dashboard.c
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
_Parameter3E::
	.blkb 4
	.dbsym e Parameter3E _Parameter3E S[.1]
_Parameter3D::
	.blkb 4
	.dbsym e Parameter3D _Parameter3D S[.1]
_Parameter3C::
	.blkb 4
	.dbsym e Parameter3C _Parameter3C S[.1]
_Parameter33B::
	.blkb 4
	.dbsym e Parameter33B _Parameter33B S[.1]
_Parameter33A::
	.blkb 4
	.dbsym e Parameter33A _Parameter33A S[.1]
_Parameter32::
	.blkb 4
	.dbsym e Parameter32 _Parameter32 S[.1]
_Parameter31::
	.blkb 4
	.dbsym e Parameter31 _Parameter31 S[.1]
_Parameter23B::
	.blkb 4
	.dbsym e Parameter23B _Parameter23B S[.1]
_Parameter23A::
	.blkb 4
	.dbsym e Parameter23A _Parameter23A S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
_Parameter2B::
	.blkb 4
	.dbsym e Parameter2B _Parameter2B S[.1]
_descriptor_change2::
	.blkb 1
	.dbsym e descriptor_change2 _descriptor_change2 c
_descriptor_change::
	.blkb 1
	.dbsym e descriptor_change _descriptor_change c
_descriptor_change3::
	.blkb 1
	.dbsym e descriptor_change3 _descriptor_change3 c
_menu_change::
	.blkb 1
	.dbsym e menu_change _menu_change c
_Current_Message_Parameter::
	.blkb 4
	.dbsym e Current_Message_Parameter _Current_Message_Parameter S[.1]
_Current_Message::
	.blkb 260
	.dbsym e Current_Message _Current_Message A[260:260]c
_ad_result_lower_dashboard::
	.blkb 1
	.dbsym e ad_result_lower_dashboard _ad_result_lower_dashboard c
_ad_result_upper_dashboard::
	.blkb 1
	.dbsym e ad_result_upper_dashboard _ad_result_upper_dashboard c
_pmain_audio_sel::
	.blkb 1
	.dbsym e pmain_audio_sel _pmain_audio_sel c
_pauto_swap::
	.blkb 1
	.dbsym e pauto_swap _pauto_swap c
_auto_swap::
	.blkb 1
	.dbsym e auto_swap _auto_swap c
_preference_sel::
	.blkb 1
	.dbsym e preference_sel _preference_sel c
_pmode::
	.blkb 1
	.dbsym e pmode _pmode c
	.area lit(rom, con, rel)
L1566:
	.byte 'D,'u,'a,'l,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'w
	.byte 47,32,'A,'u,'t,'o,32,'S,'w,'a,'p,0
L1563:
	.byte 'D,'u,'a,'l,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,40
	.byte 'M,'a,'i,'n,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,40
	.byte 'D,'o,'l,'b,'y,41,47,32,'S,'e,'c,46,32,'A,'E,'S
	.byte 32,'I,'n,'p,'u,'t,32,40,'P,'C,'M,41,41,0
L1560:
	.byte 'S,'i,'n,'g,'l,'e,32,'A,'E,'S,32,'I,'n,'p,'u,'t
	.byte 32,'w,47,32,'S,'R,'C,32,40,'M,'a,'i,'n,32,'A,'E
	.byte 'S,32,'I,'n,'p,'u,'t,32,40,'D,'o,'l,'b,'y,41,47
	.byte 32,'S,'e,'c,46,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32
	.byte 40,'S,'R,'C,32,'R,'e,'f,41,41,0
L1558:
	.byte 'S,'i,'n,'g,'l,'e,32,'A,'E,'S,32,'I,'n,'p,'u,'t
	.byte 32,40,'M,'a,'i,'n,32,'A,'E,'S,32,'I,'n,'p,'u,'t
	.byte 32,'O,'n,'l,'y,41,0
L1557:
	.byte 'P,'r,'o,'g,'r,'a,'m,32,'M,'o,'d,'e,0
L1520:
	.byte 'S,'e,'c,46,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'A
	.byte 'c,'t,'i,'v,'e,0
L1515:
	.byte 'M,'a,'i,'n,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'A
	.byte 'c,'t,'i,'v,'e,0
L1510:
	.byte 'E,'r,'r,'o,'r,0
L1508:
	.byte 'D,'o,'l,'b,'y,32,'D,'e,'c,'o,'d,'e,'r,32,'S,'t
	.byte 'a,'t,'u,'s,0
L1490:
	.byte 'L,'o,'c,'k,'e,'d,32,45,32,'D,'o,'l,'b,'y,32,'E
	.byte 32,60,35,48,48,'F,'F,48,48,62,0
L1489:
	.byte 'L,'o,'c,'k,'e,'d,32,45,32,'D,'o,'l,'b,'y,32,'A
	.byte 'C,51,32,60,35,48,48,'F,'F,48,48,62,0
L1488:
	.byte 'L,'o,'c,'k,'e,'d,32,45,32,'P,'C,'M,32,60,35,48
	.byte 48,'F,'F,48,48,62,0
L1487:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,32,60,35,'F,'F,48,48,48
	.byte 48,62,0
L1462:
	.byte 'S,'e,'c,'o,'n,'d,'a,'r,'y,32,'A,'E,'S,32,'I,'n
	.byte 'p,'u,'t,0
L1461:
	.byte 'M,'a,'i,'n,32,'A,'E,'S,32,'I,'n,'p,'u,'t,0
L1424:
	.byte 'S,'e,'c,'o,'n,'d,'a,'r,'y,32,'A,'E,'S,32,'I,'n
	.byte 'p,'u,'t,32,'i,'s,32,'g,'r,'e,'a,'t,'e,'r,32,'t
	.byte 'h,'a,'n,32,52,56,32,'k,'H,'z,0
L1415:
	.byte 'M,'a,'i,'n,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'i
	.byte 's,32,'n,'o,'t,32,'D,'o,'l,'b,'y,0
L1410:
	.byte 'S,'e,'c,46,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'i
	.byte 's,32,'D,'o,'l,'b,'y,0
L1405:
	.byte 'S,'e,'c,46,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'U
	.byte 'n,'l,'o,'c,'k,'e,'d,0
L1400:
	.byte 'M,'a,'i,'n,32,'A,'E,'S,32,'I,'n,'p,'u,'t,32,'U
	.byte 'n,'l,'o,'c,'k,'e,'d,0
L1395:
	.byte 'N,'o,32,'A,'E,'S,32,'A,'u,'d,'i,'o,32,'L,'o,'c
	.byte 'k,'e,'d,0
L1393:
	.byte 'O,'K,0
L1392:
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
; }
