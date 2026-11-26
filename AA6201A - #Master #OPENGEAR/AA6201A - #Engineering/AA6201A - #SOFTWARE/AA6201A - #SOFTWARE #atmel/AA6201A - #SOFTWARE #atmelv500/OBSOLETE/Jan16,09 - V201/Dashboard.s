	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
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
	.byte 0,0
	.byte 1,3
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.dbsym e Menu2OID_Message _Menu2OID_Message A[10:10]kc
_Menu1OID_Message::
	.byte 0,1
	.byte 0,5
	.byte 4,0
	.byte 3,2
	.byte 3,3
	.byte 3,4
	.byte 3,1
	.dbsym e Menu1OID_Message _Menu1OID_Message A[14:14]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,4
	.byte 4,0
	.byte 3,2
	.byte 3,3
	.byte 3,4
	.dbsym e Menu3OID_Message _Menu3OID_Message A[12:12]kc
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
	.byte 0,14
	.byte 4,0
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 3,2
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,7
	.byte 3,1
	.byte 1,4
	.byte 3,6
	.byte 3,3
	.byte 3,4
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[32:32]kc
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
	.byte 52,49
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[9:9]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.blkb 2
	.area idata
	.byte 50,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,49
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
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
	.byte 7,36
	.byte 'A,'n
	.byte 'a,'l
	.byte 'o,'g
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
	.dbsym e ParamName_Message _ParamName_Message A[40:40]kc
_Parameter21_Message::
	.byte 0,2
	.byte 1,'k
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 12,'C
	.byte 'a,'r
	.byte 'd,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 'W,4
	.byte 0,0
	.byte 3,'O
	.byte 'K,0
	.byte 1,2
	.byte 29,'C
	.byte 'h,'A
	.byte 32,'a
	.byte 'n,'d
	.byte 32,'C
	.byte 'h,'B
	.byte 32,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.byte 2,2
	.byte 21,'C
	.byte 'h,'A
	.byte 32,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.byte 3,2
	.byte 21,'C
	.byte 'h,'B
	.byte 32,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.dbsym e Parameter21_Message _Parameter21_Message A[112:112]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
	.area lit(rom, con, rel)
_Parameter22_Message::
	.byte 0,2
	.byte 2,'F
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 10,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'C
	.byte 'H,'A
	.byte 0,10
	.byte 51,3
	.byte 0,2
	.byte 17,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.byte 1,0
	.byte 15,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.byte 2,0
	.byte 9,'N
	.byte 'o,'t
	.byte 32,'U
	.byte 's,'e
	.byte 'd,0
	.dbsym e Parameter22_Message _Parameter22_Message A[74:74]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e audio1 _audio1 c
_paudio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e paudio1 _paudio1 c
	.area lit(rom, con, rel)
_Parameter23_Message::
	.byte 0,2
	.byte 3,'F
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 10,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'C
	.byte 'H,'B
	.byte 0,10
	.byte 51,3
	.byte 0,2
	.byte 17,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.byte 1,0
	.byte 15,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'e
	.byte 'd,0
	.byte 2,0
	.byte 9,'N
	.byte 'o,'t
	.byte 32,'U
	.byte 's,'e
	.byte 'd,0
	.dbsym e Parameter23_Message _Parameter23_Message A[74:74]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e audio2 _audio2 c
_paudio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e paudio2 _paudio2 c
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
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e save_settings _save_settings c
	.area lit(rom, con, rel)
_Parameter32_Message::
	.byte 0,3
	.byte 2,'c
	.byte 2,2
	.byte 2,1
	.byte 0,7
	.byte 5,'M
	.byte 'o,'d
	.byte 'e,0
	.byte 2,96
	.byte 3,0
	.byte 0,21
	.byte 'S,'t
	.byte 'e,'r
	.byte 'e,'o
	.byte 32,'D
	.byte 'A,32
	.byte 40,'D
	.byte 'u,'a
	.byte 'l,32
	.byte 49,'x
	.byte 52,41
	.byte 0,0
	.byte 1,23
	.byte 'M,'o
	.byte 'n,'o
	.byte 32,'M
	.byte 'i,'x
	.byte 32,40
	.byte 40,'C
	.byte 'h,'A
	.byte 43,'C
	.byte 'h,'B
	.byte 41,47
	.byte 50,41
	.byte 0,0
	.byte 2,20
	.byte 'M,'o
	.byte 'n,'o
	.byte 32,'D
	.byte 'A,32
	.byte 40,'C
	.byte 'h,'A
	.byte 32,45
	.byte 32,49
	.byte 'x,56
	.byte 41,0
	.byte 0,3
	.byte 19,'M
	.byte 'o,'n
	.byte 'o,32
	.byte 'D,'A
	.byte 32,40
	.byte 'C,'h
	.byte 'B,32
	.byte 'O,'n
	.byte 'l,'y
	.byte 41,0
	.dbsym e Parameter32_Message _Parameter32_Message A[114:114]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e mode _mode c
_pmode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e pmode _pmode c
	.area lit(rom, con, rel)
_Parameter33_Message::
	.byte 0,3
	.byte 3,147
	.byte 2,2
	.byte 2,1
	.byte 0,7
	.byte 32,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'i
	.byte 'o,'n
	.byte 32,'T
	.byte 'i,'m
	.byte 'e,32
	.byte 'I,'n
	.byte 't,'e
	.byte 'r,'v
	.byte 'a,'l
	.byte 0,2
	.byte 'j,10
	.byte 0,0
	.byte 4,'O
	.byte 'f,'f
	.byte 0,0
	.byte 1,7
	.byte 53,32
	.byte 'S,'e
	.byte 'c,'s
	.byte 0,0
	.byte 2,8
	.byte 49,48
	.byte 32,'S
	.byte 'e,'c
	.byte 's,0
	.byte 0,3
	.byte 8,49
	.byte 53,32
	.byte 'S,'e
	.byte 'c,'s
	.byte 0,0
	.byte 4,8
	.byte 50,48
	.byte 32,'S
	.byte 'e,'c
	.byte 's,0
	.byte 0,5
	.byte 8,50
	.byte 53,32
	.byte 'S,'e
	.byte 'c,'s
	.byte 0,0
	.byte 6,8
	.byte 51,48
	.byte 32,'S
	.byte 'e,'c
	.byte 's,0
	.byte 0,7
	.byte 8,51
	.byte 53,32
	.byte 'S,'e
	.byte 'c,'s
	.byte 0,0
	.byte 8,8
	.byte 52,48
	.byte 32,'S
	.byte 'e,'c
	.byte 's,0
	.byte 0,9
	.byte 8,52
	.byte 53,32
	.byte 'S,'e
	.byte 'c,'s
	.byte 0
	.dbsym e Parameter33_Message _Parameter33_Message A[151:151]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_silence_detection_time_interval::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e silence_detection_time_interval _silence_detection_time_interval c
_psilence_detection_time_interval::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e psilence_detection_time_interval _psilence_detection_time_interval c
	.area lit(rom, con, rel)
_Parameter34_Message::
	.byte 0,3
	.byte 4,'i
	.byte 2,2
	.byte 2,1
	.byte 0,7
	.byte 34,'S
	.byte 'i,'l
	.byte 'e,'n
	.byte 'c,'e
	.byte 32,'D
	.byte 'e,'t
	.byte 'e,'c
	.byte 't,'i
	.byte 'o,'n
	.byte 32,'T
	.byte 'h,'r
	.byte 'e,'s
	.byte 'h,'o
	.byte 'l,'d
	.byte 32,40
	.byte 'd,'B
	.byte 'u,41
	.byte 0,2
	.byte 50,7
	.byte 0,0
	.byte 4,45
	.byte 50,48
	.byte 0,0
	.byte 1,4
	.byte 45,50
	.byte 53,0
	.byte 0,2
	.byte 4,45
	.byte 51,48
	.byte 0,0
	.byte 3,4
	.byte 45,51
	.byte 53,0
	.byte 0,4
	.byte 4,45
	.byte 52,48
	.byte 0,0
	.byte 5,4
	.byte 45,52
	.byte 53,0
	.byte 0,6
	.byte 4,45
	.byte 53,48
	.byte 0
	.dbsym e Parameter34_Message _Parameter34_Message A[97:97]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
_silence_detection_threshold::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e silence_detection_threshold _silence_detection_threshold c
_psilence_detection_threshold::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbsym e psilence_detection_threshold _psilence_detection_threshold c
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
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbfunc e DATA_SETUP _DATA_SETUP fV
;           temp -> R20
	.even
_DATA_SETUP::
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 226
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
; unsigned char smpte_alarm_enabled = NO;
; 
; void MESSAGE_CREATOR_PARAMETER_40(void);
; void MESSAGE_CREATOR_PARAMETER_34(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_21(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2);
; 
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; const char Menu2OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 0x02, 0x02, 2,3}; 
; #ifdef DEBUG
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 5, 0x03, 0x02, 3,3, 3,4, 3,1, 3,6}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 0x02, 3,3, 3,4, 3,6}; 
; #endif
; #ifndef DEBUG
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 0x02, 3,3, 3,4, 3,1}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 4,0, 0x03, 0x02, 3,3, 3,4 }; 
; #endif
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 14, 4,0, 0x02, 0x01, 2,2,
; 	 					    2,3, 0x03, 0x02, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B, 
; 							0x01, 0x07, 3,1, 0x01, 0x04, 3,6, 3,3, 3,4}; 
; #ifdef WARD_BECK
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chA, chA, NO6, NO2, NO0, NO1, chA, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04}; 
; #endif
; #ifdef COBALT
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, chi, chg, chi, cht, cha, chl, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 5, NO9, NO2, NO4, NO1, NULL};
; #endif
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 11, chA, chD, chA, DASH, NO8, NO4, NO0, NO1, DASH, chC, NULL};
; #endif
; 
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO2, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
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
; const char ParamName_Message[] = {0x00, 0x01, 0x07, 36, 
; 	 					 chA, chn, cha, chl, cho, chg, SPACE, 
; 						 chA, chu, chd, chi, cho, SPACE,
; 						 chD, chi, chs, cht, chr, chi, chb, chu, cht, chi, cho, chn, SPACE,
; 						 chA, chm, chp, chl, chi, chf, chi, che, chr, NULL};
; 
; 
; // CARD STATUS
; const char Parameter21_Message[] = {0x00, 2, 1, 107, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 87, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 29, chC, chh, chA, SPACE, cha, chn, chd, SPACE, chC, chh, chB, SPACE, chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
; 							0x02, 0x02, 21, chC, chh, chA, SPACE, chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							0x03, 0x02, 21, chC, chh, chB, SPACE, chS, chi, chl, che, chn, chc, che, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
; 							};
; 
; unsigned char signal_status_change = YES;
; 							
; // AES1 INPUT
; const char Parameter22_Message[] = {0x00, 2, 2, 70, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chI, chn ,chp, chu, cht, SPACE, chC, chH, chA, NULL, 
; 							ALARM_TABLE, 51, 3, 
; 							0x00, 0x02, 17, chS, chi, chl, che, chn, chc, che, SPACE, chD, che ,cht, che, chc, cht, che, chd, NULL, 
; 							0x01, 0x00, 15, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
; 							0x02, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL};
; 
; unsigned char audio1 = NO;
; unsigned char paudio1 = NO;
; 
; // AES1 INPUT
; const char Parameter23_Message[] = {0x00, 2, 3, 70, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chI, chn ,chp, chu, cht, SPACE, chC, chH, chB, NULL, 
; 							ALARM_TABLE, 51, 3, 
; 							0x00, 0x02, 17, chS, chi, chl, che, chn, chc, che, SPACE, chD, che ,cht, che, chc, cht, che, chd, NULL, 
; 							0x01, 0x00, 15, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
; 							0x02, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL};
; 
; unsigned char audio2 = NO;
; unsigned char paudio2 = NO;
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
; // MODE 
; const char Parameter32_Message[] = {0x00, 3, 2, 99, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chM, cho, chd, che, NULL, 
; 							CHOICE_CONSTRAINT, 96, 3, 
; 							0x00, 0x00, 21, chS, cht, che, chr, che, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chD, chu, cha, chl, SPACE, NO1, chx, NO4, CLOSED_BRACKET, NULL,
; 							0x00, 0x01, 23, chM, cho, chn, cho, SPACE, chM, chi, chx, SPACE, OPEN_BRACKET, OPEN_BRACKET, chC, chh, chA, PLUS, chC, chh, chB, CLOSED_BRACKET, F_SLASH, NO2, CLOSED_BRACKET, NULL,
; 							0x00, 0x02, 20, chM, cho, chn, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chC, chh, chA, SPACE, DASH, SPACE, NO1, chx, NO8, CLOSED_BRACKET, NULL,
; 							0x00, 0x03, 19, chM, cho, chn, cho, SPACE, chD, chA, SPACE, OPEN_BRACKET, chC, chh, chB, SPACE, chO, chn, chl, chy, CLOSED_BRACKET, NULL,
; 							}; 
; 							
; unsigned char mode = STEREO;
; unsigned char pmode = STEREO;
; 
; // SILENCE DETECTION TIME 
; const char Parameter33_Message[] = {0x00, 3, 3, 147, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 32, 
; 							chS, chi, chl, che, chn, chc, che, SPACE, 
; 							chD, che, cht, che, chc, cht, chi, cho, chn, SPACE, chT, chi, chm, che, SPACE,
; 							chI, chn, cht, che, chr, chv, cha, chl, NULL, 
; 							CHOICE_CONSTRAINT, 106, 10, 
; 							0x00, 0x00, 4, chO, chf, chf, NULL,
; 							0x00, 0x01, 7, NO5, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x02, 8, NO1, NO0, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x03, 8, NO1, NO5, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x04, 8, NO2, NO0, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x05, 8, NO2, NO5, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x06, 8, NO3, NO0, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x07, 8, NO3, NO5, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x08, 8, NO4, NO0, SPACE, chS, che, chc, chs, NULL,
; 							0x00, 0x09, 8, NO4, NO5, SPACE, chS, che, chc, chs, NULL,
; 							};
; 
; unsigned char silence_detection_time_interval = OFF;
; unsigned char psilence_detection_time_interval = OFF;
; 
; // SILENCE DETECTION LEVEL 
; const char Parameter34_Message[] = {0x00, 3, 4, 105, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 34, 
; 							chS, chi, chl, che, chn, chc, che, SPACE, 
; 							chD, che, cht, che, chc, cht, chi, cho, chn, SPACE, 
; 							chT, chh, chr, che, chs, chh, cho, chl, chd, SPACE,
; 							OPEN_BRACKET, chd, chB, chu, CLOSED_BRACKET, NULL, 
; 							CHOICE_CONSTRAINT, 50, 7, //50 was 64 /  7 was 9
; 							0x00, 0x00, 4, DASH, NO2, NO0, NULL,
; 							0x00, 0x01, 4, DASH, NO2, NO5, NULL,
; 							0x00, 0x02, 4, DASH, NO3, NO0, NULL,
; 							0x00, 0x03, 4, DASH, NO3, NO5, NULL,
; 							0x00, 0x04, 4, DASH, NO4, NO0, NULL,
; 							0x00, 0x05, 4, DASH, NO4, NO5, NULL,
; 							0x00, 0x06, 4, DASH, NO5, NO0, NULL,
; 						//dsb nov17	
; 							//0x00, 0x07, 4, DASH, NO5, NO5, NULL,
; 							//0x00, 0x08, 4, DASH, NO5, NO0, NULL,
; 							};
; 
; unsigned char silence_detection_threshold = 4;
; unsigned char psilence_detection_threshold = 4;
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
; const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};
; 
; unsigned char ad_result_upper_dashboard, ad_result_lower_dashboard;
; 	
; MultiFrameMessage Parameter21, Parameter22, Parameter32, Parameter23, Parameter31, Parameter36;
; MultiFrameMessage Parameter33, Parameter34, ParamOIDS;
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
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 229
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 230
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 231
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
	.dbline 233
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 234
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 235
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
	.dbline 237
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 238
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 239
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
	.dbline 241
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 242
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 243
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
	.dbline 245
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 246
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 247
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
	.dbline 249
; 
;    temp = sizeof(Menu0OID_Message);
	.dbline 250
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 251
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
	.dbline 253
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,14
	.dbline 254
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 255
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
	.dbline 257
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,10
	.dbline 258
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 259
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
	.dbline 261
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,12
	.dbline 262
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 263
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
	.dbline 265
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,32
	.dbline 266
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 267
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
	.dbline 269
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,112
	.dbline 270
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 271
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
	.dbline 273
;    
;    temp = sizeof(Parameter22_Message);
	ldi R20,74
	.dbline 274
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 275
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
	.dbline 277
;    
;    temp = sizeof(Parameter32_Message);
	ldi R20,114
	.dbline 278
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 279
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
	.dbline 281
;    
;    temp = sizeof(Parameter23_Message);
	ldi R20,74
	.dbline 282
;    Parameter23.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23+1,R3
	sts _Parameter23,R2
	.dbline 283
;    Parameter23.CRC = getMessageCrc(Parameter23_Message, Parameter23.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter23
	lds R19,_Parameter23+1
	ldi R16,<_Parameter23_Message
	ldi R17,>_Parameter23_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter23+2+1,R11
	sts _Parameter23+2,R10
	.dbline 285
;   
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 286
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 287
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
	.dbline 289
;    
;    temp = sizeof(Parameter33_Message);
	ldi R20,151
	.dbline 290
;    Parameter33.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33+1,R3
	sts _Parameter33,R2
	.dbline 291
;    Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter33
	lds R19,_Parameter33+1
	ldi R16,<_Parameter33_Message
	ldi R17,>_Parameter33_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter33+2+1,R11
	sts _Parameter33+2,R10
	.dbline 293
;    
;    temp = sizeof(Parameter34_Message);
	ldi R20,97
	.dbline 294
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 295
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
	.dbline 297
;   
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 298
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 299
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
	.dbline 301
;   
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 302
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 303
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
	.dbline 305
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 306
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 307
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
	.dbline 309
;    
;    WDR();
	wdr
	.dbline 311
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 312
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 313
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
	.dbline 315
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 316
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 317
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
	.dbline 319
;    
;    WDR();
	wdr
	.dbline 321
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,40
	.dbline 322
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 323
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
	.dbline 325
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 326
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 327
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
	.dbline 329
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 330
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 331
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
	.dbline 333
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,9
	.dbline 334
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 335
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
	.dbline 337
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,19
	.dbline 338
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 339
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
	.dbline 341
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 342
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 343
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
	.dbline 348
;   	   
; }
; /*************************************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 349
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X8
	xjmp L33
X8:
X0:
	.dbline 349
	.dbline 350
;  	if (audio1 != paudio1){
	lds R2,_paudio1
	lds R3,_audio1
	cp R3,R2
	breq L35
X1:
	.dbline 350
	.dbline 351
;  	   parameter_refresh = AUDIO1;
	clr R2
	sts _parameter_refresh,R2
	.dbline 352
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 353
; 	   paudio1 = audio1;
	mov R2,R3
	sts _paudio1,R2
	.dbline 354
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 355
; 	   }
	xjmp L36
L35:
	.dbline 356
;  	else if (mode != pmode){
	lds R2,_pmode
	lds R3,_mode
	cp R3,R2
	breq L37
X2:
	.dbline 356
	.dbline 357
;  	   parameter_refresh = MODE;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 358
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 359
; 	   pmode = mode;
	mov R2,R3
	sts _pmode,R2
	.dbline 360
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 361
; 	   }
	xjmp L38
L37:
	.dbline 362
; 	else if (audio2 != paudio2){
	lds R2,_paudio2
	lds R3,_audio2
	cp R3,R2
	breq L39
X3:
	.dbline 362
	.dbline 363
;  	   parameter_refresh = AUDIO2;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 364
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 365
; 	   paudio2 = audio2;
	mov R2,R3
	sts _paudio2,R2
	.dbline 366
; 	   }
	xjmp L40
L39:
	.dbline 367
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L41
X4:
	.dbline 367
	.dbline 368
; 	   parameter_refresh = SIGNAL_STATUS;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 369
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 370
; 	   signal_status_change = NO;
	clr R2
	sts _signal_status_change,R2
	.dbline 371
; 	   }
	xjmp L42
L41:
	.dbline 372
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L43
X5:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L43
X6:
	.dbline 372
	.dbline 373
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,3
	brne L45
X7:
	.dbline 374
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L46
L45:
	.dbline 376
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L46:
	.dbline 377
; 	   }
L43:
L42:
L40:
L38:
L36:
	.dbline 378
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
	st -y,R20
	.dbline -1
	.dbline 383
; }
;  
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 384
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X40
	xjmp L48
X40:
X9:
	.dbline 384
	.dbline 385
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 386
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L50
X10:
	lds R2,_start_parameter_dump
	tst R2
	brne L50
X11:
	.dbline 386
	.dbline 388
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 389
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 391
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 392
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 393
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
	.dbline 395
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
	.dbline 398
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 399
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 400
; 	   	  }
	xjmp L49
L50:
	.dbline 401
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X41
	xjmp L53
X41:
X12:
	.dbline 401
	.dbline 404
; //    		COM_ACTIVITY_LED_ON;
; 			//COM_ERROR_LED_OFF;
; 			destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 405
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 407
; 			
; 			if (parameter_refresh == AUDIO1){ 
	lds R2,_parameter_refresh
	tst R2
	breq X42
	xjmp L55
X42:
X13:
	.dbline 407
	.dbline 408
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 409
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 410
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
	.dbline 412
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
	.dbline 413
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
	.dbline 415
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
	.dbline 417
; 		 	   // value
; 		 	   if (mode == MONO_CHB){
	lds R24,_mode
	cpi R24,3
	brne L64
X14:
	.dbline 417
	.dbline 418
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
	.dbline 419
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
	.dbline 420
; 			   	  }
	xjmp L56
L64:
	.dbline 421
; 			   else if (audio1 != NO_LOCK){  // AES1
	lds R2,_audio1
	tst R2
	breq L70
X15:
	.dbline 421
	.dbline 422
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
	.dbline 423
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
	.dbline 424
; 			   	  }
	xjmp L56
L70:
	.dbline 425
; 			   else{
	.dbline 426
; 			   	  audio1= NO;
	clr R2
	sts _audio1,R2
	.dbline 427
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
	.dbline 428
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
	.dbline 429
; 			   	  }
	.dbline 430
; 			   }
	xjmp L56
L55:
	.dbline 431
; 			else if (parameter_refresh == MODE){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X43
	xjmp L80
X43:
X16:
	.dbline 431
	.dbline 432
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 433
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 434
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
	.dbline 436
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
	.dbline 437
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
	.dbline 439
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
	.dbline 441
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
	.dbline 442
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = mode;  // DISABLED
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
	.dbline 443
; 			   }
L80:
L56:
	.dbline 444
; 			if (parameter_refresh == AUDIO2){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X44
	xjmp L93
X44:
X17:
	.dbline 444
	.dbline 445
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 447
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 448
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
	.dbline 450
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
	.dbline 451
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
	.dbline 453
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
	.dbline 455
; 		 	   // value
; 		 	   if (mode == MONO_CHA){
	lds R24,_mode
	cpi R24,2
	brne L102
X18:
	.dbline 455
	.dbline 456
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
	.dbline 457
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
	.dbline 458
; 			   	  }
	xjmp L94
L102:
	.dbline 459
; 			   else if (audio2 == YES){
	lds R24,_audio2
	cpi R24,1
	brne L108
X19:
	.dbline 459
	.dbline 460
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
	.dbline 461
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // ENABLED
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
	.dbline 462
; 			   	  }
	xjmp L94
L108:
	.dbline 463
; 			   else{
	.dbline 464
; 			      audio2 = NO;
	clr R2
	sts _audio2,R2
	.dbline 465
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
	.dbline 466
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DISABLED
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
	.dbline 467
; 			   	  }
	.dbline 468
; 			   }
	xjmp L94
L93:
	.dbline 470
; 			
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R24,_parameter_refresh
	cpi R24,3
	breq X45
	xjmp L118
X45:
X20:
	.dbline 470
	.dbline 471
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 472
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 473
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 474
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
	.dbline 476
; 		 		 // OID for which the value will be provided
; 		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 2; //0x02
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
	.dbline 477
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
	.dbline 479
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
	.dbline 481
; 		 		 // value
; 				 if (((audio1 == NO_LOCK) && (audio2 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO) || (mode == STEREO))) && (smpte_alarm_enabled)){  
	lds R2,_audio1
	tst R2
	brne L127
X21:
	lds R2,_audio2
	tst R2
	brne L127
X22:
	lds R2,_silence_detection_time_interval
	tst R2
	breq L127
X23:
	lds R2,_mode
	mov R24,R2
	cpi R24,1
	breq L129
X24:
	tst R24
	brne L127
X25:
L129:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L127
X26:
	.dbline 481
	.dbline 482
; 			 	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 483
; 			 	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 & aes2 no lock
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
	.dbline 484
; 			 	 	}
	xjmp L128
L127:
	.dbline 485
; 				 else if (((audio1 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO_CHA) || (mode == MONO) || (mode == STEREO))) && (smpte_alarm_enabled)){  
	lds R2,_audio1
	tst R2
	brne L134
X27:
	lds R2,_silence_detection_time_interval
	tst R2
	breq L134
X28:
	lds R2,_mode
	mov R24,R2
	cpi R24,2
	breq L137
X29:
	cpi R24,1
	breq L137
X30:
	tst R24
	brne L134
X31:
L137:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L134
X32:
	.dbline 485
	.dbline 486
; 			 	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 487
; 			 	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 488
; 			 	 	}
	xjmp L135
L134:
	.dbline 489
; 				 else if (((audio2 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO_CHB) || (mode == MONO) || (mode == STEREO))) && (smpte_alarm_enabled)){  
	lds R2,_audio2
	tst R2
	brne L142
X33:
	lds R2,_silence_detection_time_interval
	tst R2
	breq L142
X34:
	lds R20,_mode
	cpi R20,3
	breq L145
X35:
	cpi R20,1
	breq L145
X36:
	tst R20
	brne L142
X37:
L145:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L142
X38:
	.dbline 489
	.dbline 490
; 			 	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 491
; 			 	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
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
	.dbline 492
; 			 	 	}
	xjmp L143
L142:
	.dbline 493
; 				 else{
	.dbline 494
; 			        MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 495
; 			 	 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
	.dbline 496
; 			 	 	}
L143:
L135:
L128:
	.dbline 497
; 				 }
L118:
L94:
	.dbline 499
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 500
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 502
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
	.dbline 505
; 			//start_parameter_dump = YES;
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 506
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 507
; 	   		}
	xjmp L49
L53:
	.dbline 508
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L49
X39:
	.dbline 508
	.dbline 509
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 511
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 512
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 514
; 	   
; 			}
	.dbline 516
; 	   
; 	}
	xjmp L49
L48:
	.dbline 517
;  else{
	.dbline 518
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 520
; //	 COM_ACTIVITY_LED_OFF;
; 	 }
L49:
	.dbline -2
L47:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L862:
	.word `L853
	.word `L157
	.word `L160
	.word `L166
	.word `L174
	.word `L157
	.word `L280
	.word `L545
	.word `L157
	.word `L157
	.word `L157
	.word `L157
	.word `L157
	.word `L777
	.word `L787
	.word `L811
	.word `L831
	.word `L157
	.word `L157
	.word `L855
	.word `L857
	.word `L859
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 524
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 525
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 526
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X173
	xjmp L157
X173:
X46:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X174
	xjmp L157
X174:
X47:
	ldi R24,<L862
	ldi R25,>L862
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
X48:
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
	.dbline 526
L160:
	.dbline 528
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 530
; 		 //initial_start = YES; 		   // TRAP RESTART has been acknowledged
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 531
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 532
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 535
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
	.dbline 537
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
	.dbline 538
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
	.dbline 541
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L158
L166:
	.dbline 543
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 545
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
	brne L167
X49:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L167
X50:
	.dbline 545
	.dbline 546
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
	.dbline 547
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 548
; 			}
	xjmp L158
L167:
	.dbline 549
; 		 else{
	.dbline 551
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 552
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 554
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
	.dbline 555
; 		 	 }
	.dbline 556
; 		 break;
	xjmp L158
L174:
	.dbline 558
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 559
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
	breq X175
	xjmp L175
X175:
X51:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L175
X52:
	.dbline 559
	.dbline 560
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L181
X53:
	.dbline 560
	.dbline 561
; 			  	 MESSAGE_CREATOR_PARAMETER_21(2,1);
	ldi R18,1
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 562
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 563
; 				 }
L181:
	.dbline 565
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
	.dbline 566
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 568
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X176
	xjmp L158
X176:
X54:
	.dbline 569
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 570
; 		 	}
	xjmp L158
L175:
	.dbline 571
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
	breq X177
	xjmp L185
X177:
X55:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L185
X56:
	.dbline 571
	.dbline 572
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L191
X57:
	.dbline 572
	.dbline 573
; 			  	 MESSAGE_CREATOR_PARAMETER_22(2,2);
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 574
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 575
; 				 }
L191:
	.dbline 577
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
	.dbline 578
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 580
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X178
	xjmp L158
X178:
X58:
	.dbline 581
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 582
; 		 	}
	xjmp L158
L185:
	.dbline 583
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
	brne L195
X59:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L195
X60:
	.dbline 583
	.dbline 584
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
	.dbline 585
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 586
; 		 	}
	xjmp L158
L195:
	.dbline 587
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
	brne L201
X61:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L201
X62:
	.dbline 587
	.dbline 588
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
	.dbline 589
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 590
; 		 	}
	xjmp L158
L201:
	.dbline 591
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
	brne L207
X63:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L207
X64:
	.dbline 591
	.dbline 592
; 		 	frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter33_Message
	ldi R19,>_Parameter33_Message
	ldi R24,<_Parameter33
	ldi R25,>_Parameter33
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 593
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 594
; 		 	}
	xjmp L158
L207:
	.dbline 595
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
	breq X179
	xjmp L213
X179:
X65:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L213
X66:
	.dbline 595
	.dbline 596
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L219
X67:
	.dbline 596
	.dbline 597
; 			  	 MESSAGE_CREATOR_PARAMETER_34(3,4);
	ldi R18,4
	ldi R16,3
	xcall _MESSAGE_CREATOR_PARAMETER_34
	.dbline 598
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 599
; 				 }
L219:
	.dbline 601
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
	.dbline 602
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 604
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X180
	xjmp L158
X180:
X68:
	.dbline 605
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 606
; 		 	}
	xjmp L158
L213:
	.dbline 607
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
	brne L223
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L223
X70:
	.dbline 607
	.dbline 608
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
	.dbline 609
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 610
; 		 	}
	xjmp L158
L223:
	.dbline 611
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
	breq X181
	xjmp L229
X181:
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L229
X72:
	.dbline 611
	.dbline 612
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L235
X73:
	.dbline 612
	.dbline 613
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 614
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 615
; 				 }
L235:
	.dbline 617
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
	.dbline 618
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 620
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X182
	xjmp L158
X182:
X74:
	.dbline 621
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 622
; 		 	}
	xjmp L158
L229:
	.dbline 623
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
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
	breq X183
	xjmp L239
X183:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L239
X76:
	.dbline 623
	.dbline 624
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L245
X77:
	.dbline 624
	.dbline 625
; 			  	 MESSAGE_CREATOR_PARAMETER_23(2,3);
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 626
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 627
; 				 }
L245:
	.dbline 629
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
	.dbline 630
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 632
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X184
	xjmp L158
X184:
X78:
	.dbline 633
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 634
; 		 	}
	xjmp L158
L239:
	.dbline 635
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
	brne L249
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L249
X80:
	.dbline 635
	.dbline 636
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
	.dbline 637
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 638
; 		 	}
	xjmp L158
L249:
	.dbline 639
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
X81:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L255
X82:
	.dbline 639
	.dbline 640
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
	.dbline 641
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 642
; 		 	}
	xjmp L158
L255:
	.dbline 643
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
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L261
X84:
	.dbline 643
	.dbline 644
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
	.dbline 645
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 646
; 		 	}
	xjmp L158
L261:
	.dbline 647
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
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L267
X86:
	.dbline 647
	.dbline 648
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
	.dbline 649
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 650
; 		 	}
	xjmp L158
L267:
	.dbline 651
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
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L273
X88:
	.dbline 651
	.dbline 652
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
	.dbline 653
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 654
; 		 	}
	xjmp L158
L273:
	.dbline 655
; 		 else{
	.dbline 657
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 658
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 660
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
	.dbline 661
; 		 	 }
	.dbline 662
; 		 break;
	xjmp L158
L280:
	.dbline 664
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 665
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
	breq X185
	xjmp L281
X185:
X89:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X186
	xjmp L281
X186:
X90:
	.dbline 665
	.dbline 666
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 667
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 668
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 670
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
	.dbline 671
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 673
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 675
; 		 	// value
; 		 	if (mode == MONO_CHB){
	lds R24,_mode
	cpi R24,3
	brne L298
X91:
	.dbline 675
	.dbline 676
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
	.dbline 677
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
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
	.dbline 678
; 			   	}
	xjmp L158
L298:
	.dbline 679
; 			else if (audio1 != NO_LOCK){  // AES1
	lds R2,_audio1
	tst R2
	breq L304
X92:
	.dbline 679
	.dbline 680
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
	.dbline 681
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 682
; 			   }
	xjmp L158
L304:
	.dbline 683
; 			else{
	.dbline 684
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
	.dbline 685
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 686
; 			   }
	.dbline 687
; 			}
	xjmp L158
L281:
	.dbline 688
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
	breq X187
	xjmp L314
X187:
X93:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X188
	xjmp L314
X188:
X94:
	.dbline 688
	.dbline 689
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 690
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 691
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 693
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 694
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 696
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
	.dbline 698
; 		 	// value
; 		 	if (((audio1 == NO_LOCK) && (audio2 == NO_LOCK) && (silence_detection_time_interval != 0)) && (smpte_alarm_enabled)){  
	lds R2,_audio1
	tst R2
	brne L331
X95:
	lds R2,_audio2
	tst R2
	brne L331
X96:
	lds R2,_silence_detection_time_interval
	tst R2
	breq L331
X97:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L331
X98:
	.dbline 698
	.dbline 699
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
	.dbline 700
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 & aes2 no lock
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
	.dbline 701
; 			 	}
	xjmp L158
L331:
	.dbline 702
; 			else if (((audio1 == NO_LOCK) && (silence_detection_time_interval != 0) && ((mode == MONO_CHA) || (mode == MONO))) && (smpte_alarm_enabled)){  
	lds R2,_audio1
	tst R2
	brne L337
X99:
	lds R2,_silence_detection_time_interval
	tst R2
	breq L337
X100:
	lds R20,_mode
	cpi R20,2
	breq L339
X101:
	cpi R20,1
	brne L337
X102:
L339:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L337
X103:
	.dbline 702
	.dbline 703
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
	.dbline 704
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 705
; 			 	}
	xjmp L158
L337:
	.dbline 706
; 			else if (((audio2 == NO_LOCK) && (silence_detection_time_interval != 0)  && ((mode == MONO_CHB) || (mode == MONO))) && (smpte_alarm_enabled)){  
	lds R2,_audio2
	tst R2
	brne L344
X104:
	lds R2,_silence_detection_time_interval
	tst R2
	breq L344
X105:
	lds R20,_mode
	cpi R20,3
	breq L346
X106:
	cpi R20,1
	brne L344
X107:
L346:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L344
X108:
	.dbline 706
	.dbline 707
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
	.dbline 708
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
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
	.dbline 709
; 			 	}
	xjmp L158
L344:
	.dbline 710
; 			else{
	.dbline 711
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
	.dbline 712
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
	.dbline 713
; 			 	}
	.dbline 714
; 			}
	xjmp L158
L314:
	.dbline 715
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
	breq X189
	xjmp L355
X189:
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X190
	xjmp L355
X190:
X110:
	.dbline 715
	.dbline 716
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 717
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 718
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 721
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 723
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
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
; 		 	// value
; 		 	if (mode == MONO_CHA){
	lds R24,_mode
	cpi R24,2
	brne L372
X111:
	.dbline 725
	.dbline 726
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
	.dbline 727
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // LOCKED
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
	.dbline 728
; 			   }
	xjmp L158
L372:
	.dbline 729
; 			else if (audio2 == YES){
	lds R24,_audio2
	cpi R24,1
	brne L378
X112:
	.dbline 729
	.dbline 730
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
	.dbline 731
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // ENABLED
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
; 			   }
	xjmp L158
L378:
	.dbline 733
; 			else{
	.dbline 734
; 			   audio2 = NO;
	clr R2
	sts _audio2,R2
	.dbline 735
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
	.dbline 736
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DISABLED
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
	.dbline 737
; 			   }
	.dbline 738
; 			}
	xjmp L158
L355:
	.dbline 739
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
	breq X191
	xjmp L388
X191:
X113:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X192
	xjmp L388
X192:
X114:
	.dbline 739
	.dbline 740
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 741
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 742
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 744
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 745
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 747
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 749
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
	.dbline 750
; 			MOb_buffer[MOB_buffer_free].buffer[5] = mode;  // DISABLED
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
	.dbline 751
; 			}
	xjmp L158
L388:
	.dbline 752
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 3)){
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
	breq X193
	xjmp L409
X193:
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X194
	xjmp L409
X194:
X116:
	.dbline 752
	.dbline 753
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 754
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 755
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 757
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 758
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 760
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 762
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
	.dbline 763
; 			MOb_buffer[MOB_buffer_free].buffer[5] = silence_detection_time_interval;  // DISABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_silence_detection_time_interval
	std z+0,R2
	.dbline 764
; 			}
	xjmp L158
L409:
	.dbline 765
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 4)){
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
	breq X195
	xjmp L430
X195:
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X196
	xjmp L430
X196:
X118:
	.dbline 765
	.dbline 766
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 767
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 768
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 770
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 771
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 773
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 775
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
	.dbline 776
; 			MOb_buffer[MOB_buffer_free].buffer[5] = silence_detection_threshold;  // DISABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_silence_detection_threshold
	std z+0,R2
	.dbline 777
; 			}
	xjmp L158
L430:
	.dbline 778
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
	breq X197
	xjmp L451
X197:
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X198
	xjmp L451
X198:
X120:
	.dbline 778
	.dbline 779
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 780
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 781
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 783
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 784
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 786
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 788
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
	.dbline 789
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
	.dbline 790
; 			}
	xjmp L158
L451:
	.dbline 793
; 		 
; 		 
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
	breq X199
	xjmp L472
X199:
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X200
	xjmp L472
X200:
X122:
	.dbline 793
	.dbline 794
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 795
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 796
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 798
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 799
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 801
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 803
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
	.dbline 804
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
	.dbline 805
; 			}
	xjmp L158
L472:
	.dbline 806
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
	breq X201
	xjmp L493
X201:
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X202
	xjmp L493
X202:
X124:
	.dbline 806
	.dbline 807
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 808
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 809
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 811
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 812
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 814
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 816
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
	.dbline 817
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
	.dbline 818
; 			}
	xjmp L158
L493:
	.dbline 819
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
	brne L514
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L514
X126:
	.dbline 819
	.dbline 820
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
	.dbline 821
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 822
; 		 	  }
	xjmp L158
L514:
	.dbline 824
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
	brne L520
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L520
X128:
	.dbline 824
	.dbline 825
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
	.dbline 826
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 827
; 		 	  }
	xjmp L158
L520:
	.dbline 829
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
	brne L526
X129:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L526
X130:
	.dbline 829
	.dbline 830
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
	.dbline 831
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 832
; 		 	  }
	xjmp L158
L526:
	.dbline 834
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
	brne L532
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L532
X132:
	.dbline 834
	.dbline 835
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
	.dbline 836
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 837
; 		 	  }
	xjmp L158
L532:
	.dbline 838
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
	brne L538
X133:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L538
X134:
	.dbline 838
	.dbline 839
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
	.dbline 840
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 841
; 		 	  }
	xjmp L158
L538:
	.dbline 842
; 		 else{
	.dbline 844
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 845
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 847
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
	.dbline 848
; 		 	 }
	.dbline 849
; 		 break;
	xjmp L158
L545:
	.dbline 851
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 852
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
	breq X203
	xjmp L546
X203:
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X204
	xjmp L546
X204:
X136:
	.dbline 852
	.dbline 853
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 854
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 855
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 857
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 858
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
	.dbline 860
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
	.dbline 862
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
	.dbline 863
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
	.dbline 864
; 			}
	xjmp L158
L546:
	.dbline 865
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
	breq X205
	xjmp L571
X205:
X137:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X206
	xjmp L571
X206:
X138:
	.dbline 865
	.dbline 866
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 867
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 868
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 870
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 871
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 873
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 875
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
	.dbline 876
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
	.dbline 877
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
	.dbline 878
; 			}
	xjmp L158
L571:
	.dbline 879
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
	breq X207
	xjmp L598
X207:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X208
	xjmp L598
X208:
X140:
	.dbline 879
	.dbline 880
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 881
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 882
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 885
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 887
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 889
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
	.dbline 890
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
	.dbline 891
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
	.dbline 892
; 			}
	xjmp L158
L598:
	.dbline 893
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
	breq X209
	xjmp L625
X209:
X141:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X210
	xjmp L625
X210:
X142:
	.dbline 893
	.dbline 894
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 895
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 896
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 898
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 899
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 901
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 903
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
	.dbline 904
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
	.dbline 905
; 			silence_detection_time_interval = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _silence_detection_time_interval,R2
	.dbline 906
; 			}
	xjmp L158
L625:
	.dbline 907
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
	breq X211
	xjmp L652
X211:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X212
	xjmp L652
X212:
X144:
	.dbline 907
	.dbline 908
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 909
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 910
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 912
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 913
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 915
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 917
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
	.dbline 918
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
	.dbline 919
; 			silence_detection_threshold = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _silence_detection_threshold,R2
	.dbline 920
; 			}
	xjmp L158
L652:
	.dbline 921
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
	breq X213
	xjmp L679
X213:
X145:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X214
	xjmp L679
X214:
X146:
	.dbline 921
	.dbline 922
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 923
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 924
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 926
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 927
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 929
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 931
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X215
	xjmp L696
X215:
X147:
	.dbline 931
	.dbline 932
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
	brne L698
X148:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L698
X149:
	.dbline 932
	.dbline 933
; 		 	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 934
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
	.dbline 935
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
	.dbline 936
; 			   }
	xjmp L158
L698:
	.dbline 937
; 			 else{
	.dbline 938
; 			   tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	.dbline 939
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
	.dbline 940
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
	.dbline 941
; 			   }
	.dbline 942
; 			 }
	xjmp L158
L696:
	.dbline 943
; 			else{
	.dbline 944
; 			  if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L712
X150:
	.dbline 944
	.dbline 945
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
	.dbline 946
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
	.dbline 947
; 			   }
	xjmp L158
L712:
	.dbline 948
; 			  else{
	.dbline 949
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 950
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
	.dbline 951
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
	.dbline 952
; 			   }
	.dbline 953
; 			  }
	.dbline 954
; 			}
	xjmp L158
L679:
	.dbline 955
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
	breq X216
	xjmp L722
X216:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X217
	xjmp L722
X217:
X152:
	.dbline 955
	.dbline 956
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 957
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 958
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 960
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 961
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 963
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
	.dbline 965
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = ad_result_upper_dashboard;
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
	.dbline 966
; 			MOb_buffer[MOB_buffer_free].buffer[5] = ad_result_lower_dashboard;  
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
	.dbline 967
; 			}
	xjmp L158
L722:
	.dbline 968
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
	breq X218
	xjmp L743
X218:
X153:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X219
	xjmp L743
X219:
X154:
	.dbline 968
	.dbline 969
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 970
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 971
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 973
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 974
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 976
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 978
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X220
	xjmp L760
X220:
X155:
	.dbline 978
	.dbline 979
; 			 MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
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
	.dbline 980
; 			 MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  // ENABLED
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
	.dbline 981
; 			 mode = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _mode,R2
	.dbline 982
; 			 pmode = mode;
	sts _pmode,R2
	.dbline 983
; 			 }
	xjmp L158
L760:
	.dbline 984
; 			else{
	.dbline 985
; 			 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 			 MOb_buffer[MOB_buffer_free].buffer[5] = mode;  // DISABLED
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
	.dbline 987
; 			 }
	.dbline 988
; 			}
	xjmp L158
L743:
	.dbline 989
; 		 else{
	.dbline 991
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 992
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 994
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
	.dbline 995
; 		 	 }
	.dbline 996
; 		 break;
	xjmp L158
L777:
	.dbline 999
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1000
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
	brne L778
X156:
	.dbline 1000
	.dbline 1001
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
	.dbline 1002
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1003
; 		 	}
	xjmp L158
L778:
	.dbline 1004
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
	brne L782
X157:
	.dbline 1004
	.dbline 1005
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
	.dbline 1006
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1007
; 		 	}
	xjmp L158
L782:
	.dbline 1008
; 		 else{
	.dbline 1010
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1011
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1013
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
	.dbline 1014
; 		 	 }
	.dbline 1015
; 		 break;
	xjmp L158
L787:
	.dbline 1017
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1018
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1019
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1021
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
	brne L788
X158:
	.dbline 1021
	.dbline 1023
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
	.dbline 1025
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
	.dbline 1027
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
	.dbline 1028
; 			}
	xjmp L158
L788:
	.dbline 1029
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
	brne L799
X159:
	.dbline 1029
	.dbline 1031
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
	.dbline 1033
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
	.dbline 1035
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
	.dbline 1036
; 			}
	xjmp L158
L799:
	.dbline 1038
; 		 
; 		 else{
	.dbline 1040
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1041
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1043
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
	.dbline 1044
; 		 	 }
	.dbline 1045
; 		 break;
	xjmp L158
L811:
	.dbline 1047
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1048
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
	brne L812
X160:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L812
X161:
	.dbline 1048
	.dbline 1049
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
	.dbline 1050
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1051
; 		 	}
	xjmp L158
L812:
	.dbline 1052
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
	brne L818
X162:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L818
X163:
	.dbline 1052
	.dbline 1053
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
	.dbline 1054
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1055
; 		 	}
	xjmp L158
L818:
	.dbline 1056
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
	brne L824
X164:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L824
X165:
	.dbline 1056
	.dbline 1057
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
	.dbline 1058
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1059
; 		 	}
	xjmp L158
L824:
	.dbline 1060
; 		 else{
	.dbline 1062
; 		     //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1063
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1065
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
	.dbline 1066
; 		 	 }
	.dbline 1067
; 		 break;
	xjmp L158
L831:
	.dbline 1069
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1070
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
	brne L832
X166:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L832
X167:
	.dbline 1070
	.dbline 1071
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
	.dbline 1072
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1073
; 		 	}
	xjmp L158
L832:
	.dbline 1074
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
	brne L838
X168:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L838
X169:
	.dbline 1074
	.dbline 1075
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
	.dbline 1076
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1077
; 		 	}
	xjmp L158
L838:
	.dbline 1078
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
	breq X221
	xjmp L844
X221:
X170:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X222
	xjmp L844
X222:
X171:
	.dbline 1078
	.dbline 1079
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L850
X172:
	.dbline 1080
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
	xjmp L851
L850:
	.dbline 1082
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
L851:
	.dbline 1083
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1084
; 		 	}
	xjmp L158
L844:
	.dbline 1085
; 		 else{
	.dbline 1087
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1088
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1090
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
	.dbline 1091
; 		 	 }
	.dbline 1092
; 		 break;
	xjmp L158
L853:
	.dbline 1094
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1095
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1096
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1098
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
	.dbline 1099
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1100
; 		 break;
	xjmp L158
L855:
	.dbline 1102
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1104
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1105
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1107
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
	.dbline 1108
; 		 break;
	xjmp L158
L857:
	.dbline 1110
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1112
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1113
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1115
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
	.dbline 1116
; 		 break;
	xjmp L158
L859:
	.dbline 1118
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1120
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1121
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1123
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
	.dbline 1124
; 		 break;
	xjmp L158
L157:
	.dbline 1127
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1129
; 		 //COM_ERROR_LED_ON;
; 	    length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1130
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1132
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
	.dbline 1133
; 		}
L158:
	.dbline -2
L156:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1137
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1139
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 1141
;  
;  WDR();
	wdr
	.dbline 1143
;  
;  SAVE_DATA(11, smpte_alarm_enabled); 
	lds R18,_smpte_alarm_enabled
	ldi R16,11
	xcall _SAVE_DATA
	.dbline 1145
;  
;  WDR();
	wdr
	.dbline 1147
;  
;  SAVE_DATA(12, mode); 
	lds R18,_mode
	ldi R16,12
	xcall _SAVE_DATA
	.dbline 1149
;  
;  WDR();
	wdr
	.dbline 1151
;  
;  SAVE_DATA(13, silence_detection_time_interval); 
	lds R18,_silence_detection_time_interval
	ldi R16,13
	xcall _SAVE_DATA
	.dbline 1153
;  
;  WDR();
	wdr
	.dbline 1155
;  
;  SAVE_DATA(14, silence_detection_threshold); 
	lds R18,_silence_detection_threshold
	ldi R16,14
	xcall _SAVE_DATA
	.dbline 1157
;  
;  WDR();
	wdr
	.dbline -2
L863:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 1162
;  
; }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1163
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L865
X223:
	.dbline 1163
	.dbline 1165
;  	
; 	WDR();
	wdr
	.dbline 1166
; 	smpte_alarm_enabled = EEPROMread(11);
	ldi R16,11
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _smpte_alarm_enabled,R16
	.dbline 1167
;     WDR();
	wdr
	.dbline 1168
; 	mode = EEPROMread(12);
	ldi R16,12
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _mode,R10
	.dbline 1169
;     WDR();
	wdr
	.dbline 1170
; 	silence_detection_time_interval = EEPROMread(13);
	ldi R16,13
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _silence_detection_time_interval,R10
	.dbline 1171
;     WDR();
	wdr
	.dbline 1172
; 	silence_detection_threshold = EEPROMread(14);
	ldi R16,14
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _silence_detection_threshold,R10
	.dbline 1173
;     WDR();
	wdr
	.dbline 1174
; 	}
L865:
	.dbline -2
L864:
	.dbline 0 ; func end
	ld R10,y+
	ret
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
	.dbline 1180
; 
; }
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1182
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1182
	std y+17,R1
	std y+16,R0
	.dbline 1182
	clr R20
	clr R21
	.dbline 1183
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1184
;  char *p = "Notify on Card Fault";
	ldi R24,<L868
	ldi R25,>L868
	movw R12,R24
	.dbline 1190
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1192
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L870
	ldi R25,>L870
	std y+9,R25
	std y+8,R24
	.dbline 1193
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 1194
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	std y+5,R17
	std y+4,R16
	.dbline 1196
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L874
	ldi R25,>L874
	std y+7,R25
	std y+6,R24
	.dbline 1197
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 1198
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1201
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1202
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1203
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1204
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1205
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1206
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1207
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1208
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1209
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1210
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1211
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L885
L884:
	.dbline 1212
;  while (i < string_length_parameter){
	.dbline 1213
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
	.dbline 1214
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1215
; 	   }
L885:
	.dbline 1212
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L884
X224:
	.dbline 1216
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1217
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1218
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1219
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1220
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1221
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1222
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L896
L895:
	.dbline 1223
;  while (j < P40_ENTRIES){
	.dbline 1225
;  	  
; 	  WDR();
	wdr
	.dbline 1226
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
	.dbline 1227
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
	.dbline 1228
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
	.dbline 1229
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L899
L898:
	.dbline 1230
; 	  while (i < string_length_entries[j]){
	.dbline 1231
;  	   		WDR();
	wdr
	.dbline 1232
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
	.dbline 1233
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1234
; 	   		}
L899:
	.dbline 1230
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
	brge X227
	xjmp L898
X227:
X225:
	.dbline 1235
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
	.dbline 1236
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1237
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1238
;  	  }
L896:
	.dbline 1223
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X228
	xjmp L895
X228:
X226:
	.dbline 1240
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1241
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1243
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1244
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
L867:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_34 _MESSAGE_CREATOR_PARAMETER_34 fV
; version_number -> R12
;              p -> R10,R11
;        choices -> R14
; string_length_parameter -> R22,R23
;          value -> y+18
;      p_entries -> y+2
; string_length_entries -> R10,R11
;         offset -> R12,R13
;              j -> y+36
;  running_total -> R20,R21
;              i -> y+34
;           OID2 -> y+50
;           OID1 -> y+48
	.even
_MESSAGE_CREATOR_PARAMETER_34::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,38
	.dbline -1
	.dbline 1249
; }
; /******************************************************************************/
; #define P34_ENTRIES	8
; void MESSAGE_CREATOR_PARAMETER_34(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1251
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	.dbline 1251
	std y+37,R1
	std y+36,R0
	.dbline 1251
	clr R20
	clr R21
	.dbline 1252
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1253
;  char choices = 6;
	ldi R24,6
	mov R14,R24
	.dbline 1254
;  char *p = "Silence Detection Threshold (dBu)";
	ldi R24,<L908
	ldi R25,>L908
	movw R10,R24
	.dbline 1260
;  
;  char *p_entries[P34_ENTRIES];
;  int string_length_entries;
;  int value[P34_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1262
;  
;  p_entries[0] = "-20";
	ldi R24,<L909
	ldi R25,>L909
	std y+3,R25
	std y+2,R24
	.dbline 1263
;  value[0] = 0;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 1265
;  
;  p_entries[1] = "-25";
	ldi R24,<L911
	ldi R25,>L911
	std y+5,R25
	std y+4,R24
	.dbline 1266
;  value[1] = 1;
	ldi R24,1
	ldi R25,0
	std y+21,R25
	std y+20,R24
	.dbline 1268
;  
;  p_entries[2] = "-30";
	ldi R24,<L914
	ldi R25,>L914
	std y+7,R25
	std y+6,R24
	.dbline 1269
;  value[2] = 2;
	ldi R24,2
	ldi R25,0
	std y+23,R25
	std y+22,R24
	.dbline 1271
;  
;  p_entries[3] = "-35";
	ldi R24,<L917
	ldi R25,>L917
	std y+9,R25
	std y+8,R24
	.dbline 1272
;  value[3] = 3;
	ldi R24,3
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 1274
;  
;  p_entries[4] = "-40";
	ldi R24,<L920
	ldi R25,>L920
	std y+11,R25
	std y+10,R24
	.dbline 1275
;  value[4] = 4;
	ldi R24,4
	ldi R25,0
	std y+27,R25
	std y+26,R24
	.dbline 1277
;  
;  p_entries[5] = "-45";
	ldi R24,<L923
	ldi R25,>L923
	std y+13,R25
	std y+12,R24
	.dbline 1278
;  value[5] = 5;
	ldi R24,5
	ldi R25,0
	std y+29,R25
	std y+28,R24
	.dbline 1280
;  
;  p_entries[6] = "-50";
	ldi R24,<L926
	ldi R25,>L926
	std y+15,R25
	std y+14,R24
	.dbline 1281
;  value[6] = 6;
	ldi R24,6
	ldi R25,0
	std y+31,R25
	std y+30,R24
	.dbline 1283
;  
;  p_entries[7] = "-55";
	ldi R24,<L929
	ldi R25,>L929
	std y+17,R25
	std y+16,R24
	.dbline 1284
;  value[7] = 7;
	ldi R24,7
	ldi R25,0
	std y+33,R25
	std y+32,R24
	.dbline 1286
;  
;  *(Current_Message + 0) = 0x00;
	sts _Current_Message,R2
	.dbline 1287
;  *(Current_Message + 1) = OID1;
	ldd R0,y+48
	sts _Current_Message+1,R0
	.dbline 1288
;  *(Current_Message + 2) = OID2;
	ldd R0,y+50
	sts _Current_Message+2,R0
	.dbline 1289
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1290
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1291
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1292
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1293
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1294
;  *(Current_Message + 9) = WIDGET_COMBO_BOX;
	ldi R24,7
	sts _Current_Message+9,R24
	.dbline 1295
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1296
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L941
L940:
	.dbline 1297
;  while (i < string_length_parameter){
	.dbline 1298
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+34
	ldd R31,y+35
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+34
	ldd R31,y+35
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1299
; 	   i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 1300
; 	   }
L941:
	.dbline 1297
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R22
	cpc R1,R23
	brlt L940
X229:
	.dbline 1301
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1302
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1303
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1304
;  *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 1305
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1306
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1307
;  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L952
L951:
	.dbline 1308
;  while (j < choices){
	.dbline 1309
;  	  string_length_entries = strlen(p_entries[j]);
	movw R24,R28
	adiw R24,2
	ldd R30,y+36
	ldd R31,y+37
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	ldd R17,z+1
	xcall _strlen
	movw R10,R16
	.dbline 1310
;    	  WDR();
	wdr
	.dbline 1311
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
	ldd R26,y+36
	ldd R27,y+37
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
	.dbline 1312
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
	ldd R26,y+36
	ldd R27,y+37
	lsl R26
	rol R27
	add R26,R24
	adc R27,R25
	ld R24,x+
	ld R25,x
	andi R25,0
	std z+0,R24
	.dbline 1313
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	movw R30,R20
	add R30,R2
	adc R31,R3
	movw R24,R10
	adiw R24,1
	std z+2,R24
	.dbline 1314
;  	  i = 0;
	clr R0
	clr R1
	std y+35,R1
	std y+34,R0
	xjmp L955
L954:
	.dbline 1315
; 	  while (i < string_length_entries){
	.dbline 1316
;  	   		WDR();
	wdr
	.dbline 1317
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
	ldd R26,y+36
	ldd R27,y+37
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
	.dbline 1318
; 	   		i++;
	ldd R24,y+34
	ldd R25,y+35
	adiw R24,1
	std y+35,R25
	std y+34,R24
	.dbline 1319
; 	   		}
L955:
	.dbline 1315
	ldd R0,y+34
	ldd R1,y+35
	cp R0,R10
	cpc R1,R11
	brlt L954
X230:
	.dbline 1320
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
	.dbline 1321
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1322
; 	  j++;
	ldd R24,y+36
	ldd R25,y+37
	adiw R24,1
	std y+37,R25
	std y+36,R24
	.dbline 1323
;  	  }
L952:
	.dbline 1308
	mov R2,R14
	clr R3
	ldd R0,y+36
	ldd R1,y+37
	cp R0,R2
	cpc R1,R3
	brge X232
	xjmp L951
X232:
X231:
	.dbline 1325
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1326
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1328
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1329
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
	clr R2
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
L907:
	.dbline 0 ; func end
	adiw R28,38
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r choices 14 c
	.dbsym r string_length_parameter 22 I
	.dbsym l value 18 A[16:8]I
	.dbsym l p_entries 2 A[16:8]pc
	.dbsym r string_length_entries 10 I
	.dbsym r offset 12 I
	.dbsym l j 36 I
	.dbsym r running_total 20 I
	.dbsym l i 34 I
	.dbsym l OID2 50 c
	.dbsym l OID1 48 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_21 _MESSAGE_CREATOR_PARAMETER_21 fV
; version_number -> R10
;              p -> R12,R13
;        choices -> R14
; string_length_parameter -> R22,R23
;          value -> y+18
;      p_entries -> y+10
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> y+30
;              j -> y+28
;              i -> y+26
;           OID2 -> y+44
;           OID1 -> y+42
	.even
_MESSAGE_CREATOR_PARAMETER_21::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,32
	.dbline -1
	.dbline 1334
; }
; /*****************************************************************************/
; #define P21_ENTRIES	4
; void MESSAGE_CREATOR_PARAMETER_21(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1336
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 1336
	std y+29,R1
	std y+28,R0
	.dbline 1336
	std y+31,R1
	std y+30,R0
	.dbline 1337
;  char version_number = 0;
	clr R10
	.dbline 1338
;  char choices = 4;
	ldi R24,4
	mov R14,R24
	.dbline 1339
;  char *p = "Card Status";
	ldi R24,<L964
	ldi R25,>L964
	movw R12,R24
	.dbline 1345
;  
;  char *p_entries[P21_ENTRIES];
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1347
;  
;  p_entries[0] = "Ok";
	ldi R24,<L965
	ldi R25,>L965
	std y+11,R25
	std y+10,R24
	.dbline 1348
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 1349
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 1351
;  
;  p_entries[1] = "CHA and CHB Silence Detected";
	ldi R24,<L967
	ldi R25,>L967
	std y+13,R25
	std y+12,R24
	.dbline 1352
;  value[1] = 0x0102;
	ldi R24,258
	ldi R25,1
	std y+21,R25
	std y+20,R24
	.dbline 1353
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R20,R16
	std y+5,R21
	std y+4,R20
	.dbline 1355
;  
;  p_entries[2] = "CHA Silence Detected";
	ldi R24,<L972
	ldi R25,>L972
	std y+15,R25
	std y+14,R24
	.dbline 1356
;  value[2] = 0x0202;
	ldi R24,514
	ldi R25,2
	std y+23,R25
	std y+22,R24
	.dbline 1357
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _strlen
	movw R20,R16
	std y+7,R21
	std y+6,R20
	.dbline 1359
;  
;  p_entries[3] = "CHB Silence Detected";
	ldi R24,<L977
	ldi R25,>L977
	std y+17,R25
	std y+16,R24
	.dbline 1360
;  value[3] = 0x0302;
	ldi R24,770
	ldi R25,3
	std y+25,R25
	std y+24,R24
	.dbline 1361
;  string_length_entries[3] = strlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _strlen
	movw R20,R16
	std y+9,R21
	std y+8,R20
	.dbline 1363
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1364
;  *(Current_Message + 1) = OID1;
	ldd R0,y+42
	sts _Current_Message+1,R0
	.dbline 1365
;  *(Current_Message + 2) = OID2;
	ldd R0,y+44
	sts _Current_Message+2,R0
	.dbline 1366
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R10
	.dbline 1367
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1368
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1369
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1370
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1371
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1372
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1373
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L991
L990:
	.dbline 1374
;  while (i < string_length_parameter){
	.dbline 1375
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
	.dbline 1376
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 1377
; 	   }
L991:
	.dbline 1374
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L990
X233:
	.dbline 1378
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1379
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1380
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1381
;  *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 1382
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1383
;  running_total = 1;
	ldi R24,1
	ldi R25,0
	std y+31,R25
	std y+30,R24
	.dbline 1384
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L1002
L1001:
	.dbline 1385
;  while (j < choices){
	.dbline 1386
;  	  WDR();
	wdr
	.dbline 1387
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+30
	ldd R31,y+31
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
	.dbline 1388
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+30
	ldd R31,y+31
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
	.dbline 1389
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+30
	ldd R31,y+31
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
	.dbline 1390
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L1005
L1004:
	.dbline 1391
; 	  while (i < string_length_entries[j]){
	.dbline 1392
;  	   		WDR();
	wdr
	.dbline 1393
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R24,y+30
	ldd R25,y+31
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
	.dbline 1394
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 1395
; 	   		}
L1005:
	.dbline 1391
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
	brge X236
	xjmp L1004
X236:
X234:
	.dbline 1396
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R24,y+30
	ldd R25,y+31
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1397
; 	  running_total = running_total + i + 4;
	ldd R24,y+30
	ldd R25,y+31
	add R24,R0
	adc R25,R1
	adiw R24,4
	std y+31,R25
	std y+30,R24
	.dbline 1398
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 1399
;  	  }
L1002:
	.dbline 1385
	mov R2,R14
	clr R3
	ldd R0,y+28
	ldd R1,y+29
	cp R0,R2
	cpc R1,R3
	brge X237
	xjmp L1001
X237:
X235:
	.dbline 1401
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R2,y+30
	ldd R3,y+31
	std z+0,R2
	.dbline 1402
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	movw R0,R2
	add R24,R2
	adc R25,R3
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1404
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1405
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
L963:
	.dbline 0 ; func end
	adiw R28,32
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 10 c
	.dbsym r p 12 pc
	.dbsym r choices 14 c
	.dbsym r string_length_parameter 22 I
	.dbsym l value 18 A[8:4]I
	.dbsym l p_entries 10 A[8:4]pc
	.dbsym l string_length_entries 2 A[8:4]I
	.dbsym r offset 12 I
	.dbsym l running_total 30 I
	.dbsym l j 28 I
	.dbsym l i 26 I
	.dbsym l OID2 44 c
	.dbsym l OID1 42 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22 _MESSAGE_CREATOR_PARAMETER_22 fV
; version_number -> R10
;              p -> R12,R13
;        choices -> R14
; string_length_parameter -> R22,R23
;          value -> y+14
;      p_entries -> y+8
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> y+24
;              j -> y+22
;              i -> y+20
;           OID2 -> y+38
;           OID1 -> y+36
	.even
_MESSAGE_CREATOR_PARAMETER_22::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,26
	.dbline -1
	.dbline 1417
; }
; /*****************************************************************************
; const char Parameter22_Message[] = {0x00, 2, 2, 70, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chI, chn ,chp, chu, cht, SPACE, chC, chH, chA, NULL, 
; 							ALARM_TABLE, 51, 3, 
; 							0x00, 0x02, 17, chS, chi, chl, che, chn, chc, che, SPACE, chD, che ,cht, che, chc, cht, che, chd, NULL, 
; 							0x01, 0x00, 15, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
; 							0x02, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL};
; */
; #define P22_ENTRIES	3
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1419
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	.dbline 1419
	std y+23,R1
	std y+22,R0
	.dbline 1419
	std y+25,R1
	std y+24,R0
	.dbline 1420
;  char version_number = 0;
	clr R10
	.dbline 1421
;  char choices = 3;
	ldi R24,3
	mov R14,R24
	.dbline 1422
;  char *p = "Input CHA";
	ldi R24,<L1014
	ldi R25,>L1014
	movw R12,R24
	.dbline 1428
;  
;  char *p_entries[P22_ENTRIES];
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1430
;  
;  p_entries[0] = "Silence Detected";
	ldi R24,<L1015
	ldi R25,>L1015
	std y+9,R25
	std y+8,R24
	.dbline 1431
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+15,R25
	std y+14,R24
	.dbline 1432
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 1434
;  
;  p_entries[1] = "Audio Detected";
	ldi R24,<L1017
	ldi R25,>L1017
	std y+11,R25
	std y+10,R24
	.dbline 1435
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+17,R25
	std y+16,R24
	.dbline 1436
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	movw R20,R16
	std y+5,R21
	std y+4,R20
	.dbline 1438
;  
;  p_entries[2] = "Not Used";
	ldi R24,<L1022
	ldi R25,>L1022
	std y+13,R25
	std y+12,R24
	.dbline 1439
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+19,R25
	std y+18,R24
	.dbline 1440
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R20,R16
	std y+7,R21
	std y+6,R20
	.dbline 1442
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1443
;  *(Current_Message + 1) = OID1;
	ldd R0,y+36
	sts _Current_Message+1,R0
	.dbline 1444
;  *(Current_Message + 2) = OID2;
	ldd R0,y+38
	sts _Current_Message+2,R0
	.dbline 1445
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R10
	.dbline 1446
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1447
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1448
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1449
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1450
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1451
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1452
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1036
L1035:
	.dbline 1453
;  while (i < string_length_parameter){
	.dbline 1454
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+20
	ldd R31,y+21
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+20
	ldd R31,y+21
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1455
; 	   i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1456
; 	   }
L1036:
	.dbline 1453
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R22
	cpc R1,R23
	brlt L1035
X238:
	.dbline 1457
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1458
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1459
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1460
;  *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 1461
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1462
;  running_total = 1;
	ldi R24,1
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 1463
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1047
L1046:
	.dbline 1464
;  while (j < choices){
	.dbline 1465
;  	  WDR();
	wdr
	.dbline 1466
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+24
	ldd R31,y+25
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
	.dbline 1467
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+24
	ldd R31,y+25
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
	.dbline 1468
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+24
	ldd R31,y+25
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
	.dbline 1469
;  	  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1050
L1049:
	.dbline 1470
; 	  while (i < string_length_entries[j]){
	.dbline 1471
;  	   		WDR();
	wdr
	.dbline 1472
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R24,y+24
	ldd R25,y+25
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
	ld R2,x
	std z+0,R2
	.dbline 1473
; 	   		i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1474
; 	   		}
L1050:
	.dbline 1470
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
	brge X241
	xjmp L1049
X241:
X239:
	.dbline 1475
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R24,y+24
	ldd R25,y+25
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1476
; 	  running_total = running_total + i + 4;
	ldd R24,y+24
	ldd R25,y+25
	add R24,R0
	adc R25,R1
	adiw R24,4
	std y+25,R25
	std y+24,R24
	.dbline 1477
; 	  j++;
	ldd R24,y+22
	ldd R25,y+23
	adiw R24,1
	std y+23,R25
	std y+22,R24
	.dbline 1478
;  	  }
L1047:
	.dbline 1464
	mov R2,R14
	clr R3
	ldd R0,y+22
	ldd R1,y+23
	cp R0,R2
	cpc R1,R3
	brge X242
	xjmp L1046
X242:
X240:
	.dbline 1480
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R2,y+24
	ldd R3,y+25
	std z+0,R2
	.dbline 1481
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	movw R0,R2
	add R24,R2
	adc R25,R3
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1483
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1484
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
L1013:
	.dbline 0 ; func end
	adiw R28,26
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 10 c
	.dbsym r p 12 pc
	.dbsym r choices 14 c
	.dbsym r string_length_parameter 22 I
	.dbsym l value 14 A[6:3]I
	.dbsym l p_entries 8 A[6:3]pc
	.dbsym l string_length_entries 2 A[6:3]I
	.dbsym r offset 12 I
	.dbsym l running_total 24 I
	.dbsym l j 22 I
	.dbsym l i 20 I
	.dbsym l OID2 38 c
	.dbsym l OID1 36 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_23 _MESSAGE_CREATOR_PARAMETER_23 fV
; version_number -> R10
;              p -> R12,R13
;        choices -> R14
; string_length_parameter -> R22,R23
;          value -> y+14
;      p_entries -> y+8
; string_length_entries -> y+2
;         offset -> R12,R13
;  running_total -> y+24
;              j -> y+22
;              i -> y+20
;           OID2 -> y+38
;           OID1 -> y+36
	.even
_MESSAGE_CREATOR_PARAMETER_23::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,26
	.dbline -1
	.dbline 1489
; }
; /**************************************************************************/
; #define P23_ENTRIES	3
; void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1491
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	.dbline 1491
	std y+23,R1
	std y+22,R0
	.dbline 1491
	std y+25,R1
	std y+24,R0
	.dbline 1492
;  char version_number = 0;
	clr R10
	.dbline 1493
;  char choices = 3;
	ldi R24,3
	mov R14,R24
	.dbline 1494
;  char *p = "Input CHB";
	ldi R24,<L1059
	ldi R25,>L1059
	movw R12,R24
	.dbline 1500
;  
;  char *p_entries[P23_ENTRIES];
;  int string_length_entries[P23_ENTRIES];
;  int value[P23_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1502
;  
;  p_entries[0] = "Silence Detected";
	ldi R24,<L1015
	ldi R25,>L1015
	std y+9,R25
	std y+8,R24
	.dbline 1503
;  value[0] = 0x0002;
	ldi R24,2
	ldi R25,0
	std y+15,R25
	std y+14,R24
	.dbline 1504
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 1506
;  
;  p_entries[1] = "Audio Detected";
	ldi R24,<L1017
	ldi R25,>L1017
	std y+11,R25
	std y+10,R24
	.dbline 1507
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+17,R25
	std y+16,R24
	.dbline 1508
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	movw R20,R16
	std y+5,R21
	std y+4,R20
	.dbline 1510
;  
;  p_entries[2] = "Not Used";
	ldi R24,<L1022
	ldi R25,>L1022
	std y+13,R25
	std y+12,R24
	.dbline 1511
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+19,R25
	std y+18,R24
	.dbline 1512
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R20,R16
	std y+7,R21
	std y+6,R20
	.dbline 1514
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1515
;  *(Current_Message + 1) = OID1;
	ldd R0,y+36
	sts _Current_Message+1,R0
	.dbline 1516
;  *(Current_Message + 2) = OID2;
	ldd R0,y+38
	sts _Current_Message+2,R0
	.dbline 1517
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R10
	.dbline 1518
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1519
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1520
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1521
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1522
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1523
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1524
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1078
L1077:
	.dbline 1525
;  while (i < string_length_parameter){
	.dbline 1526
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+20
	ldd R31,y+21
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+20
	ldd R31,y+21
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1527
; 	   i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1528
; 	   }
L1078:
	.dbline 1525
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R22
	cpc R1,R23
	brlt L1077
X243:
	.dbline 1529
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1530
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1531
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1532
;  *(Current_Message + 11 + string_length_parameter + 3) = choices;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R14
	.dbline 1533
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1534
;  running_total = 1;
	ldi R24,1
	ldi R25,0
	std y+25,R25
	std y+24,R24
	.dbline 1535
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1089
L1088:
	.dbline 1536
;  while (j < choices){
	.dbline 1537
;  	  WDR();
	wdr
	.dbline 1538
; 	  *(Current_Message + offset + running_total + 0) = (value[j] & 0xFF00) >> 8;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+24
	ldd R31,y+25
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
	.dbline 1539
;  	  *(Current_Message + offset + running_total + 1) = (value[j] & 0x00FF);  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+24
	ldd R31,y+25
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
	.dbline 1540
;  	  *(Current_Message + offset + running_total + 2) = string_length_entries[j] + 1;  
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R30,y+24
	ldd R31,y+25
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
	.dbline 1541
;  	  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L1092
L1091:
	.dbline 1542
; 	  while (i < string_length_entries[j]){
	.dbline 1543
;  	   		WDR();
	wdr
	.dbline 1544
; 	   		*(Current_Message + offset + running_total + 3 + i) = *(p_entries[j]+i);
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R24,y+24
	ldd R25,y+25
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
	ld R2,x
	std z+0,R2
	.dbline 1545
; 	   		i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1546
; 	   		}
L1092:
	.dbline 1542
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
	brge X246
	xjmp L1091
X246:
X244:
	.dbline 1547
;  	  *(Current_Message + offset + running_total + 3 + i) = NULL;
	ldi R24,<_Current_Message
	ldi R25,>_Current_Message
	movw R2,R12
	add R2,R24
	adc R3,R25
	ldd R24,y+24
	ldd R25,y+25
	add R24,R2
	adc R25,R3
	adiw R24,3
	movw R30,R0
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1548
; 	  running_total = running_total + i + 4;
	ldd R24,y+24
	ldd R25,y+25
	add R24,R0
	adc R25,R1
	adiw R24,4
	std y+25,R25
	std y+24,R24
	.dbline 1549
; 	  j++;
	ldd R24,y+22
	ldd R25,y+23
	adiw R24,1
	std y+23,R25
	std y+22,R24
	.dbline 1550
;  	  }
L1089:
	.dbline 1536
	mov R2,R14
	clr R3
	ldd R0,y+22
	ldd R1,y+23
	cp R0,R2
	cpc R1,R3
	brge X247
	xjmp L1088
X247:
X245:
	.dbline 1552
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldd R2,y+24
	ldd R3,y+25
	std z+0,R2
	.dbline 1553
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	movw R0,R2
	add R24,R2
	adc R25,R3
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1555
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1556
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
L1058:
	.dbline 0 ; func end
	adiw R28,26
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r version_number 10 c
	.dbsym r p 12 pc
	.dbsym r choices 14 c
	.dbsym r string_length_parameter 22 I
	.dbsym l value 14 A[6:3]I
	.dbsym l p_entries 8 A[6:3]pc
	.dbsym l string_length_entries 2 A[6:3]I
	.dbsym r offset 12 I
	.dbsym l running_total 24 I
	.dbsym l j 22 I
	.dbsym l i 20 I
	.dbsym l OID2 38 c
	.dbsym l OID1 36 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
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
_Parameter34::
	.blkb 4
	.dbsym e Parameter34 _Parameter34 S[.1]
_Parameter33::
	.blkb 4
	.dbsym e Parameter33 _Parameter33 S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
_Parameter31::
	.blkb 4
	.dbsym e Parameter31 _Parameter31 S[.1]
_Parameter23::
	.blkb 4
	.dbsym e Parameter23 _Parameter23 S[.1]
_Parameter32::
	.blkb 4
	.dbsym e Parameter32 _Parameter32 S[.1]
_Parameter22::
	.blkb 4
	.dbsym e Parameter22 _Parameter22 S[.1]
_Parameter21::
	.blkb 4
	.dbsym e Parameter21 _Parameter21 S[.1]
_ptone_generation::
	.blkb 1
	.dbsym e ptone_generation _ptone_generation c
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
_tone_generation::
	.blkb 1
	.dbsym e tone_generation _tone_generation c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L1059:
	.blkb 10
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'C,'H,'B,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L1022:
	.blkb 9
	.area idata
	.byte 'N,'o,'t,32,'U,'s,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L1017:
	.blkb 15
	.area idata
	.byte 'A,'u,'d,'i,'o,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L1015:
	.blkb 17
	.area idata
	.byte 'S,'i,'l,'e,'n,'c,'e,32,'D,'e,'t,'e,'c,'t,'e,'d
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L1014:
	.blkb 10
	.area idata
	.byte 'I,'n,'p,'u,'t,32,'C,'H,'A,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L977:
	.blkb 21
	.area idata
	.byte 'C,'H,'B,32,'S,'i,'l,'e,'n,'c,'e,32,'D,'e,'t,'e
	.byte 'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L972:
	.blkb 21
	.area idata
	.byte 'C,'H,'A,32,'S,'i,'l,'e,'n,'c,'e,32,'D,'e,'t,'e
	.byte 'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L967:
	.blkb 29
	.area idata
	.byte 'C,'H,'A,32,'a,'n,'d,32,'C,'H,'B,32,'S,'i,'l,'e
	.byte 'n,'c,'e,32,'D,'e,'t,'e,'c,'t,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L965:
	.blkb 3
	.area idata
	.byte 'O,'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L964:
	.blkb 12
	.area idata
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L929:
	.blkb 4
	.area idata
	.byte 45,53,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L926:
	.blkb 4
	.area idata
	.byte 45,53,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L923:
	.blkb 4
	.area idata
	.byte 45,52,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L920:
	.blkb 4
	.area idata
	.byte 45,52,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L917:
	.blkb 4
	.area idata
	.byte 45,51,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L914:
	.blkb 4
	.area idata
	.byte 45,51,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L911:
	.blkb 4
	.area idata
	.byte 45,50,53,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L909:
	.blkb 4
	.area idata
	.byte 45,50,48,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L908:
	.blkb 34
	.area idata
	.byte 'S,'i,'l,'e,'n,'c,'e,32,'D,'e,'t,'e,'c,'t,'i,'o
	.byte 'n,32,'T,'h,'r,'e,'s,'h,'o,'l,'d,32,40,'d,'B,'u
	.byte 41,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L874:
	.blkb 8
	.area idata
	.byte 'E,'n,'a,'b,'l,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L870:
	.blkb 9
	.area idata
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
L868:
	.blkb 21
	.area idata
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\AA62XX\AA6201A\Software\atmel\v201\Dashboard.c
; }
; 					
;   
