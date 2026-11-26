	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e restart_sent _restart_sent c
_alteraProgReady::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e alteraProgReady _alteraProgReady c
_alteraEraseComplete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e alteraEraseComplete _alteraEraseComplete c
_alteraProgStart::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e alteraProgStart _alteraProgStart c
_fpga_firmware_check::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e fpga_firmware_check _fpga_firmware_check c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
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
	.byte 0,0
	.byte 1,2
	.byte 2,1
	.byte 2,2
	.dbsym e Menu1OID_Message _Menu1OID_Message A[8:8]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 0,5
	.byte 4,0
	.byte 3,4
	.byte 3,5
	.byte 3,2
	.byte 3,1
	.dbsym e Menu2OID_Message _Menu2OID_Message A[14:14]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,4
	.byte 4,0
	.byte 3,4
	.byte 3,5
	.byte 3,2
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
	.byte 0,15
	.byte 1,9
	.byte 4,0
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
	.byte 7,11
	.byte 7,12
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[36:36]kc
_ParamOIDSNOFirmware_Message::
	.byte 0,0
	.byte 0,14
	.byte 4,0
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
	.byte 7,11
	.byte 7,12
	.dbsym e ParamOIDSNOFirmware_Message _ParamOIDSNOFirmware_Message A[34:34]kc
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
	.byte 0,5
	.byte 1,5
	.byte 1,7
	.byte 1,2
	.byte 1,11
	.byte 1,9
	.dbsym e Menu0OID_Message _Menu0OID_Message A[14:14]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,5
	.byte 57,50
	.byte 54,50
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[9:9]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,55
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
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
	.byte 0,10
	.byte 23,2
	.byte 0,2
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 1,0
	.byte 7,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.dbsym e Parameter22_Message _Parameter22_Message A[46:46]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e aes2_lock _aes2_lock c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e save_settings _save_settings c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e eq2_active _eq2_active c
_peq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e peq1_active _peq1_active c
_peq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e peq2_active _peq2_active c
	.area lit(rom, con, rel)
_Parameter34_Message::
	.byte 0,3
	.byte 4,'J
	.byte 2,2
	.byte 2,1
	.byte 0,10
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
	.byte 0,0
	.byte 5,'M
	.byte 'u,'t
	.byte 'e,0
	.dbsym e Parameter34_Message _Parameter34_Message A[78:78]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
_calibration::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e calibration _calibration c
_pcalibration::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbsym e pcalibration _pcalibration c
	.area lit(rom, con, rel)
_Parameter35_Message::
	.byte 0,3
	.byte 5,48
	.byte 2,2
	.byte 2,1
	.byte 0,9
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
	.byte 1,8
	.byte 'E,'n
	.byte 'a,'b
	.byte 'l,'e
	.byte 'd,0
	.byte 0,0
	.byte 9,'D
	.byte 'i,'s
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 205
; // Dashboard.c
; 
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; #include "Ross Video/eeprom.h"
; #include "AlteraActiveSerialDriver/as.h"
; 
; unsigned char dashboard_enabled = YES;
; unsigned char smpte_alarm_enabled = NO;
; unsigned char restore_start = NO;
; unsigned char restart_sent = NO;
; unsigned char FPGALetter, FPGABuild, FPGAMinor, FPGAMajor;
; unsigned char alteraProgReady = NO;
; unsigned char alteraEraseComplete = NO;
; unsigned char alteraProgStart = NO;
; unsigned char productName[16];
; unsigned char fpga_firmware_check = YES;
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; void MESSAGE_CREATOR_PARAMETER_40(void);
; void MESSAGE_CREATOR_PARAMETER_7B(void);
; void MESSAGE_CREATOR_PARAMETER_7C(void);
; void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void);
; void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void);
; void MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION(void);
; void MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE(void);
; void MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION(void);
; void MESSAGE_CREATOR_PARAMETER_1F(void);
; void MESSAGE_CREATOR_PARAMETER_1F_RESPONSE(void);
; 	
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
; 
; MultiFrameMessage Parameter21, Parameter22;
; MultiFrameMessage Parameter31, Parameter32, Parameter34, Parameter35, Parameter36;
; MultiFrameMessage Parameter24;
; MultiFrameMessage ParamOIDS, ParamOIDSNOFirmware;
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
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 6, 4,0, 0x03, 2, 0x03, 0x04, 0x03, 0x05, 0x03, 0x01, 3,6}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 2, 0x03, 0x04, 0x03, 0x05, 3,6}; 
; #endif
; #ifndef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 4, 0, 0x03, 4, 0x03, 0x05, 0x03, 0x02, 0x03, 0x01,}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 4, 0, 0x03, 4, 0x03, 0x05, 0x03, 0x02,}; 
; #endif
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 15, 1,9, 4,0, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
; 							0x01, 0x02, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 2, 
; 	 					    0x03, 0x04, 0x03, 0x05, 3,6, 0x01, 0x04, 7, 11, 7, 12, }; 
; 
; const char ParamOIDSNOFirmware_Message[] = {0x00, 0x00, 0x00, 14, 4,0, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
; 							0x01, 0x02, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 2, 
; 	 					    0x03, 0x04, 0x03, 0x05, 3,6, 0x01, 0x04, 7, 11, 7, 12, }; 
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
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 1,9, 0x01, 0x04};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO4, chA, NULL};
; #endif
; 
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 1, 9};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chD, chA, chC, DASH, NO8, NO4, NO1, NO6, NULL};
; #endif
; 
; #ifdef COBALT
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, 
; 	 						   chi, chg, chi, cht, cha, chl, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 1, 9};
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
; 							ALARM_TABLE, 23, 2, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 7, chL, cho, chc, chk, che, chd, NULL};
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
; const char Parameter32_Message[] = {0x00, 0x03, 2, 43, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 10, chE, chq, chu, cha, chl, chi, chz, che, chr, NULL, 
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							};
; 
; unsigned char eq1_active = NO, eq2_active = NO;
; unsigned char peq1_active = NO, peq2_active = NO;
; 
; // CALIBRATION
; const char Parameter34_Message[] = {0x00, 3, 4, 74, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_VERTICAL, 20, chA, chn, cha, chl, cho, chg, SPACE, chO, chu, cht, chp, chu, cht, SPACE,
; 							chL, che, chv, che, chl, NULL,
; 							CHOICE_CONSTRAINT, 45, 4, 
; 							0x00, 0x01, 9, DASH, NO2, NO0, SPACE, chd, chB, chF, chS, NULL, 
; 							0x00, 0x02, 9, DASH, NO1, NO8, SPACE, chd, chB, chF, chS, NULL, 
; 							0x00, 0x03, 9, DASH, NO1, NO2, SPACE, chd, chB, chF, chS, NULL,
; 							0x00, 0x00, 5, chM, chu, cht, che, NULL, 
; 							};
; 
; unsigned char calibration = CAL_20DBFS;
; unsigned char pcalibration = CAL_20DBFS;
; 
; // TONE GENERATION 
; const char Parameter35_Message[] = {0x00, 3, 5, 48, 2, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 15, chT, cho, chn, che, SPACE, chG, che, chn, che, chr, cha, cht, cho, chr, NULL, 
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL,
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL,
; 							}; 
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
	.dbline 206
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X9
	xjmp L4
X9:
X0:
	.dbline 206
	.dbline 207
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L6
X1:
	.dbline 207
	.dbline 208
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 209
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 210
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 211
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 212
; 	   }
	xjmp L7
L6:
	.dbline 213
;  	else if (eq1_active != peq1_active){
	lds R2,_peq1_active
	lds R3,_eq1_active
	cp R3,R2
	breq L8
X2:
	.dbline 213
	.dbline 214
;  	   parameter_refresh = EQ1_ENABLE;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 215
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 216
; 	   peq1_active = eq1_active;
	mov R2,R3
	sts _peq1_active,R2
	.dbline 217
; 	   }
	xjmp L9
L8:
	.dbline 218
; 	else if (calibration != pcalibration){
	lds R2,_pcalibration
	lds R3,_calibration
	cp R3,R2
	breq L10
X3:
	.dbline 218
	.dbline 219
;  	   parameter_refresh = CALIBRATION;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 220
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 221
; 	   pcalibration = calibration;
	mov R2,R3
	sts _pcalibration,R2
	.dbline 222
; 	   }
	xjmp L11
L10:
	.dbline 223
; 	else if (tone_generation != ptone_generation){
	lds R2,_ptone_generation
	lds R3,_tone_generation
	cp R3,R2
	breq L12
X4:
	.dbline 223
	.dbline 224
;  	   parameter_refresh = TONE_GENERATION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 225
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 226
; 	   ptone_generation = tone_generation;
	mov R2,R3
	sts _ptone_generation,R2
	.dbline 227
; 	   }
	xjmp L13
L12:
	.dbline 228
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L14
X5:
	.dbline 228
	.dbline 229
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 230
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 231
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 232
; 	   }
	xjmp L15
L14:
	.dbline 234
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
	.dbline 234
	.dbline 235
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,4
	brne L18
X8:
	.dbline 236
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L19
L18:
	.dbline 238
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L19:
	.dbline 239
; 	   }
L16:
L15:
L13:
L11:
L9:
L7:
	.dbline 240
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
	.dbline 247
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 250
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 251
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 252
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
	.dbline 254
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 255
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 256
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
	.dbline 258
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 259
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 260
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
	.dbline 262
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 263
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 264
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
	.dbline 266
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 267
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 268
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
	.dbline 270
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 271
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 272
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
	.dbline 274
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,8
	.dbline 275
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 276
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
	.dbline 278
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,14
	.dbline 279
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 280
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
	.dbline 282
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,12
	.dbline 283
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 284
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
	.dbline 286
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,36
	.dbline 287
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 288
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
	.dbline 290
;    
;    temp = sizeof(ParamOIDSNOFirmware_Message);
	ldi R20,34
	.dbline 291
;    ParamOIDSNOFirmware.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDSNOFirmware+1,R3
	sts _ParamOIDSNOFirmware,R2
	.dbline 292
;    ParamOIDSNOFirmware.CRC = getMessageCrc(ParamOIDSNOFirmware_Message, ParamOIDSNOFirmware.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamOIDSNOFirmware
	lds R19,_ParamOIDSNOFirmware+1
	ldi R16,<_ParamOIDSNOFirmware_Message
	ldi R17,>_ParamOIDSNOFirmware_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamOIDSNOFirmware+2+1,R11
	sts _ParamOIDSNOFirmware+2,R10
	.dbline 294
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,101
	.dbline 295
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 296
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
	.dbline 298
; 
;    temp = sizeof(Parameter22_Message);
	ldi R20,46
	.dbline 299
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 300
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
	.dbline 302
; 
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 303
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 304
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
	.dbline 306
; 
;    temp = sizeof(Parameter32_Message);
	ldi R20,47
	.dbline 307
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 308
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
	.dbline 310
; 
;    temp = sizeof(Parameter34_Message);
	ldi R20,78
	.dbline 311
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 312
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
	.dbline 314
; 
;    temp = sizeof(Parameter35_Message);
	ldi R20,52
	.dbline 315
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 316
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
	.dbline 318
; 
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 319
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 320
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
	.dbline 322
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 323
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 324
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
	.dbline 326
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 327
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 328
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
	.dbline 330
;    
;    WDR();
	wdr
	.dbline 332
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 333
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 334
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
	.dbline 336
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 337
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 338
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
	.dbline 340
;    
;    WDR();
	wdr
	.dbline 342
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,38
	.dbline 343
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 344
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
	.dbline 346
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 347
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 348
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
	.dbline 350
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 351
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 352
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
	.dbline 354
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,9
	.dbline 355
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 356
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
	.dbline 358
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,19
	.dbline 359
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 360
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
	.dbline 362
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 363
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 364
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
	.dbline 366
;  	   
;    FPGALetter = getFPGASoftwareRevisionLetter();
	xcall _getFPGASoftwareRevisionLetter
	mov R10,R16
	sts _FPGALetter,R10
	.dbline 367
;    FPGABuild = getFPGASoftwareRevisionBuild();
	xcall _getFPGASoftwareRevisionBuild
	mov R10,R16
	sts _FPGABuild,R10
	.dbline 368
;    FPGAMajor = getFPGASoftwareRevisionMajor();
	xcall _getFPGASoftwareRevisionMajor
	mov R10,R16
	sts _FPGAMajor,R10
	.dbline 369
;    FPGAMinor = getFPGASoftwareRevisionMinor();
	xcall _getFPGASoftwareRevisionMinor
	mov R10,R16
	sts _FPGAMinor,R10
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
	.dbline 374
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 375
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X29
	xjmp L50
X29:
X10:
	.dbline 375
	.dbline 376
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 378
; 	   //if ((frame_count == 0) && (start_parameter_dump == NO)){
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X30
	xjmp L52
X30:
X11:
	lds R2,_restart_sent
	tst R2
	brne L52
X12:
	.dbline 378
	.dbline 380
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 381
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 382
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 384
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 385
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 386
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
	.dbline 388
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
	.dbline 391
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 392
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 393
; 	   	  }
	xjmp L51
L52:
	.dbline 394
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X31
	xjmp L55
X31:
X13:
	lds R2,_restore_start
	tst R2
	breq X32
	xjmp L55
X32:
X14:
	.dbline 394
	.dbline 395
;     		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 397
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 398
; 			COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 400
; 	   	  
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X33
	xjmp L57
X33:
X15:
	.dbline 400
	.dbline 401
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 403
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 404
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
	.dbline 406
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
	.dbline 407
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
	.dbline 409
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
	.dbline 411
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L66
X16:
	.dbline 411
	.dbline 412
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
	.dbline 413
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
	.dbline 414
; 			   	  }
	xjmp L58
L66:
	.dbline 415
; 			   else{
	.dbline 416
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
	.dbline 417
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
	.dbline 418
; 			   	  }
	.dbline 419
; 			   }
	xjmp L58
L57:
	.dbline 420
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X34
	xjmp L76
X34:
X17:
	.dbline 420
	.dbline 421
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 422
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 423
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 424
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
	.dbline 426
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
	.dbline 427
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
	.dbline 429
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
	.dbline 431
; 		 		 // value
; 				 if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L85
X18:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L85
X19:
	.dbline 431
	.dbline 432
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
	.dbline 433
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
	.dbline 434
; 			   	 	}
	xjmp L77
L85:
	.dbline 435
; 				 else{
	.dbline 436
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
	.dbline 437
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
	.dbline 438
; 			   	 	}
	.dbline 439
; 			     }
	xjmp L77
L76:
	.dbline 440
; 			else if (parameter_refresh == TONE_GENERATION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X35
	xjmp L95
X35:
X20:
	.dbline 440
	.dbline 441
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 443
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 444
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
	.dbline 446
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
	.dbline 447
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
	.dbline 449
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
	.dbline 451
; 		 	   // value
; 		 	   if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L104
X21:
	.dbline 451
	.dbline 452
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
	.dbline 453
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
	.dbline 454
; 			   	  }
	xjmp L96
L104:
	.dbline 455
; 			   else{
	.dbline 456
; 			      tone_generation = NO;
	clr R2
	sts _tone_generation,R2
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
	.dbline 459
; 			   	  }
	.dbline 460
; 			   }
	xjmp L96
L95:
	.dbline 461
; 			else if (parameter_refresh == CALIBRATION){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X36
	xjmp L114
X36:
X22:
	.dbline 461
	.dbline 462
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 464
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 465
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
	.dbline 467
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
	.dbline 468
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
	.dbline 470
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
	.dbline 472
; 		 	   // value
; 		 	   if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L123
X23:
	.dbline 472
	.dbline 473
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
	.dbline 474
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
	.dbline 475
; 			   	  }
	xjmp L115
L123:
	.dbline 476
; 			   else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L129
X24:
	.dbline 476
	.dbline 477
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
	.dbline 478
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
	.dbline 479
; 			   	  }
	xjmp L115
L129:
	.dbline 480
; 			   else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L135
X25:
	.dbline 480
	.dbline 481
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
	.dbline 482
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
	.dbline 483
; 			   	  }
	xjmp L115
L135:
	.dbline 484
; 			   else{  
	.dbline 485
; 			      calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 486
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
	.dbline 487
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
	.dbline 488
; 			   	  }
	.dbline 489
; 			   }
	xjmp L115
L114:
	.dbline 490
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X37
	xjmp L145
X37:
X26:
	.dbline 490
	.dbline 491
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 492
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 493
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
	.dbline 495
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
	.dbline 496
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
	.dbline 498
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
	.dbline 500
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L154
X27:
	.dbline 500
	.dbline 501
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
	.dbline 502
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
	.dbline 503
; 			   	  }
	xjmp L155
L154:
	.dbline 504
; 			   else{
	.dbline 505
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
	.dbline 506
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
	.dbline 507
; 			   	  }
L155:
	.dbline 508
; 			   }
L145:
L115:
L96:
L77:
L58:
	.dbline 510
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 511
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 513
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
	.dbline 515
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 516
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 518
; 	   
; 	   		}
	xjmp L51
L55:
	.dbline 519
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L51
X28:
	.dbline 519
	.dbline 520
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 522
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 523
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 525
; 	   
; 			}
	.dbline 527
; 	   
; 	}
	xjmp L51
L50:
	.dbline 528
;  else{
	.dbline 529
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 530
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 531
; 	 }
L51:
	.dbline -2
L49:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1050:
	.word `L993
	.word `L1021
	.word `L1042
	.word `L985
	.word `L167
	.word `L170
	.word `L182
	.word `L192
	.word `L167
	.word `L320
	.word `L592
	.word `L167
	.word `L167
	.word `L167
	.word `L167
	.word `L167
	.word `L909
	.word `L919
	.word `L943
	.word `L963
	.word `L167
	.word `L167
	.word `L987
	.word `L989
	.word `L991
	.area text(rom, con, rel)
;      MOB_index -> R20
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgsetF03C
	mov R20,R16
	sbiw R28,9
	.dbline -1
	.dbline 535
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 536
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 537
;  switch(message_type){
	lds R22,_message_type
	clr R23
	cpi R22,64
	ldi R30,0
	cpc R23,R30
	brge X202
	xjmp L167
X202:
X38:
	ldi R24,88
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brge X203
	xjmp L167
X203:
X39:
	ldi R24,<L1050
	ldi R25,>L1050
	movw R30,R22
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
X40:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
	.dbline 537
L170:
	.dbline 540
;  	case CANMSG_GET_NUMPARAMS:
; 		 //parameter_dump_started = YES;
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 542
; 		 
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 543
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 544
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 547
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
	.dbline 549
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
	.dbline 550
; 		 if (fpga_firmware_check == YES)
	lds R24,_fpga_firmware_check
	cpi R24,1
	brne L174
X41:
	.dbline 551
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDS_Message+3);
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
	xjmp L175
L174:
	.dbline 553
; 		 else
; 		    MOb_buffer[MOB_buffer_free].buffer[2] = *(ParamOIDSNOFirmware_Message+3);
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R26,<_ParamOIDSNOFirmware_Message+3
	ldi R27,>_ParamOIDSNOFirmware_Message+3
	st -y,R31
	st -y,R30
	movw R30,R26
	elpm R2,Z
	ld R30,y+
	ld R31,y+
	std z+0,R2
L175:
	.dbline 556
; 		 
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 558
; 		 
; 		 break;
	xjmp L168
L182:
	.dbline 560
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 561
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 563
; 		 
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R20
	movw R4,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X204
	xjmp L183
X204:
X42:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X205
	xjmp L183
X205:
X43:
	.dbline 563
	.dbline 564
; 		 	if (fpga_firmware_check == YES)
	lds R24,_fpga_firmware_check
	cpi R24,1
	brne L189
X44:
	.dbline 565
; 		 	   frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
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
	xjmp L190
L189:
	.dbline 567
; 			else
; 			   frame_count = MultiFrameMessageTransmission(ParamOIDSNOFirmware, ParamOIDSNOFirmware_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDSNOFirmware_Message
	ldi R19,>_ParamOIDSNOFirmware_Message
	ldi R24,<_ParamOIDSNOFirmware
	ldi R25,>_ParamOIDSNOFirmware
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
	mov R10,R16
	sts _frame_count,R10
L190:
	.dbline 568
; 			mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 569
; 			}
	xjmp L168
L183:
	.dbline 570
; 		 else{
	.dbline 572
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 573
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 575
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
	.dbline 576
; 		 	 }
	.dbline 577
; 		 break;
	xjmp L168
L192:
	.dbline 579
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 580
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 581
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L193
X45:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L193
X46:
	.dbline 581
	.dbline 582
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 583
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 584
; 		 	}
	xjmp L168
L193:
	.dbline 585
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L199
X47:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L199
X48:
	.dbline 585
	.dbline 586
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 587
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 588
; 		 	}
	xjmp L168
L199:
	.dbline 589
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L205
X49:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L205
X50:
	.dbline 589
	.dbline 590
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 591
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 592
; 		 	}
	xjmp L168
L205:
	.dbline 593
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L211
X51:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L211
X52:
	.dbline 593
	.dbline 594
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 595
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 596
; 		 	}
	xjmp L168
L211:
	.dbline 597
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L217
X53:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L217
X54:
	.dbline 597
	.dbline 598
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 599
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 600
; 		 	}
	xjmp L168
L217:
	.dbline 601
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L223
X55:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L223
X56:
	.dbline 601
	.dbline 602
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 603
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 604
; 		 	}
	xjmp L168
L223:
	.dbline 605
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L229
X57:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L229
X58:
	.dbline 605
	.dbline 606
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 607
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 608
; 		 	}
	xjmp L168
L229:
	.dbline 609
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X206
	xjmp L235
X206:
X59:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L235
X60:
	.dbline 609
	.dbline 610
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L241
X61:
	.dbline 610
	.dbline 611
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 612
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 613
; 				 }
L241:
	.dbline 615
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 616
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 618
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X207
	xjmp L168
X207:
X62:
	.dbline 619
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 620
; 		 	}
	xjmp L168
L235:
	.dbline 621
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X208
	xjmp L245
X208:
X63:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L245
X64:
	.dbline 621
	.dbline 622
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L251
X65:
	.dbline 622
	.dbline 623
; 			  	 MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
	.dbline 624
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 625
; 				 }
L251:
	.dbline 627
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 628
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 630
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X209
	xjmp L168
X209:
X66:
	.dbline 631
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 632
; 		 	}
	xjmp L168
L245:
	.dbline 633
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L255
X67:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L255
X68:
	.dbline 633
	.dbline 634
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 635
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 636
; 		 	}
	xjmp L168
L255:
	.dbline 637
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L261
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L261
X70:
	.dbline 637
	.dbline 638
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 639
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 640
; 		 	}
	xjmp L168
L261:
	.dbline 641
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L267
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L267
X72:
	.dbline 641
	.dbline 642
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 643
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 644
; 		 	}
	xjmp L168
L267:
	.dbline 645
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L273
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L273
X74:
	.dbline 645
	.dbline 646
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 647
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 648
; 		 	}
	xjmp L168
L273:
	.dbline 649
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X210
	xjmp L279
X210:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L279
X76:
	.dbline 649
	.dbline 650
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L285
X77:
	.dbline 650
	.dbline 651
; 			  	 MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
	.dbline 652
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 653
; 				 }
L285:
	.dbline 655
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 656
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 658
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X211
	xjmp L168
X211:
X78:
	.dbline 659
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 660
; 		 	}
	xjmp L168
L279:
	.dbline 661
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X212
	xjmp L289
X212:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L289
X80:
	.dbline 661
	.dbline 662
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L295
X81:
	.dbline 662
	.dbline 663
; 			  	 MESSAGE_CREATOR_PARAMETER_7B();
	xcall _MESSAGE_CREATOR_PARAMETER_7B
	.dbline 664
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 665
; 				 }
L295:
	.dbline 667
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 668
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 670
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X213
	xjmp L168
X213:
X82:
	.dbline 671
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 672
; 		 	}
	xjmp L168
L289:
	.dbline 673
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 12)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X214
	xjmp L299
X214:
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L299
X84:
	.dbline 673
	.dbline 674
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L305
X85:
	.dbline 674
	.dbline 675
; 			  	 MESSAGE_CREATOR_PARAMETER_7C();
	xcall _MESSAGE_CREATOR_PARAMETER_7C
	.dbline 676
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 677
; 				 }
L305:
	.dbline 679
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 680
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 682
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X215
	xjmp L168
X215:
X86:
	.dbline 683
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 684
; 		 	}
	xjmp L168
L299:
	.dbline 685
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X216
	xjmp L309
X216:
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L309
X88:
	.dbline 685
	.dbline 686
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L315
X89:
	.dbline 686
	.dbline 687
; 			  	 MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
	.dbline 688
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 689
; 				 }
L315:
	.dbline 691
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 692
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 694
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X217
	xjmp L168
X217:
X90:
	.dbline 695
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 696
; 		 	}
	xjmp L168
L309:
	.dbline 697
;  		 else{
	.dbline 699
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 700
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 702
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
	.dbline 703
; 		 	 }
	.dbline 705
; 			 
; 		 break;
	xjmp L168
L320:
	.dbline 707
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 708
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 709
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X218
	xjmp L321
X218:
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X219
	xjmp L321
X219:
X92:
	.dbline 709
	.dbline 710
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 711
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 712
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 714
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 715
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 717
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 719
; 		 	// value
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L338
X93:
	.dbline 719
	.dbline 720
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
	.dbline 721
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
	.dbline 722
; 			   }
	xjmp L168
L338:
	.dbline 723
; 			else{
	.dbline 724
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
	.dbline 725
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
	.dbline 726
; 			   }
	.dbline 727
; 			}
	xjmp L168
L321:
	.dbline 728
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X220
	xjmp L348
X220:
X94:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X221
	xjmp L348
X221:
X95:
	.dbline 728
	.dbline 729
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 730
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 731
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 733
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 734
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 736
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
	.dbline 738
; 		 	// value
; 			if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L365
X96:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L365
X97:
	.dbline 738
	.dbline 739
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
	.dbline 740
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
	.dbline 741
; 			   }
	xjmp L168
L365:
	.dbline 742
; 			else{
	.dbline 743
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
	.dbline 744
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
	.dbline 745
; 			   }
	.dbline 746
; 			}
	xjmp L168
L348:
	.dbline 748
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X222
	xjmp L375
X222:
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X223
	xjmp L375
X223:
X99:
	.dbline 748
	.dbline 749
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 750
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 751
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 753
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 754
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 756
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 758
; 		 	// value
; 		 	if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L392
X100:
	.dbline 758
	.dbline 759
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
	.dbline 760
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
	.dbline 761
; 			   }
	xjmp L168
L392:
	.dbline 762
; 			else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L398
X101:
	.dbline 762
	.dbline 763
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
	.dbline 764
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
	.dbline 765
; 			   }
	xjmp L168
L398:
	.dbline 766
; 			else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L404
X102:
	.dbline 766
	.dbline 767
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
	.dbline 768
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
	.dbline 769
; 			   }
	xjmp L168
L404:
	.dbline 770
; 			else{  
	.dbline 771
; 			   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 772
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
	.dbline 773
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
	.dbline 774
; 			   }
	.dbline 776
; 			
; 			}
	xjmp L168
L375:
	.dbline 777
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X224
	xjmp L414
X224:
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X225
	xjmp L414
X225:
X104:
	.dbline 777
	.dbline 778
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 779
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 780
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 782
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 783
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 785
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 787
; 		 	// value
; 		 	if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L431
X105:
	.dbline 787
	.dbline 788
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
	.dbline 789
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
	.dbline 790
; 			   }
	xjmp L168
L431:
	.dbline 791
; 			else{
	.dbline 792
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 793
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
	.dbline 794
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
	.dbline 795
; 			   }
	.dbline 796
; 			}
	xjmp L168
L414:
	.dbline 797
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X226
	xjmp L441
X226:
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X227
	xjmp L441
X227:
X107:
	.dbline 797
	.dbline 798
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 799
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 800
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 802
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 803
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 805
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 807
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
	.dbline 808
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
	.dbline 809
; 			}
	xjmp L168
L441:
	.dbline 811
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X228
	xjmp L462
X228:
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X229
	xjmp L462
X229:
X109:
	.dbline 811
	.dbline 812
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 813
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 814
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 816
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 817
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 819
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 821
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L479
X110:
	.dbline 821
	.dbline 822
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
	.dbline 823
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
	.dbline 824
; 			   }
	xjmp L168
L479:
	.dbline 825
; 			else{
	.dbline 826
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
	.dbline 827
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
	.dbline 828
; 			   }
	.dbline 829
; 			}
	xjmp L168
L462:
	.dbline 830
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X230
	xjmp L489
X230:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X231
	xjmp L489
X231:
X112:
	.dbline 830
	.dbline 831
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 832
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 833
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 835
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 836
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 838
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 840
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
	.dbline 841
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
	.dbline 842
; 			}
	xjmp L168
L489:
	.dbline 844
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X232
	xjmp L510
X232:
X113:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X233
	xjmp L510
X233:
X114:
	.dbline 844
	.dbline 845
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 846
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 847
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 849
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 850
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 852
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 854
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
	.dbline 855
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
	.dbline 856
; 			}
	xjmp L168
L510:
	.dbline 857
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 11)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X234
	xjmp L531
X234:
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L531
X116:
	.dbline 857
	.dbline 858
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L537
X117:
	.dbline 858
	.dbline 859
; 			  	 MESSAGE_CREATOR_PARAMETER_7B_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
	.dbline 860
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 861
; 				 }
L537:
	.dbline 863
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 864
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 866
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X235
	xjmp L168
X235:
X118:
	.dbline 867
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 868
; 		 	}
	xjmp L168
L531:
	.dbline 869
;   		else if ((MOb_buffer[MOB_index].buffer[1] == 7) && (MOb_buffer[MOB_index].buffer[2] == 12)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X236
	xjmp L541
X236:
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L541
X120:
	.dbline 869
	.dbline 870
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L547
X121:
	.dbline 870
	.dbline 871
; 			  	 MESSAGE_CREATOR_PARAMETER_7C_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
	.dbline 872
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 873
; 				 }
L547:
	.dbline 875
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 876
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 878
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X237
	xjmp L168
X237:
X122:
	.dbline 879
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 880
; 		 	}
	xjmp L168
L541:
	.dbline 882
;   
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L551
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L551
X124:
	.dbline 882
	.dbline 883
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 884
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 885
; 		 	  }
	xjmp L168
L551:
	.dbline 886
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L557
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L557
X126:
	.dbline 886
	.dbline 887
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 888
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 889
; 		 	  }
	xjmp L168
L557:
	.dbline 890
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L563
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L563
X128:
	.dbline 890
	.dbline 891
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 892
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 893
; 		 	  }
	xjmp L168
L563:
	.dbline 894
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L569
X129:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L569
X130:
	.dbline 894
	.dbline 895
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 896
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 897
; 		 	  }
	xjmp L168
L569:
	.dbline 898
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L575
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L575
X132:
	.dbline 898
	.dbline 899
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 900
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 901
; 		 	  }
	xjmp L168
L575:
	.dbline 902
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X238
	xjmp L581
X238:
X133:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L581
X134:
	.dbline 902
	.dbline 903
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L587
X135:
	.dbline 903
	.dbline 904
; 			  	 MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
	.dbline 905
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 906
; 				 }
L587:
	.dbline 908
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 909
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 911
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X239
	xjmp L168
X239:
X136:
	.dbline 912
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 913
; 		 	}
	xjmp L168
L581:
	.dbline 914
;  		 else{
	.dbline 916
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 917
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 919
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
	.dbline 920
; 		 	 }
	.dbline 921
; 		 break;
	xjmp L168
L592:
	.dbline 923
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 924
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 925
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X240
	xjmp L593
X240:
X137:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X241
	xjmp L593
X241:
X138:
	.dbline 925
	.dbline 926
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 927
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 928
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 930
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 931
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 933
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
	.dbline 935
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R20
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
	.dbline 936
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R20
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
	.dbline 937
; 			}
	xjmp L168
L593:
	.dbline 938
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X242
	xjmp L618
X242:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X243
	xjmp L618
X243:
X140:
	.dbline 938
	.dbline 939
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 940
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 941
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 944
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 946
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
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
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R20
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
	.dbline 949
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R20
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
	.dbline 950
; 			restore_start = (MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _restore_start,R2
	.dbline 951
; 			}
	xjmp L168
L618:
	.dbline 952
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0xFF) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,255
	breq X244
	xjmp L645
X244:
X141:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X245
	xjmp L645
X245:
X142:
	.dbline 952
	.dbline 953
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 954
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 955
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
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
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 960
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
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
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R20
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
	.dbline 963
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R20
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
	.dbline 964
; 			restore_start = (INVERT_DATA(MOb_buffer[MOB_index].buffer[5])) & BIT0;
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _INVERT_DATA
	mov R22,R16
	mov R24,R22
	andi R24,1
	sts _restore_start,R24
	.dbline 965
; 			}
	xjmp L168
L645:
	.dbline 966
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X246
	xjmp L672
X246:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X247
	xjmp L672
X247:
X144:
	.dbline 966
	.dbline 967
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 968
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 969
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 971
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 972
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 974
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 976
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R20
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
	.dbline 977
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R20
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
	.dbline 978
; 			smpte_alarm_enabled = (MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _smpte_alarm_enabled,R2
	.dbline 979
; 			}
	xjmp L168
L672:
	.dbline 980
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X248
	xjmp L699
X248:
X145:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X249
	xjmp L699
X249:
X146:
	.dbline 980
	.dbline 981
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 982
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 983
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 985
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 986
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 988
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 990
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X250
	xjmp L716
X250:
X147:
	.dbline 990
	.dbline 991
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L718
X148:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L718
X149:
	.dbline 991
	.dbline 992
; 		 	   calibration = DISABLED;
	clr R2
	sts _calibration,R2
	.dbline 993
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
	.dbline 994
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
	.dbline 995
; 			   }
	xjmp L168
L718:
	.dbline 996
; 			 else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L728
X150:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L728
X151:
	.dbline 996
	.dbline 997
; 			   calibration = CAL_20DBFS;
	ldi R24,1
	sts _calibration,R24
	.dbline 998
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
	.dbline 999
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
	.dbline 1000
; 			   }
	xjmp L168
L728:
	.dbline 1001
; 			 else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x02)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L738
X152:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L738
X153:
	.dbline 1001
	.dbline 1002
; 			   calibration = CAL_18DBFS;
	ldi R24,2
	sts _calibration,R24
	.dbline 1003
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
	.dbline 1004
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
	.dbline 1005
; 			   }
	xjmp L168
L738:
	.dbline 1006
; 			 else{
	.dbline 1007
; 		 	   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 1008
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
	.dbline 1009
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
	.dbline 1010
; 			   }
	.dbline 1011
; 			 }
	xjmp L168
L716:
	.dbline 1012
; 			else{
	.dbline 1013
; 			  if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L752
X154:
	.dbline 1013
	.dbline 1014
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
	.dbline 1015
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
	.dbline 1016
; 			   }
	xjmp L168
L752:
	.dbline 1017
; 			  else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L758
X155:
	.dbline 1017
	.dbline 1018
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
	.dbline 1019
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
	.dbline 1020
; 			   }
	xjmp L168
L758:
	.dbline 1021
; 			  else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L764
X156:
	.dbline 1021
	.dbline 1022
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
	.dbline 1023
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
	.dbline 1024
; 			   }
	xjmp L168
L764:
	.dbline 1025
; 			  else{  
	.dbline 1026
; 			   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 1027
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
	.dbline 1028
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
	.dbline 1029
; 			   }
	.dbline 1030
; 			 }
	.dbline 1031
; 			}
	xjmp L168
L699:
	.dbline 1032
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X251
	xjmp L774
X251:
X157:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X252
	xjmp L774
X252:
X158:
	.dbline 1032
	.dbline 1033
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1034
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1035
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1037
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1038
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1040
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1042
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X253
	xjmp L791
X253:
X159:
	.dbline 1042
	.dbline 1043
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L793
X160:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L793
X161:
	.dbline 1043
	.dbline 1044
; 		 	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 1045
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
	.dbline 1046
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
	.dbline 1047
; 			   }
	xjmp L168
L793:
	.dbline 1048
; 			 else{
	.dbline 1049
; 			   tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	.dbline 1050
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
	.dbline 1051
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
	.dbline 1052
; 			   }
	.dbline 1053
; 			 }
	xjmp L168
L791:
	.dbline 1054
; 			else{
	.dbline 1055
; 			  if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L807
X162:
	.dbline 1055
	.dbline 1056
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
	.dbline 1057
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
	.dbline 1058
; 			   }
	xjmp L168
L807:
	.dbline 1059
; 			  else{
	.dbline 1060
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 1061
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
	.dbline 1062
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
	.dbline 1063
; 			   }
	.dbline 1064
; 			  }
	.dbline 1065
; 			}
	xjmp L168
L774:
	.dbline 1066
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X254
	xjmp L817
X254:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X255
	xjmp L817
X255:
X164:
	.dbline 1066
	.dbline 1067
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1068
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1069
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1071
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1072
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1074
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1076
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X256
	xjmp L834
X256:
X165:
	.dbline 1076
	.dbline 1077
; 			 if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L836
X166:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L836
X167:
	.dbline 1077
	.dbline 1078
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 1079
; 			   peq1_active = NO;
	sts _peq1_active,R2
	.dbline 1080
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
	.dbline 1081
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
	.dbline 1082
; 			   }
	xjmp L168
L836:
	.dbline 1083
; 			 else{
	.dbline 1084
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 1085
; 			   peq1_active = YES;
	sts _peq1_active,R24
	.dbline 1086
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
	.dbline 1087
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
	.dbline 1088
; 			   }
	.dbline 1089
; 			  }
	xjmp L168
L834:
	.dbline 1090
; 			else{
	.dbline 1091
; 			 if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L850
X168:
	.dbline 1091
	.dbline 1092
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
	.dbline 1093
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
	.dbline 1094
; 			   }
	xjmp L168
L850:
	.dbline 1095
; 			 else{
	.dbline 1096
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
	.dbline 1097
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
	.dbline 1098
; 			   }
	.dbline 1099
; 			 }
	.dbline 1100
; 			}
	xjmp L168
L817:
	.dbline 1101
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X257
	xjmp L860
X257:
X169:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X258
	xjmp L860
X258:
X170:
	.dbline 1101
	.dbline 1102
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1103
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1104
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1106
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1107
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1109
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1111
; 		 	// value
; 			MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R20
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
	.dbline 1112
; 			MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
	ldi R24,15
	mul R24,R20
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
	.dbline 1113
; 			save_settings = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _INVERT_DATA
	mov R10,R16
	sts _save_settings,R10
	.dbline 1114
; 			}
	xjmp L168
L860:
	.dbline 1115
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X259
	xjmp L887
X259:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X260
	xjmp L887
X260:
X172:
	.dbline 1115
	.dbline 1116
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1117
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1118
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1120
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1121
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1123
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
	.dbline 1125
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
	.dbline 1126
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
	.dbline 1127
; 			}
	xjmp L168
L887:
	.dbline 1128
; 		 else{
	.dbline 1130
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1131
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1133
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
	.dbline 1134
; 		 	 }
	.dbline 1135
; 		 break;
	xjmp L168
L909:
	.dbline 1138
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1139
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1140
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L910
X173:
	.dbline 1140
	.dbline 1141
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1142
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1143
; 		 	}
	xjmp L168
L910:
	.dbline 1144
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L914
X174:
	.dbline 1144
	.dbline 1145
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1146
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1147
; 		 	}
	xjmp L168
L914:
	.dbline 1148
; 		 else{
	.dbline 1150
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1151
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1153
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
	.dbline 1155
; 		 	 
; 			 }
	.dbline 1156
; 		 break;
	xjmp L168
L919:
	.dbline 1158
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1159
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1160
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1161
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1163
; 		 
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L920
X175:
	.dbline 1163
	.dbline 1165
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
	.dbline 1167
; 		 	// which group is being reported
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1169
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
	.dbline 1170
; 			}
	xjmp L168
L920:
	.dbline 1171
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L931
X176:
	.dbline 1171
	.dbline 1173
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
	.dbline 1175
; 		 	// which group is being reported
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,15
	mul R24,R20
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_MOB_buffer_free
	ldi R24,15
	mul R24,R3
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1177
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
	.dbline 1178
; 			}
	xjmp L168
L931:
	.dbline 1180
; 		 
; 		 else{
	.dbline 1182
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1183
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1185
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
	.dbline 1187
; 		 	 
; 			 }
	.dbline 1188
; 		 break;
	xjmp L168
L943:
	.dbline 1190
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1191
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1192
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L944
X177:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L944
X178:
	.dbline 1192
	.dbline 1193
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1194
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1195
; 		 	}
	xjmp L168
L944:
	.dbline 1196
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L950
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L950
X180:
	.dbline 1196
	.dbline 1197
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1198
; 			mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1199
; 		 	}
	xjmp L168
L950:
	.dbline 1200
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L956
X181:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L956
X182:
	.dbline 1200
	.dbline 1201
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1202
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1203
; 		 	}
	xjmp L168
L956:
	.dbline 1204
; 		 else{
	.dbline 1206
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1207
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1209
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
	.dbline 1210
; 		 	 }
	.dbline 1211
; 		 break;
	xjmp L168
L963:
	.dbline 1213
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1214
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1215
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L964
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L964
X184:
	.dbline 1215
	.dbline 1216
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1217
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1218
; 		 	}
	xjmp L168
L964:
	.dbline 1219
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L970
X185:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L970
X186:
	.dbline 1219
	.dbline 1220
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 1221
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1222
; 		 	}
	xjmp L168
L970:
	.dbline 1223
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,15
	mul R24,R20
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X261
	xjmp L976
X261:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X262
	xjmp L976
X262:
X188:
	.dbline 1223
	.dbline 1224
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L982
X189:
	.dbline 1225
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
	mov R10,R16
	sts _frame_count,R10
	xjmp L983
L982:
	.dbline 1227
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
	mov R10,R16
	sts _frame_count,R10
L983:
	.dbline 1228
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1229
; 		 	}
	xjmp L168
L976:
	.dbline 1230
; 		 else{
	.dbline 1232
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1233
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1235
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
	.dbline 1237
; 		 	 
; 			 } 
	.dbline 1238
; 		 break;
	xjmp L168
L985:
	.dbline 1240
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1241
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1242
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1244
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
	.dbline 1245
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1246
; 		 break;
	xjmp L168
L987:
	.dbline 1248
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1250
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1251
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1253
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
	.dbline 1254
; 		 break;
	xjmp L168
L989:
	.dbline 1256
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1258
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1259
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1261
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
	.dbline 1262
; 		 break;
	xjmp L168
L991:
	.dbline 1264
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1266
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1267
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1269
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
	.dbline 1270
; 		 break;
	xjmp L168
L993:
	.dbline 1272
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1273
; 		 if (MOB_index == 0xFF){
	cpi R20,255
	breq X263
	xjmp L168
X263:
X190:
	.dbline 1273
	.dbline 1274
; 		 	if (getCANFileUploadType() == 0){
	xcall _getCANFileUploadType
	mov R10,R16
	tst R16
	brne L996
X191:
	.dbline 1274
	.dbline 1275
; 		 	   length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1276
; 		 	   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1277
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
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
	.dbline 1278
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x0B;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 1279
; 		 	   MOb_buffer[MOB_buffer_free].buffer[2] = 0xB8;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,184
	std z+0,R24
	.dbline 1280
; 		 	   reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1281
; 		 	   upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1282
; 			} else if ((alteraProgReady == NO) && (alteraEraseComplete == NO) && (alteraProgStart == NO)){
	xjmp L168
L996:
	.dbline 1282
	lds R2,_alteraProgReady
	tst R2
	breq X264
	xjmp L1003
X264:
X192:
	lds R2,_alteraEraseComplete
	tst R2
	breq X265
	xjmp L1003
X265:
X193:
	lds R2,_alteraProgStart
	tst R2
	breq X266
	xjmp L1003
X266:
X194:
	.dbline 1282
	.dbline 1283
; 		 	   if (getCANFileUploadCompatibility()){
	xcall _getCANFileUploadCompatibility
	mov R10,R16
	tst R16
	breq L1005
X195:
	.dbline 1283
	.dbline 1284
; 			   	  length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1285
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1286
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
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
	.dbline 1287
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[1] = 0x0B;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 1288
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[2] = 0xB8;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,184
	std z+0,R24
	.dbline 1290
; 		 	   	  //asMain();
; 			   	  alteraProgReady = YES;
	ldi R24,1
	sts _alteraProgReady,R24
	.dbline 1291
; 			   } else {
	xjmp L168
L1005:
	.dbline 1291
	.dbline 1292
;    	 		   	  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1293
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1294
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_PRODUCT;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,17
	std z+0,R24
	.dbline 1295
; 			   }
	.dbline 1296
; 			} else if (alteraEraseComplete == YES){
	xjmp L168
L1003:
	.dbline 1296
	lds R24,_alteraEraseComplete
	cpi R24,1
	brne L1013
X196:
	.dbline 1296
	.dbline 1297
; 		 	   length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1298
; 		 	   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1299
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1301
; 			   //asMain();
; 			   alteraProgStart = YES;
	ldi R24,1
	sts _alteraProgStart,R24
	.dbline 1302
; 			} else {
	xjmp L168
L1013:
	.dbline 1302
	.dbline 1303
; 			  length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1304
; 		 	   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1305
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = CAN_UPGRADE_WAIT;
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
	.dbline 1306
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x0B;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldi R24,11
	std z+0,R24
	.dbline 1307
; 		 	   MOb_buffer[MOB_buffer_free].buffer[2] = 0xB8;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,184
	std z+0,R24
	.dbline 1309
; 		 	   //asMain();
; 			}
	.dbline 1310
; 		 }
	.dbline 1311
; 		 break;
	xjmp L168
L1021:
	.dbline 1313
; 	case CANMSG_UPGRADE_PAGE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1314
; 		 if (MOB_index == 0xFF){
	cpi R20,255
	breq X267
	xjmp L168
X267:
X197:
	.dbline 1314
	.dbline 1315
; 		 	if ((getCANFileUploadType()) == (getFileUploadBufferFileType())){
	xcall _getCANFileUploadType
	mov R10,R16
	xcall _getFileUploadBufferFileType
	mov R12,R16
	cp R10,R16
	breq X268
	xjmp L168
X268:
X198:
	.dbline 1315
	.dbline 1316
; 		 	   if (getCANUploadVerifyFailure() == 0){
	xcall _getCANUploadVerifyFailure
	mov R10,R16
	tst R16
	breq X269
	xjmp L1026
X269:
X199:
	.dbline 1316
	.dbline 1317
; 			   	  length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1318
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1319
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1320
; 			   	  MOb_buffer[MOB_buffer_free].buffer[1] = getFileUploadBufferFileType();
	xcall _getFileUploadBufferFileType
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1321
; 			   	  MOb_buffer[MOB_buffer_free].buffer[2] = getFileUploadBufferPageNumberMSB();
	xcall _getFileUploadBufferPageNumberMSB
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1322
; 			  	  MOb_buffer[MOB_buffer_free].buffer[3] = getFileUploadBufferPageNumberLSB();
	xcall _getFileUploadBufferPageNumberLSB
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1324
; 			   	   //setFileUploadBufferPageNumber();
; 			   } else {
	xjmp L168
L1026:
	.dbline 1324
	.dbline 1325
; 			   	  length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1326
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1327
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_PAGE;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,21
	std z+0,R24
	.dbline 1328
; 			   	  MOb_buffer[MOB_buffer_free].buffer[1] = getFileUploadBufferFileType();
	xcall _getFileUploadBufferFileType
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1329
; 			   	  MOb_buffer[MOB_buffer_free].buffer[2] = getFileUploadBufferPageNumberMSB();
	xcall _getFileUploadBufferPageNumberMSB
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1330
; 			  	  MOb_buffer[MOB_buffer_free].buffer[3] = getFileUploadBufferPageNumberLSB();
	xcall _getFileUploadBufferPageNumberLSB
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1332
; 			   	   //setFileUploadBufferPageNumber();
; 			   }
	.dbline 1333
; 			}
	.dbline 1334
; 		 }
	.dbline 1335
; 		 break;
	xjmp L168
L1042:
	.dbline 1337
; 	case CANMSG_VERIFY_UPGRADE:
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1338
; 		length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1339
; 		frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1340
; 		alteraProgStart = NO;
	sts _alteraProgStart,R2
	.dbline 1341
; 		alteraProgReady = NO;
	sts _alteraProgReady,R2
	.dbline 1342
; 		alteraEraseComplete = NO;
	sts _alteraEraseComplete,R2
	.dbline 1343
; 		if ((checkCANUploadFileCRCOK()) && (getCANUploadVerifyFailure() == 0))
	xcall _checkCANUploadFileCRCOK
	mov R10,R16
	tst R16
	breq L1043
X200:
	xcall _getCANUploadVerifyFailure
	mov R10,R16
	tst R16
	brne L1043
X201:
	.dbline 1345
; 		//if (checkCANUploadFileCRCOK())
; 		   MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1044
L1043:
	.dbline 1347
; 		else 
; 		   MOb_buffer[MOB_buffer_free].buffer[0] = CAN_INVALID_CRC;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,22
	std z+0,R24
L1044:
	.dbline 1348
; 		MOb_buffer[MOB_buffer_free].buffer[1] = getCANFileUploadType();
	xcall _getCANFileUploadType
	mov R10,R16
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	std z+0,R10
	.dbline 1349
; 		asProgramDone();
	xcall _asProgramDone
	.dbline 1350
; 		clearCANFileUploadHeader();
	xcall _clearCANFileUploadHeader
	.dbline 1351
; 		break;
	xjmp L168
L167:
	.dbline 1353
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1355
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1356
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1358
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
	.dbline 1359
; 		}
L168:
	.dbline -2
L166:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgsetF03C
	.dbsym r MOB_index 20 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1363
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1365
; 	
;  eepromWriteByte(100, 0xAA);
	ldi R18,170
	ldi R16,100
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1367
;  
;  WDR();
	wdr
	.dbline 1369
;  
;  eepromWriteByte(11, smpte_alarm_enabled);      // how the voiceover is mixed
	lds R18,_smpte_alarm_enabled
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1371
;  
;  WDR();
	wdr
	.dbline 1373
;  
;  eepromWriteByte(13, calibration);      // how the voiceover is mixed
	lds R18,_calibration
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1375
;  
;  WDR();
	wdr
	.dbline 1377
;  
;  eepromWriteByte(14, tone_generation);  // dim level1
	lds R18,_tone_generation
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1379
;  
;  WDR();
	wdr
	.dbline -2
L1051:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
;  writeToEeprom -> R12
;        product -> R22,R23
;  string_length -> R10
;              i -> R20
	.even
_RESTORE_INFORMATION_EEPROM::
	xcall push_xgsetF0FC
	.dbline -1
	.dbline 1383
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1388
;  #ifdef WARD_BECK
;  __flash char *product = "D6204A";
;  #endif
;  #ifdef COBALT
;  __flash char *product = "9262";
	ldi R22,<L1053
	ldi R23,>L1053
	.dbline 1394
;  #endif
;  #ifdef ROSS_VIDEO
;  __flash char *product = "DAC-8416";
;  #endif
;  
;  unsigned char string_length, i, writeToEeprom = NO;
	clr R12
	.dbline 1396
;  
;  string_length = cstrlen(product);
	movw R16,R22
	xcall _cstrlen
	mov R10,R16
	.dbline 1398
;  
;  if (eepromReadByte(100) == 0xAA){
	ldi R16,100
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	breq X279
	xjmp L1054
X279:
X270:
	.dbline 1398
	.dbline 1400
;  	
; 	for (i=0; i<16; i++){
	clr R20
	xjmp L1059
L1056:
	.dbline 1400
	.dbline 1401
; 		WDR();
	wdr
	.dbline 1402
; 		if (productName[i] != eepromReadByte(4060+i))
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromReadByte
	mov R14,R16
	ldi R24,<_productName
	ldi R25,>_productName
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	cp R2,R16
	breq L1060
X271:
	.dbline 1403
; 		   writeToEeprom = YES;
	clr R12
	inc R12
L1060:
	.dbline 1404
; 		}
L1057:
	.dbline 1400
	inc R20
L1059:
	.dbline 1400
	cpi R20,16
	brlo L1056
X272:
	.dbline 1406
; 	
; 	if (writeToEeprom == YES){
	mov R24,R12
	cpi R24,1
	brne L1062
X273:
	.dbline 1406
	.dbline 1407
; 	   for (i = 0; i < 16; i++){
	clr R20
	xjmp L1067
L1064:
	.dbline 1407
	.dbline 1408
; 		   WDR(); 
	wdr
	.dbline 1409
; 		   if (i < string_length)
	cp R20,R10
	brsh L1068
X274:
	.dbline 1410
;   		   	  eepromWriteByte(4060+i, *(product+i));
	mov R30,R20
	clr R31
	add R30,R22
	adc R31,R23
	elpm R18,Z
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromWriteByte
	xjmp L1069
L1068:
	.dbline 1412
; 		   else
; 		   	   eepromWriteByte(4060+i, NULL);
	clr R18
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromWriteByte
L1069:
	.dbline 1413
; 		   }
L1065:
	.dbline 1407
	inc R20
L1067:
	.dbline 1407
	cpi R20,16
	brlo L1064
X275:
	.dbline 1414
; 	}
L1062:
	.dbline 1416
;  	
; 	WDR();
	wdr
	.dbline 1418
; 	
; 	smpte_alarm_enabled = eepromReadByte(11);
	ldi R16,11
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	sts _smpte_alarm_enabled,R12
	.dbline 1419
; 	calibration  = 	eepromReadByte(13);
	ldi R16,13
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	sts _calibration,R12
	.dbline 1420
;  	tone_generation = eepromReadByte(14);
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	sts _tone_generation,R12
	.dbline 1421
;     for (i=0; i<16; i++){
	clr R20
	xjmp L1073
L1070:
	.dbline 1421
	.dbline 1422
; 		WDR();
	wdr
	.dbline 1423
; 		productName[i] = eepromReadByte(4060+i);
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromReadByte
	mov R12,R16
	ldi R24,<_productName
	ldi R25,>_productName
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R12
	.dbline 1424
; 		}
L1071:
	.dbline 1421
	inc R20
L1073:
	.dbline 1421
	cpi R20,16
	brlo L1070
X276:
	.dbline 1425
;  } else{
	xjmp L1055
L1054:
	.dbline 1425
	.dbline 1426
;     eepromWriteByte(100, 0xAA);
	ldi R18,170
	ldi R16,100
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1427
;     eepromWriteByte(14, tone_generation);
	lds R18,_tone_generation
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1428
; 	eepromWriteByte(11, smpte_alarm_enabled);
	lds R18,_smpte_alarm_enabled
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1429
; 	eepromWriteByte(13, calibration);
	lds R18,_calibration
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1430
;  	WDR();
	wdr
	.dbline 1431
; 	for (i = 0; i < 16; i++){
	clr R20
	xjmp L1077
L1074:
	.dbline 1431
	.dbline 1432
; 		WDR(); 
	wdr
	.dbline 1433
; 		if (i < string_length)
	cp R20,R10
	brsh L1078
X277:
	.dbline 1434
;   		   eepromWriteByte(4060+i, *(product+i));
	mov R30,R20
	clr R31
	add R30,R22
	adc R31,R23
	elpm R18,Z
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromWriteByte
	xjmp L1079
L1078:
	.dbline 1436
; 		else
; 		   eepromWriteByte(4060+i, NULL);
	clr R18
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromWriteByte
L1079:
	.dbline 1437
; 		}
L1075:
	.dbline 1431
	inc R20
L1077:
	.dbline 1431
	cpi R20,16
	brlo L1074
X278:
	.dbline 1438
;  }
L1055:
	.dbline -2
L1052:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r writeToEeprom 12 c
	.dbsym r product 22 pc
	.dbsym r string_length 10 c
	.dbsym r i 20 c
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
	.dbline 1445
; 
; 
; }
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1447
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1447
	std y+17,R1
	std y+16,R0
	.dbline 1447
	clr R20
	clr R21
	.dbline 1448
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1449
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L1081
	ldi R25,>L1081
	movw R12,R24
	.dbline 1455
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  __flash char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1457
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L1083
	ldi R25,>L1083
	std y+9,R25
	std y+8,R24
	.dbline 1458
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 1459
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1461
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L1087
	ldi R25,>L1087
	std y+7,R25
	std y+6,R24
	.dbline 1462
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 1463
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1466
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1467
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1468
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1469
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1470
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1471
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1472
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1473
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1474
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1475
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1476
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1098
L1097:
	.dbline 1477
;  while (i < string_length_parameter){
	.dbline 1478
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
	.dbline 1479
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1480
; 	   }
L1098:
	.dbline 1477
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1097
X280:
	.dbline 1481
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1482
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1483
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1484
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1485
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1486
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1487
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1109
L1108:
	.dbline 1488
;  while (j < P40_ENTRIES){
	.dbline 1490
;  	  
; 	  WDR();
	wdr
	.dbline 1491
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
	.dbline 1492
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
	.dbline 1493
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
	.dbline 1494
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1112
L1111:
	.dbline 1495
; 	  while (i < string_length_entries[j]){
	.dbline 1496
;  	   		WDR();
	wdr
	.dbline 1497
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
	.dbline 1498
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1499
; 	   		}
L1112:
	.dbline 1495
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
	brge X283
	xjmp L1111
X283:
X281:
	.dbline 1500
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
	.dbline 1501
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1502
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1503
;  	  }
L1109:
	.dbline 1488
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X284
	xjmp L1108
X284:
X282:
	.dbline 1505
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1506
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1508
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1509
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
L1080:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_7B _MESSAGE_CREATOR_PARAMETER_7B fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_7B::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1514
; }
; /***************************************************************************************/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_7B(void)
; {
	.dbline 1515
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1516
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1517
;  __flash char *p = "Settings";
	ldi R24,<L1121
	ldi R25,>L1121
	movw R10,R24
	.dbline 1519
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1521
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1522
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1523
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1524
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1525
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1526
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1527
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1528
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1529
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 1530
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1132
L1131:
	.dbline 1531
;  while (i < string_length){
	.dbline 1532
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
	.dbline 1533
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1534
; 	   }
L1132:
	.dbline 1531
	cp R22,R20
	cpc R23,R21
	brlt L1131
X285:
	.dbline 1535
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1536
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1537
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1538
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1540
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1541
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
L1120:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_7B_RESPONSE _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE fV
; version_number -> R20
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_7B_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1546
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void)
; {
	.dbline 1547
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1548
;  char version_number = 2;
	.dbline 1549
;  __flash char *p = "Configuration";
	ldi R24,<L1144
	ldi R25,>L1144
	movw R10,R24
	.dbline 1551
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1553
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1554
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1555
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1556
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1149
L1148:
	.dbline 1558
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1559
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
	.dbline 1560
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1561
; 	   }
L1149:
	.dbline 1558
	cp R22,R20
	cpc R23,R21
	brlt L1148
X286:
	.dbline 1562
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1564
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1565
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
L1143:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r version_number 20 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_7C _MESSAGE_CREATOR_PARAMETER_7C fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_7C::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1570
; }
; /***************************************************************************************/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_7C(void)
; {
	.dbline 1571
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1572
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1573
;  __flash char *p = "Errors";
	ldi R24,<L1156
	ldi R25,>L1156
	movw R10,R24
	.dbline 1575
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1577
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1578
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1579
;  *(Current_Message + 2) = 0x0C;
	ldi R24,12
	sts _Current_Message+2,R24
	.dbline 1580
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1581
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1582
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1583
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1584
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1585
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 1586
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1167
L1166:
	.dbline 1587
;  while (i < string_length){
	.dbline 1588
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
	.dbline 1589
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1590
; 	   }
L1167:
	.dbline 1587
	cp R22,R20
	cpc R23,R21
	brlt L1166
X287:
	.dbline 1591
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1592
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1593
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1594
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1596
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1597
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
L1155:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_7C_RESPONSE _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE fV
; version_number -> R20
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_7C_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1602
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void)
; {
	.dbline 1603
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1604
;  char version_number = 2;
	.dbline 1605
;  __flash char *p = "Card Faults";
	ldi R24,<L1179
	ldi R25,>L1179
	movw R10,R24
	.dbline 1607
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1609
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1610
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1611
;  *(Current_Message + 2) = 0x0C;
	ldi R24,12
	sts _Current_Message+2,R24
	.dbline 1612
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1184
L1183:
	.dbline 1614
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1615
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
	.dbline 1616
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1617
; 	   }
L1184:
	.dbline 1614
	cp R22,R20
	cpc R23,R21
	brlt L1183
X288:
	.dbline 1618
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1620
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1621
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
L1178:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r version_number 20 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE fV
;              p -> R20,R21
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE::
	xcall push_xgsetF000
	sbiw R28,2
	.dbline -1
	.dbline 1626
; }
; /***********************************************************************
; */
; void MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 1627
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1628
;  __flash char *p = "V1.00";
	ldi R20,<L1191
	ldi R21,>L1191
	.dbline 1630
;  
;  string_length = cstrlen(p);
	movw R16,R20
	xcall _cstrlen
	movw R20,R16
	.dbline 1632
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1633
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1634
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 1635
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1196
L1195:
	.dbline 1637
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1638
;  	   if ((i == 0) && (FPGALetter == 0x0C))  	 		  *(Current_Message + 4 + i) = 0x43;
	cpi R22,0
	cpc R22,R23
	brne L1198
X289:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1198
X290:
	.dbline 1638
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,67
	std z+0,R24
	xjmp L1199
L1198:
	.dbline 1639
; 	   else if ((i == 0) && (FPGABuild < 10))		  	  *(Current_Message + 4 + i) = 0x30 + FPGABuild; 
	cpi R22,0
	cpc R22,R23
	brne L1201
X291:
	lds R24,_FPGABuild
	cpi R24,10
	brsh L1201
X292:
	.dbline 1639
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGABuild
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1202
L1201:
	.dbline 1640
; 	   else if (i == 0)    			  			 		  *(Current_Message + 4 + i) = 0x30;
	cpi R22,0
	cpc R22,R23
	brne L1204
X293:
	.dbline 1640
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1205
L1204:
	.dbline 1642
; 	   
; 	   else if ((i == 1) && (FPGALetter == 0x0C) && (FPGABuild < 10))	   *(Current_Message + 4 + i) = 0x30 + FPGABuild;
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L1207
X294:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1207
X295:
	lds R24,_FPGABuild
	cpi R24,10
	brsh L1207
X296:
	.dbline 1642
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGABuild
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1208
L1207:
	.dbline 1643
; 	   else if ((i == 1))	  			   	 		   		   	 		   *(Current_Message + 4 + i) = DOT;
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L1210
X297:
	.dbline 1643
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,46
	std z+0,R24
	xjmp L1211
L1210:
	.dbline 1644
; 	   else if (i == 1) 	  			   	 		   					   *(Current_Message + 4 + i) = DOT;
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L1213
X298:
	.dbline 1644
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,46
	std z+0,R24
	xjmp L1214
L1213:
	.dbline 1646
; 		
; 	   else if ((i == 2) && (FPGALetter == 0x0C))	   					   *(Current_Message + 4 + i) = DOT;
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne L1216
X299:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1216
X300:
	.dbline 1646
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,46
	std z+0,R24
	xjmp L1217
L1216:
	.dbline 1647
; 	   else if ((i == 2) && (FPGAMinor < 10))	  			   	 		   *(Current_Message + 4 + i) = 0x30 + FPGAMajor;
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne L1219
X301:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1219
X302:
	.dbline 1647
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMajor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1220
L1219:
	.dbline 1648
; 	   else if ((i == 2))	  			   	 		   					   *(Current_Message + 4 + i) = 0x30;
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne L1222
X303:
	.dbline 1648
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1223
L1222:
	.dbline 1650
; 	   	   	    
; 	   else if ((i == 3) && (FPGALetter == 0x0C) && (FPGAMajor < 10))	   *(Current_Message + 4 + i) = 0x30 + FPGAMajor;
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1225
X304:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1225
X305:
	lds R24,_FPGAMajor
	cpi R24,10
	brsh L1225
X306:
	.dbline 1650
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMajor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1226
L1225:
	.dbline 1651
; 	   else if ((i == 3) && (FPGAMinor < 10))	  			   	 		   *(Current_Message + 4 + i) = 0x30 + FPGAMinor;
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1228
X307:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1228
X308:
	.dbline 1651
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMinor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1229
L1228:
	.dbline 1652
; 	   else if (i == 3) 	  			   	 		   					   *(Current_Message + 4 + i) = 0x30;
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1231
X309:
	.dbline 1652
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1232
L1231:
	.dbline 1654
; 			
; 	   else if ((i == 4) && (FPGALetter == 0x0C) && (FPGAMinor < 10))	   *(Current_Message + 4 + i) = 0x30 + FPGAMinor;
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne L1234
X310:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1234
X311:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1234
X312:
	.dbline 1654
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMinor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1235
L1234:
	.dbline 1655
; 	   else if ((i == 4) && (FPGAMinor < 10))	  			   	 		   *(Current_Message + 4 + i) = NULL;
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne L1237
X313:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1237
X314:
	.dbline 1655
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1238
L1237:
	.dbline 1656
; 	   else if (i == 4) 	  			   	 		   					   *(Current_Message + 4 + i) = NULL;
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne L1240
X315:
	.dbline 1656
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1241
L1240:
	.dbline 1658
; 
; 	   else if ((i == 5) && (FPGALetter == 0x0C))	   					   *(Current_Message + 4 + i) = NULL;
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne L1243
X316:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1243
X317:
	.dbline 1658
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1244
L1243:
	.dbline 1659
; 	   else if (i == 5) 	  			   	 		   					   *(Current_Message + 3) = string_length - 1;
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne L1246
X318:
	.dbline 1659
	movw R24,R20
	sbiw R24,1
	sts _Current_Message+3,R24
L1246:
L1244:
L1241:
L1238:
L1235:
L1232:
L1229:
L1226:
L1223:
L1220:
L1217:
L1214:
L1211:
L1208:
L1205:
L1202:
L1199:
	.dbline 1661
;  
; 	  i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1662
; 	   }
L1196:
	.dbline 1637
	cp R22,R20
	cpc R23,R21
	brge X320
	xjmp L1195
X320:
X319:
	.dbline 1663
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1665
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1666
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
L1190:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF000
	.dbsym r p 20 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION fV
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1676
;  
; }
; /***************************************************************
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION(void)
; {
	.dbline 1677
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1678
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1679
;  __flash char *p = "FPGA Software Rev";
	ldi R24,<L1253
	ldi R25,>L1253
	movw R10,R24
	.dbline 1681
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1683
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1684
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1685
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 1686
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1687
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1688
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1689
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1690
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1691
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1692
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1264
L1263:
	.dbline 1693
;  while (i < string_length){
	.dbline 1694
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
	.dbline 1695
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1696
; 	   }
L1264:
	.dbline 1693
	cp R22,R20
	cpc R23,R21
	brlt L1263
X321:
	.dbline 1697
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1698
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1699
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1700
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1702
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1703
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
L1252:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION fV
;             p1 -> R20,R21
;             p2 -> R10,R11
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1713
; }
; 
; /***************************************************************
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; */
; void MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION(void)
; {
	.dbline 1714
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1715
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1716
;  __flash char *p2 = "AVR Software Rev";
	ldi R24,<L1276
	ldi R25,>L1276
	movw R10,R24
	.dbline 1717
;  __flash char *p1 = "Software Rev";
	ldi R20,<L1277
	ldi R21,>L1277
	.dbline 1720
;  __flash char *p;
;  
;  if (fpga_firmware_check == YES)
	lds R24,_fpga_firmware_check
	cpi R24,1
	brne L1278
X322:
	.dbline 1721
;  	p = p2;
	xjmp L1279
L1278:
	.dbline 1723
;  else
;  	p = p1;
	movw R10,R20
L1279:
	.dbline 1725
; 	 
;  string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1727
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1728
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1729
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1730
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1731
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1732
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1733
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1734
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1735
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1736
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1290
L1289:
	.dbline 1737
;  while (i < string_length){
	.dbline 1738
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
	.dbline 1739
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1740
; 	   }
L1290:
	.dbline 1737
	cp R22,R20
	cpc R23,R21
	brlt L1289
X323:
	.dbline 1741
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1742
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1743
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1744
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1746
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1747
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
L1275:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r p1 20 pc
	.dbsym r p2 10 pc
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6204A\Software\atmel\V107-N~1\Dashboard.c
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
_ParamOIDSNOFirmware::
	.blkb 4
	.dbsym e ParamOIDSNOFirmware _ParamOIDSNOFirmware S[.1]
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
_Current_Message_Parameter::
	.blkb 4
	.dbsym e Current_Message_Parameter _Current_Message_Parameter S[.1]
_Current_Message::
	.blkb 260
	.dbsym e Current_Message _Current_Message A[260:260]c
_FPGAMajor::
	.blkb 1
	.dbsym e FPGAMajor _FPGAMajor c
_FPGAMinor::
	.blkb 1
	.dbsym e FPGAMinor _FPGAMinor c
_FPGABuild::
	.blkb 1
	.dbsym e FPGABuild _FPGABuild c
_FPGALetter::
	.blkb 1
	.dbsym e FPGALetter _FPGALetter c
_productName::
	.blkb 16
	.dbsym e productName _productName A[16:16]c
_tone_generation::
	.blkb 1
	.dbsym e tone_generation _tone_generation c
	.area lit(rom, con, rel)
L1277:
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
L1276:
	.byte 'A,'V,'R,32,'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v
	.byte 0
L1253:
	.byte 'F,'P,'G,'A,32,'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e
	.byte 'v,0
L1191:
	.byte 'V,49,46,48,48,0
L1179:
	.byte 'C,'a,'r,'d,32,'F,'a,'u,'l,'t,'s,0
L1156:
	.byte 'E,'r,'r,'o,'r,'s,0
L1144:
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
L1121:
	.byte 'S,'e,'t,'t,'i,'n,'g,'s,0
L1087:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
L1083:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L1081:
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
L1053:
	.byte 57,50,54,50,0
; }
; 		
