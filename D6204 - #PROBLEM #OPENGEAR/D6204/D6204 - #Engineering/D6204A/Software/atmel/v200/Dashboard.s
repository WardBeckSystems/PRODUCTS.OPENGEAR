	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e restart_sent _restart_sent c
_alteraProgReady::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e alteraProgReady _alteraProgReady c
_alteraEraseComplete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e alteraEraseComplete _alteraEraseComplete c
_alteraProgStart::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e alteraProgStart _alteraProgStart c
_fpga_firmware_check::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e fpga_firmware_check _fpga_firmware_check c
_pfpga_firmware_check::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e pfpga_firmware_check _pfpga_firmware_check c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.byte 0,6
	.byte 1,5
	.byte 1,7
	.byte 1,2
	.byte 1,11
	.byte 1,9
	.byte 1,4
	.dbsym e Menu0OID_Message _Menu0OID_Message A[16:16]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,7
	.byte 'D,54
	.byte 50,48
	.byte 52,'A
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 50,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.byte 1,93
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
	.byte 'I,4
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
	.byte 3,2
	.byte 11,'F
	.byte 'P,'G
	.byte 'A,32
	.byte 'E,'r
	.byte 'r,'o
	.byte 'r,0
	.dbsym e Parameter21_Message _Parameter21_Message A[98:98]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e aes2_lock _aes2_lock c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_eq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e eq1_active _eq1_active c
_eq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e eq2_active _eq2_active c
_peq1_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e peq1_active _peq1_active c
_peq2_active::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
_calibration::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbsym e calibration _calibration c
_pcalibration::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
; unsigned char fpga_firmware_check = YES, pfpga_firmware_check = YES;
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
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, 0x30+SOFTWARE_BUILD, DOT, 0x30+SOFTWARE_MAJOR, 0x30+SOFTWARE_VERSION, NULL};
; 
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
; const char Parameter21_Message[] = {0x00, 2, 1, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 73, 4, 
; 							0x00, 0x00, 17, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chL, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x02, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x02, 11, chF, chP, chG, chA, SPACE, chE, chr, chr, cho, chr, NULL,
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
	breq X10
	xjmp L4
X10:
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
; 	else if (fpga_firmware_check != pfpga_firmware_check){
	lds R2,_pfpga_firmware_check
	lds R3,_fpga_firmware_check
	cp R3,R2
	breq L14
X5:
	.dbline 228
	.dbline 229
;  	   pfpga_firmware_check = fpga_firmware_check;
	mov R2,R3
	sts _pfpga_firmware_check,R2
	.dbline 230
; 	   signal_status_change = YES;
	ldi R24,1
	sts _signal_status_change,R24
	.dbline 231
; 	   }
	xjmp L15
L14:
	.dbline 232
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L16
X6:
	.dbline 232
	.dbline 233
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 234
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 235
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 236
; 	   }
	xjmp L17
L16:
	.dbline 238
; 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L18
X7:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L18
X8:
	.dbline 238
	.dbline 239
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,4
	brne L20
X9:
	.dbline 240
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L21
L20:
	.dbline 242
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L21:
	.dbline 243
; 	   }
L18:
L17:
L15:
L13:
L11:
L9:
L7:
	.dbline 244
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
	.dbline 251
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 254
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 255
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 256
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
	.dbline 258
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 259
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 260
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
	.dbline 262
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 263
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 264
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
	.dbline 266
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 267
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 268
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
	.dbline 270
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 271
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 272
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
	.dbline 274
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,16
	.dbline 275
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 276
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
	.dbline 278
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,8
	.dbline 279
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 280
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
	.dbline 282
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,14
	.dbline 283
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 284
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
	.dbline 286
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,12
	.dbline 287
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 288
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
	.dbline 290
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,36
	.dbline 291
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 292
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
	.dbline 294
;    
;    temp = sizeof(ParamOIDSNOFirmware_Message);
	ldi R20,34
	.dbline 295
;    ParamOIDSNOFirmware.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDSNOFirmware+1,R3
	sts _ParamOIDSNOFirmware,R2
	.dbline 296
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
	.dbline 298
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,98
	.dbline 299
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 300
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
	.dbline 302
; 
;    temp = sizeof(Parameter22_Message);
	ldi R20,46
	.dbline 303
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 304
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
	.dbline 306
; 
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 307
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 308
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
	.dbline 310
; 
;    temp = sizeof(Parameter32_Message);
	ldi R20,47
	.dbline 311
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 312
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
	.dbline 314
; 
;    temp = sizeof(Parameter34_Message);
	ldi R20,78
	.dbline 315
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 316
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
	.dbline 318
; 
;    temp = sizeof(Parameter35_Message);
	ldi R20,52
	.dbline 319
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 320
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
	.dbline 322
; 
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 323
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 324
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
	.dbline 326
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 327
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 328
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
	.dbline 330
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 331
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 332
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
	.dbline 334
;    
;    WDR();
	wdr
	.dbline 336
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 337
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 338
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
	.dbline 340
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 341
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 342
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
	.dbline 344
;    
;    WDR();
	wdr
	.dbline 346
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,38
	.dbline 347
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 348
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
	.dbline 350
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 351
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 352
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
	.dbline 354
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 355
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 356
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
	.dbline 358
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 359
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 360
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
	.dbline 362
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 363
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 364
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
	.dbline 366
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 367
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 368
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
	.dbline 370
;  	   
;    FPGALetter = getFPGASoftwareRevisionLetter();
	xcall _getFPGASoftwareRevisionLetter
	mov R10,R16
	sts _FPGALetter,R10
	.dbline 371
;    FPGABuild = getFPGASoftwareRevisionBuild();
	xcall _getFPGASoftwareRevisionBuild
	mov R10,R16
	sts _FPGABuild,R10
	.dbline 372
;    FPGAMajor = getFPGASoftwareRevisionMajor();
	xcall _getFPGASoftwareRevisionMajor
	mov R10,R16
	sts _FPGAMajor,R10
	.dbline 373
;    FPGAMinor = getFPGASoftwareRevisionMinor();
	xcall _getFPGASoftwareRevisionMinor
	mov R10,R16
	sts _FPGAMinor,R10
	.dbline -2
L22:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 378
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 379
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X32
	xjmp L52
X32:
X11:
	.dbline 379
	.dbline 380
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 382
; 	   //if ((frame_count == 0) && (start_parameter_dump == NO)){
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X33
	xjmp L54
X33:
X12:
	lds R2,_restart_sent
	tst R2
	brne L54
X13:
	.dbline 382
	.dbline 384
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 385
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 386
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 388
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 389
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 390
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
	.dbline 392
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
	.dbline 395
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 396
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 397
; 	   	  }
	xjmp L53
L54:
	.dbline 398
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X34
	xjmp L57
X34:
X14:
	lds R2,_restore_start
	tst R2
	breq X35
	xjmp L57
X35:
X15:
	.dbline 398
	.dbline 399
;     		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 401
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 402
; 			COM_ACTIVITY_LED_ON;
	sbi 0xe,4
	.dbline 404
; 	   	  
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X36
	xjmp L59
X36:
X16:
	.dbline 404
	.dbline 405
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 407
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 408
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
	.dbline 410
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
	.dbline 411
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
	.dbline 413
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
	.dbline 415
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L68
X17:
	.dbline 415
	.dbline 416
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
	.dbline 417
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
	.dbline 418
; 			   	  }
	xjmp L60
L68:
	.dbline 419
; 			   else{
	.dbline 420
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
	.dbline 421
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
	.dbline 422
; 			   	  }
	.dbline 423
; 			   }
	xjmp L60
L59:
	.dbline 424
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X37
	xjmp L78
X37:
X18:
	.dbline 424
	.dbline 425
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 426
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 427
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 428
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
	.dbline 430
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
	.dbline 431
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
	.dbline 433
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
	.dbline 435
; 		 		 // value
; 				 if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L87
X19:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L87
X20:
	.dbline 435
	.dbline 436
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
	.dbline 437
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
	.dbline 438
; 			   	 	}
	xjmp L79
L87:
	.dbline 439
; 				 else if ((fpga_firmware_check == ERROR) && (smpte_alarm_enabled)){  
	lds R2,_fpga_firmware_check
	tst R2
	brne L93
X21:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L93
X22:
	.dbline 439
	.dbline 440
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
	.dbline 441
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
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
	.dbline 442
; 			   	 	}
	xjmp L79
L93:
	.dbline 443
; 				 else{
	.dbline 444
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
	.dbline 445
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
	.dbline 446
; 			   	 	}
	.dbline 447
; 			     }
	xjmp L79
L78:
	.dbline 448
; 			else if (parameter_refresh == TONE_GENERATION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X38
	xjmp L103
X38:
X23:
	.dbline 448
	.dbline 449
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 451
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 452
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
	.dbline 454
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
	.dbline 455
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
	.dbline 457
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
	.dbline 459
; 		 	   // value
; 		 	   if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L112
X24:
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
	.dbline 462
; 			   	  }
	xjmp L104
L112:
	.dbline 463
; 			   else{
	.dbline 464
; 			      tone_generation = NO;
	clr R2
	sts _tone_generation,R2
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
	.dbline 467
; 			   	  }
	.dbline 468
; 			   }
	xjmp L104
L103:
	.dbline 469
; 			else if (parameter_refresh == CALIBRATION){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X39
	xjmp L122
X39:
X25:
	.dbline 469
	.dbline 470
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 472
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 473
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
	.dbline 475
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
	.dbline 476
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
	.dbline 478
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
	.dbline 480
; 		 	   // value
; 		 	   if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L131
X26:
	.dbline 480
	.dbline 481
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
	.dbline 482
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
	.dbline 483
; 			   	  }
	xjmp L123
L131:
	.dbline 484
; 			   else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L137
X27:
	.dbline 484
	.dbline 485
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
	.dbline 486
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
	.dbline 487
; 			   	  }
	xjmp L123
L137:
	.dbline 488
; 			   else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L143
X28:
	.dbline 488
	.dbline 489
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
	.dbline 490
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
	.dbline 491
; 			   	  }
	xjmp L123
L143:
	.dbline 492
; 			   else{  
	.dbline 493
; 			      calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 494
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
	.dbline 495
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
	.dbline 496
; 			   	  }
	.dbline 497
; 			   }
	xjmp L123
L122:
	.dbline 498
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X40
	xjmp L153
X40:
X29:
	.dbline 498
	.dbline 499
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 500
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 501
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
	.dbline 503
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
	.dbline 504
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
	.dbline 506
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
	.dbline 508
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L162
X30:
	.dbline 508
	.dbline 509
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
	.dbline 510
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
	.dbline 511
; 			   	  }
	xjmp L163
L162:
	.dbline 512
; 			   else{
	.dbline 513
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
	.dbline 514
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
	.dbline 515
; 			   	  }
L163:
	.dbline 516
; 			   }
L153:
L123:
L104:
L79:
L60:
	.dbline 518
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 519
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 521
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
	.dbline 523
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 524
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 526
; 	   
; 	   		}
	xjmp L53
L57:
	.dbline 527
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L53
X31:
	.dbline 527
	.dbline 528
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 530
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 531
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 533
; 	   
; 			}
	.dbline 535
; 	   
; 	}
	xjmp L53
L52:
	.dbline 536
;  else{
	.dbline 537
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 538
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0xe,4
	.dbline 539
; 	 }
L53:
	.dbline -2
L51:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1057:
	.word `L1000
	.word `L1028
	.word `L1049
	.word `L992
	.word `L175
	.word `L178
	.word `L185
	.word `L193
	.word `L175
	.word `L321
	.word `L599
	.word `L175
	.word `L175
	.word `L175
	.word `L175
	.word `L175
	.word `L916
	.word `L926
	.word `L950
	.word `L970
	.word `L175
	.word `L175
	.word `L994
	.word `L996
	.word `L998
	.area text(rom, con, rel)
;      MOB_index -> R20
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgsetF03C
	mov R20,R16
	sbiw R28,9
	.dbline -1
	.dbline 543
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 544
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 545
;  switch(message_type){
	lds R22,_message_type
	clr R23
	cpi R22,64
	ldi R30,0
	cpc R23,R30
	brge X205
	xjmp L175
X205:
X41:
	ldi R24,88
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brge X206
	xjmp L175
X206:
X42:
	ldi R24,<L1057
	ldi R25,>L1057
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
X43:
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
	.dbline 545
L178:
	.dbline 548
;  	case CANMSG_GET_NUMPARAMS:
; 		 //parameter_dump_started = YES;
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 550
; 		 
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 551
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 552
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 555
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
	.dbline 557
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
	.dbline 558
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
	.dbline 561
; 		 
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 563
; 		 
; 		 break;
	xjmp L176
L185:
	.dbline 565
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 566
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 568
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
	brne L186
X44:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L186
X45:
	.dbline 568
	.dbline 569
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
	.dbline 570
; 			mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 571
; 			}
	xjmp L176
L186:
	.dbline 572
; 		 else{
	.dbline 574
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 575
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 577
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
	.dbline 578
; 		 	 }
	.dbline 579
; 		 break;
	xjmp L176
L193:
	.dbline 581
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 582
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 583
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
	brne L194
X46:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L194
X47:
	.dbline 583
	.dbline 584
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
	.dbline 585
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 586
; 		 	}
	xjmp L176
L194:
	.dbline 587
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
	brne L200
X48:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L200
X49:
	.dbline 587
	.dbline 588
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
	.dbline 589
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 590
; 		 	}
	xjmp L176
L200:
	.dbline 591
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
	brne L206
X50:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L206
X51:
	.dbline 591
	.dbline 592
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
	.dbline 593
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 594
; 		 	}
	xjmp L176
L206:
	.dbline 595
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
	brne L212
X52:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L212
X53:
	.dbline 595
	.dbline 596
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
	.dbline 597
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 598
; 		 	}
	xjmp L176
L212:
	.dbline 599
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
	brne L218
X54:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L218
X55:
	.dbline 599
	.dbline 600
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
	.dbline 601
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 602
; 		 	}
	xjmp L176
L218:
	.dbline 603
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
	brne L224
X56:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L224
X57:
	.dbline 603
	.dbline 604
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
	.dbline 605
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 606
; 		 	}
	xjmp L176
L224:
	.dbline 607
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
	brne L230
X58:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L230
X59:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 609
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 610
; 		 	}
	xjmp L176
L230:
	.dbline 611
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
	breq X207
	xjmp L236
X207:
X60:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L236
X61:
	.dbline 611
	.dbline 612
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L242
X62:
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
L242:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 618
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 620
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X208
	xjmp L176
X208:
X63:
	.dbline 621
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 622
; 		 	}
	xjmp L176
L236:
	.dbline 623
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
	breq X209
	xjmp L246
X209:
X64:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L246
X65:
	.dbline 623
	.dbline 624
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L252
X66:
	.dbline 624
	.dbline 625
; 			  	 MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION
	.dbline 626
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 627
; 				 }
L252:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 630
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 632
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X210
	xjmp L176
X210:
X67:
	.dbline 633
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 634
; 		 	}
	xjmp L176
L246:
	.dbline 635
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
	brne L256
X68:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L256
X69:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 637
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 638
; 		 	}
	xjmp L176
L256:
	.dbline 639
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
	brne L262
X70:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L262
X71:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 641
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 642
; 		 	}
	xjmp L176
L262:
	.dbline 643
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
	brne L268
X72:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L268
X73:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 645
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 646
; 		 	}
	xjmp L176
L268:
	.dbline 647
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
	brne L274
X74:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L274
X75:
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
	mov R10,R16
	sts _frame_count,R10
	.dbline 649
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 650
; 		 	}
	xjmp L176
L274:
	.dbline 651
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
	breq X211
	xjmp L280
X211:
X76:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L280
X77:
	.dbline 651
	.dbline 652
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L286
X78:
	.dbline 652
	.dbline 653
; 			  	 MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION();
	xcall _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION
	.dbline 654
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 655
; 				 }
L286:
	.dbline 657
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
	.dbline 658
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 660
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X212
	xjmp L176
X212:
X79:
	.dbline 661
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 662
; 		 	}
	xjmp L176
L280:
	.dbline 663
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
	breq X213
	xjmp L290
X213:
X80:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L290
X81:
	.dbline 663
	.dbline 664
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L296
X82:
	.dbline 664
	.dbline 665
; 			  	 MESSAGE_CREATOR_PARAMETER_7B();
	xcall _MESSAGE_CREATOR_PARAMETER_7B
	.dbline 666
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 667
; 				 }
L296:
	.dbline 669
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
	.dbline 670
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 672
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X214
	xjmp L176
X214:
X83:
	.dbline 673
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 674
; 		 	}
	xjmp L176
L290:
	.dbline 675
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
	breq X215
	xjmp L300
X215:
X84:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L300
X85:
	.dbline 675
	.dbline 676
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L306
X86:
	.dbline 676
	.dbline 677
; 			  	 MESSAGE_CREATOR_PARAMETER_7C();
	xcall _MESSAGE_CREATOR_PARAMETER_7C
	.dbline 678
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 679
; 				 }
L306:
	.dbline 681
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
	.dbline 682
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 684
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X216
	xjmp L176
X216:
X87:
	.dbline 685
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 686
; 		 	}
	xjmp L176
L300:
	.dbline 687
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
	breq X217
	xjmp L310
X217:
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L310
X89:
	.dbline 687
	.dbline 688
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L316
X90:
	.dbline 688
	.dbline 689
; 			  	 MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
	.dbline 690
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 691
; 				 }
L316:
	.dbline 693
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
	.dbline 694
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 696
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X218
	xjmp L176
X218:
X91:
	.dbline 697
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 698
; 		 	}
	xjmp L176
L310:
	.dbline 699
;  		 else{
	.dbline 701
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 702
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 704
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
	.dbline 705
; 		 	 }
	.dbline 707
; 			 
; 		 break;
	xjmp L176
L321:
	.dbline 709
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 710
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 711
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
	breq X219
	xjmp L322
X219:
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X220
	xjmp L322
X220:
X93:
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
	.dbline 717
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
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L339
X94:
	.dbline 721
	.dbline 722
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
	.dbline 723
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
	.dbline 724
; 			   }
	xjmp L176
L339:
	.dbline 725
; 			else{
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
	.dbline 728
; 			   }
	.dbline 729
; 			}
	xjmp L176
L322:
	.dbline 730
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
	breq X221
	xjmp L349
X221:
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X222
	xjmp L349
X222:
X96:
	.dbline 730
	.dbline 731
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 732
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 733
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 735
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
	.dbline 736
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
	.dbline 738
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
	.dbline 740
; 		 	// value
; 			if ((aes1_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L366
X97:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L366
X98:
	.dbline 740
	.dbline 741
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
	.dbline 742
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
	.dbline 743
; 			   }
	xjmp L176
L366:
	.dbline 744
; 		    else if ((fpga_firmware_check == ERROR) && (smpte_alarm_enabled)){  
	lds R2,_fpga_firmware_check
	tst R2
	brne L372
X99:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L372
X100:
	.dbline 744
	.dbline 745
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
	.dbline 746
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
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
	.dbline 747
; 			   	 	}
	xjmp L176
L372:
	.dbline 748
; 			else{
	.dbline 749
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
	.dbline 750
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
	.dbline 751
; 			   }
	.dbline 752
; 			}
	xjmp L176
L349:
	.dbline 754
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
	breq X223
	xjmp L382
X223:
X101:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X224
	xjmp L382
X224:
X102:
	.dbline 754
	.dbline 755
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 756
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 757
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 759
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
	.dbline 760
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
	.dbline 762
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 764
; 		 	// value
; 		 	if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L399
X103:
	.dbline 764
	.dbline 765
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
	.dbline 766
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
	.dbline 767
; 			   }
	xjmp L176
L399:
	.dbline 768
; 			else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L405
X104:
	.dbline 768
	.dbline 769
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
	.dbline 770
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
	.dbline 771
; 			   }
	xjmp L176
L405:
	.dbline 772
; 			else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L411
X105:
	.dbline 772
	.dbline 773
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
	.dbline 774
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
	.dbline 775
; 			   }
	xjmp L176
L411:
	.dbline 776
; 			else{  
	.dbline 777
; 			   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 778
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
	.dbline 779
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
	.dbline 780
; 			   }
	.dbline 782
; 			
; 			}
	xjmp L176
L382:
	.dbline 783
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
	breq X225
	xjmp L421
X225:
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X226
	xjmp L421
X226:
X107:
	.dbline 783
	.dbline 784
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 785
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 786
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 788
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
	.dbline 789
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
	.dbline 791
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 793
; 		 	// value
; 		 	if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L438
X108:
	.dbline 793
	.dbline 794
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
	.dbline 795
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
	.dbline 796
; 			   }
	xjmp L176
L438:
	.dbline 797
; 			else{
	.dbline 798
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 799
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
	.dbline 800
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
	.dbline 801
; 			   }
	.dbline 802
; 			}
	xjmp L176
L421:
	.dbline 803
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
	breq X227
	xjmp L448
X227:
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X228
	xjmp L448
X228:
X110:
	.dbline 803
	.dbline 804
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 805
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 806
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 808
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
	.dbline 809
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
	.dbline 811
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 813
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
	.dbline 814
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
	.dbline 815
; 			}
	xjmp L176
L448:
	.dbline 817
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
	breq X229
	xjmp L469
X229:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X230
	xjmp L469
X230:
X112:
	.dbline 817
	.dbline 818
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 819
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 820
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 822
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
	.dbline 823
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
	.dbline 825
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 827
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L486
X113:
	.dbline 827
	.dbline 828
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
	.dbline 829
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
	.dbline 830
; 			   }
	xjmp L176
L486:
	.dbline 831
; 			else{
	.dbline 832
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
	.dbline 833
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
	.dbline 834
; 			   }
	.dbline 835
; 			}
	xjmp L176
L469:
	.dbline 836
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
	breq X231
	xjmp L496
X231:
X114:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X232
	xjmp L496
X232:
X115:
	.dbline 836
	.dbline 837
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 838
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 839
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 841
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
	.dbline 842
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
	.dbline 844
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 846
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
	.dbline 847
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
	.dbline 848
; 			}
	xjmp L176
L496:
	.dbline 850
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
	breq X233
	xjmp L517
X233:
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X234
	xjmp L517
X234:
X117:
	.dbline 850
	.dbline 851
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 852
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 853
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 855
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
	.dbline 856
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
	.dbline 858
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 860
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
	.dbline 861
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
	.dbline 862
; 			}
	xjmp L176
L517:
	.dbline 863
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
	breq X235
	xjmp L538
X235:
X118:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L538
X119:
	.dbline 863
	.dbline 864
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L544
X120:
	.dbline 864
	.dbline 865
; 			  	 MESSAGE_CREATOR_PARAMETER_7B_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_7B_RESPONSE
	.dbline 866
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 867
; 				 }
L544:
	.dbline 869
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
	.dbline 870
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 872
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X236
	xjmp L176
X236:
X121:
	.dbline 873
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 874
; 		 	}
	xjmp L176
L538:
	.dbline 875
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
	breq X237
	xjmp L548
X237:
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L548
X123:
	.dbline 875
	.dbline 876
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L554
X124:
	.dbline 876
	.dbline 877
; 			  	 MESSAGE_CREATOR_PARAMETER_7C_RESPONSE();
	xcall _MESSAGE_CREATOR_PARAMETER_7C_RESPONSE
	.dbline 878
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 879
; 				 }
L554:
	.dbline 881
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
	.dbline 882
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 884
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X238
	xjmp L176
X238:
X125:
	.dbline 885
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 886
; 		 	}
	xjmp L176
L548:
	.dbline 888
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
	brne L558
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L558
X127:
	.dbline 888
	.dbline 889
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
	.dbline 890
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 891
; 		 	  }
	xjmp L176
L558:
	.dbline 892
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
	brne L564
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L564
X129:
	.dbline 892
	.dbline 893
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
	.dbline 894
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 895
; 		 	  }
	xjmp L176
L564:
	.dbline 896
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
	brne L570
X130:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L570
X131:
	.dbline 896
	.dbline 897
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
	.dbline 898
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 899
; 		 	  }
	xjmp L176
L570:
	.dbline 900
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
	brne L576
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L576
X133:
	.dbline 900
	.dbline 901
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
	.dbline 902
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 903
; 		 	  }
	xjmp L176
L576:
	.dbline 904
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
	brne L582
X134:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L582
X135:
	.dbline 904
	.dbline 905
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
	.dbline 906
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 907
; 		 	  }
	xjmp L176
L582:
	.dbline 908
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
	breq X239
	xjmp L588
X239:
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L588
X137:
	.dbline 908
	.dbline 909
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L594
X138:
	.dbline 909
	.dbline 910
; 			  	 MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE();
	xcall _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE
	.dbline 911
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 912
; 				 }
L594:
	.dbline 914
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
	.dbline 915
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 917
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X240
	xjmp L176
X240:
X139:
	.dbline 918
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 919
; 		 	}
	xjmp L176
L588:
	.dbline 920
;  		 else{
	.dbline 922
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 923
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 925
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
	.dbline 926
; 		 	 }
	.dbline 927
; 		 break;
	xjmp L176
L599:
	.dbline 929
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 930
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 931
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
	breq X241
	xjmp L600
X241:
X140:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X242
	xjmp L600
X242:
X141:
	.dbline 931
	.dbline 932
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 933
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 934
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 936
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
	.dbline 937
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
	.dbline 939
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
	.dbline 941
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
	.dbline 942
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
	.dbline 943
; 			}
	xjmp L176
L600:
	.dbline 944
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
	breq X243
	xjmp L625
X243:
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X244
	xjmp L625
X244:
X143:
	.dbline 944
	.dbline 945
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 946
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 947
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 949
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
	.dbline 950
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
	.dbline 952
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 954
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
	.dbline 955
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
	.dbline 956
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
	.dbline 957
; 			}
	xjmp L176
L625:
	.dbline 958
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
	breq X245
	xjmp L652
X245:
X144:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X246
	xjmp L652
X246:
X145:
	.dbline 958
	.dbline 959
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 960
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 961
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 963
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
	.dbline 964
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
	.dbline 966
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 968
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
	.dbline 969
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
	.dbline 970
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
	.dbline 971
; 			}
	xjmp L176
L652:
	.dbline 972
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
	breq X247
	xjmp L679
X247:
X146:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X248
	xjmp L679
X248:
X147:
	.dbline 972
	.dbline 973
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 974
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 975
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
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
	.dbline 978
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
	.dbline 980
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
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
	.dbline 983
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
	.dbline 984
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
	.dbline 985
; 			}
	xjmp L176
L679:
	.dbline 986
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
	breq X249
	xjmp L706
X249:
X148:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X250
	xjmp L706
X250:
X149:
	.dbline 986
	.dbline 987
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 988
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 989
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 991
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
	.dbline 992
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
	.dbline 994
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 996
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X251
	xjmp L723
X251:
X150:
	.dbline 996
	.dbline 997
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
	brne L725
X151:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L725
X152:
	.dbline 997
	.dbline 998
; 		 	   calibration = DISABLED;
	clr R2
	sts _calibration,R2
	.dbline 999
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
	.dbline 1000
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
	.dbline 1001
; 			   }
	xjmp L176
L725:
	.dbline 1002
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
	brne L735
X153:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L735
X154:
	.dbline 1002
	.dbline 1003
; 			   calibration = CAL_20DBFS;
	ldi R24,1
	sts _calibration,R24
	.dbline 1004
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
	.dbline 1005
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
	.dbline 1006
; 			   }
	xjmp L176
L735:
	.dbline 1007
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
	brne L745
X155:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L745
X156:
	.dbline 1007
	.dbline 1008
; 			   calibration = CAL_18DBFS;
	ldi R24,2
	sts _calibration,R24
	.dbline 1009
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
	.dbline 1010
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
	.dbline 1011
; 			   }
	xjmp L176
L745:
	.dbline 1012
; 			 else{
	.dbline 1013
; 		 	   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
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
	.dbline 1016
; 			   }
	.dbline 1017
; 			 }
	xjmp L176
L723:
	.dbline 1018
; 			else{
	.dbline 1019
; 			  if (calibration == DISABLED){  // AES1 SELECTOR
	lds R2,_calibration
	tst R2
	brne L759
X157:
	.dbline 1019
	.dbline 1020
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
	.dbline 1021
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
	.dbline 1022
; 			   }
	xjmp L176
L759:
	.dbline 1023
; 			  else if (calibration == CAL_20DBFS){
	lds R24,_calibration
	cpi R24,1
	brne L765
X158:
	.dbline 1023
	.dbline 1024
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
	.dbline 1025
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
	.dbline 1026
; 			   }
	xjmp L176
L765:
	.dbline 1027
; 			  else if (calibration == CAL_18DBFS){
	lds R24,_calibration
	cpi R24,2
	brne L771
X159:
	.dbline 1027
	.dbline 1028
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
	.dbline 1029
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
	.dbline 1030
; 			   }
	xjmp L176
L771:
	.dbline 1031
; 			  else{  
	.dbline 1032
; 			   calibration = CAL_12DBFS;
	ldi R24,3
	sts _calibration,R24
	.dbline 1033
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
	.dbline 1034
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
	.dbline 1035
; 			   }
	.dbline 1036
; 			 }
	.dbline 1037
; 			}
	xjmp L176
L706:
	.dbline 1038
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
	breq X252
	xjmp L781
X252:
X160:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X253
	xjmp L781
X253:
X161:
	.dbline 1038
	.dbline 1039
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1040
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1041
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1043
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
	.dbline 1044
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
	.dbline 1046
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1048
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X254
	xjmp L798
X254:
X162:
	.dbline 1048
	.dbline 1049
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
	brne L800
X163:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L800
X164:
	.dbline 1049
	.dbline 1050
; 		 	   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 1051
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
	.dbline 1052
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
	.dbline 1053
; 			   }
	xjmp L176
L800:
	.dbline 1054
; 			 else{
	.dbline 1055
; 			   tone_generation = YES;
	ldi R24,1
	sts _tone_generation,R24
	.dbline 1056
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
	.dbline 1059
; 			 }
	xjmp L176
L798:
	.dbline 1060
; 			else{
	.dbline 1061
; 			  if (tone_generation == YES){
	lds R24,_tone_generation
	cpi R24,1
	brne L814
X165:
	.dbline 1061
	.dbline 1062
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
	.dbline 1063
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
	.dbline 1064
; 			   }
	xjmp L176
L814:
	.dbline 1065
; 			  else{
	.dbline 1066
; 			   tone_generation = NO;
	clr R2
	sts _tone_generation,R2
	.dbline 1067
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
	.dbline 1068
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
	.dbline 1069
; 			   }
	.dbline 1070
; 			  }
	.dbline 1071
; 			}
	xjmp L176
L781:
	.dbline 1072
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
	breq X255
	xjmp L824
X255:
X166:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X256
	xjmp L824
X256:
X167:
	.dbline 1072
	.dbline 1073
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1074
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1075
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1077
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
	.dbline 1078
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
	.dbline 1080
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1082
; 		 	// value
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X257
	xjmp L841
X257:
X168:
	.dbline 1082
	.dbline 1083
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
	brne L843
X169:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L843
X170:
	.dbline 1083
	.dbline 1084
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 1085
; 			   peq1_active = NO;
	sts _peq1_active,R2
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
	.dbline 1088
; 			   }
	xjmp L176
L843:
	.dbline 1089
; 			 else{
	.dbline 1090
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 1091
; 			   peq1_active = YES;
	sts _peq1_active,R24
	.dbline 1092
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
	.dbline 1095
; 			  }
	xjmp L176
L841:
	.dbline 1096
; 			else{
	.dbline 1097
; 			 if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L857
X171:
	.dbline 1097
	.dbline 1098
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
	.dbline 1099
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
	.dbline 1100
; 			   }
	xjmp L176
L857:
	.dbline 1101
; 			 else{
	.dbline 1102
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
	.dbline 1103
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
	.dbline 1104
; 			   }
	.dbline 1105
; 			 }
	.dbline 1106
; 			}
	xjmp L176
L824:
	.dbline 1107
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
	breq X258
	xjmp L867
X258:
X172:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X259
	xjmp L867
X259:
X173:
	.dbline 1107
	.dbline 1108
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1109
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1110
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1112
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
	.dbline 1113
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
	.dbline 1115
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1117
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
	.dbline 1118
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
	.dbline 1119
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
	.dbline 1120
; 			}
	xjmp L176
L867:
	.dbline 1121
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
	breq X260
	xjmp L894
X260:
X174:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X261
	xjmp L894
X261:
X175:
	.dbline 1121
	.dbline 1122
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1123
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1124
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1126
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
	.dbline 1127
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
	.dbline 1129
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
	.dbline 1131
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
	.dbline 1132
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
	.dbline 1133
; 			}
	xjmp L176
L894:
	.dbline 1134
; 		 else{
	.dbline 1136
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1137
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1139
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
	.dbline 1140
; 		 	 }
	.dbline 1141
; 		 break;
	xjmp L176
L916:
	.dbline 1144
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1145
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1146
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
	brne L917
X176:
	.dbline 1146
	.dbline 1147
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
	.dbline 1148
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1149
; 		 	}
	xjmp L176
L917:
	.dbline 1150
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
	brne L921
X177:
	.dbline 1150
	.dbline 1151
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
	.dbline 1152
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1153
; 		 	}
	xjmp L176
L921:
	.dbline 1154
; 		 else{
	.dbline 1156
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1157
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1159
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
	.dbline 1161
; 		 	 
; 			 }
	.dbline 1162
; 		 break;
	xjmp L176
L926:
	.dbline 1164
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1165
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1166
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1167
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1169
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
	brne L927
X178:
	.dbline 1169
	.dbline 1171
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
	.dbline 1173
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
	.dbline 1175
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
	.dbline 1176
; 			}
	xjmp L176
L927:
	.dbline 1177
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
	brne L938
X179:
	.dbline 1177
	.dbline 1179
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
	.dbline 1181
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
	.dbline 1183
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
	.dbline 1184
; 			}
	xjmp L176
L938:
	.dbline 1186
; 		 
; 		 else{
	.dbline 1188
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1189
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1191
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
	.dbline 1193
; 		 	 
; 			 }
	.dbline 1194
; 		 break;
	xjmp L176
L950:
	.dbline 1196
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1197
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1198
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
	brne L951
X180:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L951
X181:
	.dbline 1198
	.dbline 1199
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
	.dbline 1200
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1201
; 		 	}
	xjmp L176
L951:
	.dbline 1202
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
	brne L957
X182:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L957
X183:
	.dbline 1202
	.dbline 1203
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
	.dbline 1204
; 			mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1205
; 		 	}
	xjmp L176
L957:
	.dbline 1206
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
	brne L963
X184:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L963
X185:
	.dbline 1206
	.dbline 1207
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
	.dbline 1208
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1209
; 		 	}
	xjmp L176
L963:
	.dbline 1210
; 		 else{
	.dbline 1212
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1213
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1215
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
	.dbline 1216
; 		 	 }
	.dbline 1217
; 		 break;
	xjmp L176
L970:
	.dbline 1219
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1220
; 		 COM_ERROR_LED_OFF;
	cbi 0xe,5
	.dbline 1221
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
	brne L971
X186:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L971
X187:
	.dbline 1221
	.dbline 1222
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
	.dbline 1223
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1224
; 		 	}
	xjmp L176
L971:
	.dbline 1225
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
	brne L977
X188:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L977
X189:
	.dbline 1225
	.dbline 1226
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
	.dbline 1227
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1228
; 		 	}
	xjmp L176
L977:
	.dbline 1229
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
	breq X262
	xjmp L983
X262:
X190:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X263
	xjmp L983
X263:
X191:
	.dbline 1229
	.dbline 1230
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L989
X192:
	.dbline 1231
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
	xjmp L990
L989:
	.dbline 1233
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
L990:
	.dbline 1234
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R20
	.dbline 1235
; 		 	}
	xjmp L176
L983:
	.dbline 1236
; 		 else{
	.dbline 1238
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1239
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1241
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
	.dbline 1243
; 		 	 
; 			 } 
	.dbline 1244
; 		 break;
	xjmp L176
L992:
	.dbline 1246
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1247
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1248
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1250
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
	.dbline 1251
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1252
; 		 break;
	xjmp L176
L994:
	.dbline 1254
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1256
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1257
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1259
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
	.dbline 1260
; 		 break;
	xjmp L176
L996:
	.dbline 1262
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1264
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1265
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1267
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
	.dbline 1268
; 		 break;
	xjmp L176
L998:
	.dbline 1270
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1272
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1273
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1275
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
	.dbline 1276
; 		 break;
	xjmp L176
L1000:
	.dbline 1278
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1279
; 		 if (MOB_index == 0xFF){
	cpi R20,255
	breq X264
	xjmp L176
X264:
X193:
	.dbline 1279
	.dbline 1280
; 		 	if (getCANFileUploadType() == 0){
	xcall _getCANFileUploadType
	mov R10,R16
	tst R16
	brne L1003
X194:
	.dbline 1280
	.dbline 1281
; 		 	   length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1282
; 		 	   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1283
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
	.dbline 1284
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
	.dbline 1285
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
	.dbline 1286
; 		 	   reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1287
; 		 	   upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1288
; 			} else if ((alteraProgReady == NO) && (alteraEraseComplete == NO) && (alteraProgStart == NO)){
	xjmp L176
L1003:
	.dbline 1288
	lds R2,_alteraProgReady
	tst R2
	breq X265
	xjmp L1010
X265:
X195:
	lds R2,_alteraEraseComplete
	tst R2
	breq X266
	xjmp L1010
X266:
X196:
	lds R2,_alteraProgStart
	tst R2
	breq X267
	xjmp L1010
X267:
X197:
	.dbline 1288
	.dbline 1289
; 		 	   if (getCANFileUploadCompatibility()){
	xcall _getCANFileUploadCompatibility
	mov R10,R16
	tst R16
	breq L1012
X198:
	.dbline 1289
	.dbline 1290
; 			   	  length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1291
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1292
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
	.dbline 1293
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
	.dbline 1294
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
	.dbline 1296
; 		 	   	  //asMain();
; 			   	  alteraProgReady = YES;
	ldi R24,1
	sts _alteraProgReady,R24
	.dbline 1297
; 			   } else {
	xjmp L176
L1012:
	.dbline 1297
	.dbline 1298
;    	 		   	  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1299
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1300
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
	.dbline 1301
; 			   }
	.dbline 1302
; 			} else if (alteraEraseComplete == YES){
	xjmp L176
L1010:
	.dbline 1302
	lds R24,_alteraEraseComplete
	cpi R24,1
	brne L1020
X199:
	.dbline 1302
	.dbline 1303
; 		 	   length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1304
; 		 	   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1305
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
	.dbline 1307
; 			   //asMain();
; 			   alteraProgStart = YES;
	ldi R24,1
	sts _alteraProgStart,R24
	.dbline 1308
; 			} else {
	xjmp L176
L1020:
	.dbline 1308
	.dbline 1309
; 			  length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1310
; 		 	   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1311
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
	.dbline 1312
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
	.dbline 1313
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
	.dbline 1315
; 		 	   //asMain();
; 			}
	.dbline 1316
; 		 }
	.dbline 1317
; 		 break;
	xjmp L176
L1028:
	.dbline 1319
; 	case CANMSG_UPGRADE_PAGE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1320
; 		 if (MOB_index == 0xFF){
	cpi R20,255
	breq X268
	xjmp L176
X268:
X200:
	.dbline 1320
	.dbline 1321
; 		 	if ((getCANFileUploadType()) == (getFileUploadBufferFileType())){
	xcall _getCANFileUploadType
	mov R10,R16
	xcall _getFileUploadBufferFileType
	mov R12,R16
	cp R10,R16
	breq X269
	xjmp L176
X269:
X201:
	.dbline 1321
	.dbline 1322
; 		 	   if (getCANUploadVerifyFailure() == 0){
	xcall _getCANUploadVerifyFailure
	mov R10,R16
	tst R16
	breq X270
	xjmp L1033
X270:
X202:
	.dbline 1322
	.dbline 1323
; 			   	  length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1324
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1325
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
	.dbline 1326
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
	.dbline 1327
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
	.dbline 1328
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
	.dbline 1330
; 			   	   //setFileUploadBufferPageNumber();
; 			   } else {
	xjmp L176
L1033:
	.dbline 1330
	.dbline 1331
; 			   	  length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1332
; 		 	   	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1333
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
	.dbline 1334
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
	.dbline 1335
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
	.dbline 1336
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
	.dbline 1338
; 			   	   //setFileUploadBufferPageNumber();
; 			   }
	.dbline 1339
; 			}
	.dbline 1340
; 		 }
	.dbline 1341
; 		 break;
	xjmp L176
L1049:
	.dbline 1343
; 	case CANMSG_VERIFY_UPGRADE:
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1344
; 		length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1345
; 		frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1346
; 		alteraProgStart = NO;
	sts _alteraProgStart,R2
	.dbline 1347
; 		alteraProgReady = NO;
	sts _alteraProgReady,R2
	.dbline 1348
; 		alteraEraseComplete = NO;
	sts _alteraEraseComplete,R2
	.dbline 1349
; 		if ((checkCANUploadFileCRCOK()) && (getCANUploadVerifyFailure() == 0))
	xcall _checkCANUploadFileCRCOK
	mov R10,R16
	tst R16
	breq L1050
X203:
	xcall _getCANUploadVerifyFailure
	mov R10,R16
	tst R16
	brne L1050
X204:
	.dbline 1351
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
	xjmp L1051
L1050:
	.dbline 1353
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
L1051:
	.dbline 1354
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
	.dbline 1355
; 		asProgramDone();
	xcall _asProgramDone
	.dbline 1356
; 		clearCANFileUploadHeader();
	xcall _clearCANFileUploadHeader
	.dbline 1357
; 		break;
	xjmp L176
L175:
	.dbline 1359
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1361
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1362
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1364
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
	.dbline 1365
; 		}
L176:
	.dbline -2
L174:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgsetF03C
	.dbsym r MOB_index 20 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1369
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1371
; 	
;  eepromWriteByte(100, 0xAA);
	ldi R18,170
	ldi R16,100
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1373
;  
;  WDR();
	wdr
	.dbline 1375
;  
;  eepromWriteByte(11, smpte_alarm_enabled);      // how the voiceover is mixed
	lds R18,_smpte_alarm_enabled
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1377
;  
;  WDR();
	wdr
	.dbline 1379
;  
;  eepromWriteByte(13, calibration);      // how the voiceover is mixed
	lds R18,_calibration
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1381
;  
;  WDR();
	wdr
	.dbline 1383
;  
;  eepromWriteByte(14, tone_generation);  // dim level1
	lds R18,_tone_generation
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1385
;  
;  WDR();
	wdr
	.dbline -2
L1058:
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
	.dbline 1389
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1391
;  #ifdef WARD_BECK
;  __flash char *product = "D6204A";
	ldi R22,<L1060
	ldi R23,>L1060
	.dbline 1400
;  #endif
;  #ifdef COBALT
;  __flash char *product = "9262";
;  #endif
;  #ifdef ROSS_VIDEO
;  __flash char *product = "DAC-8416";
;  #endif
;  
;  unsigned char string_length, i, writeToEeprom = NO;
	clr R12
	.dbline 1402
;  
;  string_length = cstrlen(product);
	movw R16,R22
	xcall _cstrlen
	mov R10,R16
	.dbline 1404
;  
;  if (eepromReadByte(100) == 0xAA){
	ldi R16,100
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	breq X280
	xjmp L1061
X280:
X271:
	.dbline 1404
	.dbline 1406
;  	
; 	for (i=0; i<16; i++){
	clr R20
	xjmp L1066
L1063:
	.dbline 1406
	.dbline 1407
; 		WDR();
	wdr
	.dbline 1408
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
	breq L1067
X272:
	.dbline 1409
; 		   writeToEeprom = YES;
	clr R12
	inc R12
L1067:
	.dbline 1410
; 		}
L1064:
	.dbline 1406
	inc R20
L1066:
	.dbline 1406
	cpi R20,16
	brlo L1063
X273:
	.dbline 1412
; 	
; 	if (writeToEeprom == YES){
	mov R24,R12
	cpi R24,1
	brne L1069
X274:
	.dbline 1412
	.dbline 1413
; 	   for (i = 0; i < 16; i++){
	clr R20
	xjmp L1074
L1071:
	.dbline 1413
	.dbline 1414
; 		   WDR(); 
	wdr
	.dbline 1415
; 		   if (i < string_length)
	cp R20,R10
	brsh L1075
X275:
	.dbline 1416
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
	xjmp L1076
L1075:
	.dbline 1418
; 		   else
; 		   	   eepromWriteByte(4060+i, NULL);
	clr R18
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromWriteByte
L1076:
	.dbline 1419
; 		   }
L1072:
	.dbline 1413
	inc R20
L1074:
	.dbline 1413
	cpi R20,16
	brlo L1071
X276:
	.dbline 1420
; 	}
L1069:
	.dbline 1422
;  	
; 	WDR();
	wdr
	.dbline 1424
; 	
; 	smpte_alarm_enabled = eepromReadByte(11);
	ldi R16,11
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	sts _smpte_alarm_enabled,R12
	.dbline 1425
; 	calibration  = 	eepromReadByte(13);
	ldi R16,13
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	sts _calibration,R12
	.dbline 1426
;  	tone_generation = eepromReadByte(14);
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R12,R16
	sts _tone_generation,R12
	.dbline 1427
;     for (i=0; i<16; i++){
	clr R20
	xjmp L1080
L1077:
	.dbline 1427
	.dbline 1428
; 		WDR();
	wdr
	.dbline 1429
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
	.dbline 1430
; 		}
L1078:
	.dbline 1427
	inc R20
L1080:
	.dbline 1427
	cpi R20,16
	brlo L1077
X277:
	.dbline 1431
;  } else{
	xjmp L1062
L1061:
	.dbline 1431
	.dbline 1432
;     eepromWriteByte(100, 0xAA);
	ldi R18,170
	ldi R16,100
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1433
;     eepromWriteByte(14, tone_generation);
	lds R18,_tone_generation
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1434
; 	eepromWriteByte(11, smpte_alarm_enabled);
	lds R18,_smpte_alarm_enabled
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1435
; 	eepromWriteByte(13, calibration);
	lds R18,_calibration
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1436
;  	WDR();
	wdr
	.dbline 1437
; 	for (i = 0; i < 16; i++){
	clr R20
	xjmp L1084
L1081:
	.dbline 1437
	.dbline 1438
; 		WDR(); 
	wdr
	.dbline 1439
; 		if (i < string_length)
	cp R20,R10
	brsh L1085
X278:
	.dbline 1440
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
	xjmp L1086
L1085:
	.dbline 1442
; 		else
; 		   eepromWriteByte(4060+i, NULL);
	clr R18
	mov R16,R20
	clr R17
	subi R16,36  ; offset = 4060
	sbci R17,240
	xcall _eepromWriteByte
L1086:
	.dbline 1443
; 		}
L1082:
	.dbline 1437
	inc R20
L1084:
	.dbline 1437
	cpi R20,16
	brlo L1081
X279:
	.dbline 1444
;  }
L1062:
	.dbline -2
L1059:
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
	.dbline 1451
; 
; 
; }
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1453
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1453
	std y+17,R1
	std y+16,R0
	.dbline 1453
	clr R20
	clr R21
	.dbline 1454
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1455
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L1088
	ldi R25,>L1088
	movw R12,R24
	.dbline 1461
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  __flash char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1463
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L1090
	ldi R25,>L1090
	std y+9,R25
	std y+8,R24
	.dbline 1464
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 1465
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1467
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L1094
	ldi R25,>L1094
	std y+7,R25
	std y+6,R24
	.dbline 1468
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 1469
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1472
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1473
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1474
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1475
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1476
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1477
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1478
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1479
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1480
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1481
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1482
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1105
L1104:
	.dbline 1483
;  while (i < string_length_parameter){
	.dbline 1484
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
	.dbline 1485
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1486
; 	   }
L1105:
	.dbline 1483
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1104
X281:
	.dbline 1487
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1488
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1489
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1490
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1491
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1492
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1493
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1116
L1115:
	.dbline 1494
;  while (j < P40_ENTRIES){
	.dbline 1496
;  	  
; 	  WDR();
	wdr
	.dbline 1497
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
	.dbline 1498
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
	.dbline 1499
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
	.dbline 1500
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1119
L1118:
	.dbline 1501
; 	  while (i < string_length_entries[j]){
	.dbline 1502
;  	   		WDR();
	wdr
	.dbline 1503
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
	.dbline 1504
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1505
; 	   		}
L1119:
	.dbline 1501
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
	brge X284
	xjmp L1118
X284:
X282:
	.dbline 1506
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
	.dbline 1507
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1508
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1509
;  	  }
L1116:
	.dbline 1494
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X285
	xjmp L1115
X285:
X283:
	.dbline 1511
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1512
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1514
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1515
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
L1087:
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
	.dbline 1520
; }
; /***************************************************************************************/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_7B(void)
; {
	.dbline 1521
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1522
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1523
;  __flash char *p = "Settings";
	ldi R24,<L1128
	ldi R25,>L1128
	movw R10,R24
	.dbline 1525
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1527
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1528
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1529
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1530
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1531
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1532
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1533
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1534
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1535
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 1536
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1139
L1138:
	.dbline 1537
;  while (i < string_length){
	.dbline 1538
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
	.dbline 1539
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1540
; 	   }
L1139:
	.dbline 1537
	cp R22,R20
	cpc R23,R21
	brlt L1138
X286:
	.dbline 1541
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1542
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1543
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1544
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1546
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1547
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
L1127:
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
	.dbline 1552
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_7B_RESPONSE(void)
; {
	.dbline 1553
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1554
;  char version_number = 2;
	.dbline 1555
;  __flash char *p = "Configuration";
	ldi R24,<L1151
	ldi R25,>L1151
	movw R10,R24
	.dbline 1557
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1559
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1560
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1561
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1562
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1156
L1155:
	.dbline 1564
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1565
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
	.dbline 1566
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1567
; 	   }
L1156:
	.dbline 1564
	cp R22,R20
	cpc R23,R21
	brlt L1155
X287:
	.dbline 1568
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1570
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1571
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
L1150:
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
	.dbline 1576
; }
; /***************************************************************************************/
; #define P52_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_7C(void)
; {
	.dbline 1577
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1578
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1579
;  __flash char *p = "Errors";
	ldi R24,<L1163
	ldi R25,>L1163
	movw R10,R24
	.dbline 1581
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1583
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1584
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1585
;  *(Current_Message + 2) = 0x0C;
	ldi R24,12
	sts _Current_Message+2,R24
	.dbline 1586
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1587
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1588
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1589
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1590
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1591
;  *(Current_Message + 9) = WIDGET_TITLE_HEADER;
	ldi R24,10
	sts _Current_Message+9,R24
	.dbline 1592
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1174
L1173:
	.dbline 1593
;  while (i < string_length){
	.dbline 1594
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
	.dbline 1595
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1596
; 	   }
L1174:
	.dbline 1593
	cp R22,R20
	cpc R23,R21
	brlt L1173
X288:
	.dbline 1597
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1598
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1599
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1600
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1602
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1603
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
L1162:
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
	.dbline 1608
; }
; 
; /******************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_7C_RESPONSE(void)
; {
	.dbline 1609
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1610
;  char version_number = 2;
	.dbline 1611
;  __flash char *p = "Card Faults";
	ldi R24,<L1186
	ldi R25,>L1186
	movw R10,R24
	.dbline 1613
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1615
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1616
;  *(Current_Message + 1) = 0x07;
	ldi R24,7
	sts _Current_Message+1,R24
	.dbline 1617
;  *(Current_Message + 2) = 0x0C;
	ldi R24,12
	sts _Current_Message+2,R24
	.dbline 1618
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1191
L1190:
	.dbline 1620
;  //*(Current_Message + 4) = "www.ward-beck.com";
;  while (i < string_length){
	.dbline 1621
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
	.dbline 1622
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1623
; 	   }
L1191:
	.dbline 1620
	cp R22,R20
	cpc R23,R21
	brlt L1190
X289:
	.dbline 1624
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1626
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1627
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
L1185:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r version_number 20 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE _MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE fV
;             p1 -> R12,R13
;             p2 -> R20,R21
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1632
; }
; /***********************************************************************
; */
; void MESSAGE_CREATOR_FPGA_SOFTWARE_REVISION_RESPONSE(void)
; {
	.dbline 1633
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1634
;  __flash char *p2 = "V1.00";
	ldi R20,<L1198
	ldi R21,>L1198
	.dbline 1635
;  __flash char *p1 = "Error";
	ldi R24,<L1199
	ldi R25,>L1199
	movw R12,R24
	.dbline 1638
;  __flash char *p;
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1639
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1640
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 1642
;  
;  if (FPGABuild > 0){
	ldi R24,0
	lds R2,_FPGABuild
	cp R24,R2
	brlo X323
	xjmp L1202
X323:
X290:
	.dbline 1642
	.dbline 1643
;  	p = p2;
	movw R10,R20
	.dbline 1644
;  	string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1645
;     *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1206
L1205:
	.dbline 1648
; 
;  	//*(Current_Message + 4) = "www.ward-beck.com";
; 	while (i < string_length){
	.dbline 1649
;  	   if ((i == 0) && (FPGALetter == 0x0C))  	 		  *(Current_Message + 4 + i) = 0x43;
	cpi R22,0
	cpc R22,R23
	brne L1208
X291:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1208
X292:
	.dbline 1649
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,67
	std z+0,R24
	xjmp L1209
L1208:
	.dbline 1650
; 	   else if ((i == 0) && (FPGABuild < 10))		  	  *(Current_Message + 4 + i) = 0x30 + FPGABuild; 
	cpi R22,0
	cpc R22,R23
	brne L1211
X293:
	lds R24,_FPGABuild
	cpi R24,10
	brsh L1211
X294:
	.dbline 1650
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGABuild
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1212
L1211:
	.dbline 1651
; 	   else if (i == 0)    			  			 		  *(Current_Message + 4 + i) = 0x30;
	cpi R22,0
	cpc R22,R23
	brne L1214
X295:
	.dbline 1651
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1215
L1214:
	.dbline 1653
; 	   
; 	   else if ((i == 1) && (FPGALetter == 0x0C) && (FPGABuild < 10))	   *(Current_Message + 4 + i) = 0x30 + FPGABuild;
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L1217
X296:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1217
X297:
	lds R24,_FPGABuild
	cpi R24,10
	brsh L1217
X298:
	.dbline 1653
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGABuild
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1218
L1217:
	.dbline 1654
; 	   else if ((i == 1))	  			   	 		   		   	 		   *(Current_Message + 4 + i) = DOT;
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L1220
X299:
	.dbline 1654
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,46
	std z+0,R24
	xjmp L1221
L1220:
	.dbline 1655
; 	   else if (i == 1) 	  			   	 		   					   *(Current_Message + 4 + i) = DOT;
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L1223
X300:
	.dbline 1655
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,46
	std z+0,R24
	xjmp L1224
L1223:
	.dbline 1657
; 		
; 	   else if ((i == 2) && (FPGALetter == 0x0C))	   					   *(Current_Message + 4 + i) = DOT;
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne L1226
X301:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1226
X302:
	.dbline 1657
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,46
	std z+0,R24
	xjmp L1227
L1226:
	.dbline 1658
; 	   else if ((i == 2) && (FPGAMinor < 10))	  			   	 		   *(Current_Message + 4 + i) = 0x30 + FPGAMajor;
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne L1229
X303:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1229
X304:
	.dbline 1658
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMajor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1230
L1229:
	.dbline 1659
; 	   else if ((i == 2))	  			   	 		   					   *(Current_Message + 4 + i) = 0x30;
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	brne L1232
X305:
	.dbline 1659
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1233
L1232:
	.dbline 1661
; 	   	   	    
; 	   else if ((i == 3) && (FPGALetter == 0x0C) && (FPGAMajor < 10))	   *(Current_Message + 4 + i) = 0x30 + FPGAMajor;
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1235
X306:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1235
X307:
	lds R24,_FPGAMajor
	cpi R24,10
	brsh L1235
X308:
	.dbline 1661
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMajor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1236
L1235:
	.dbline 1662
; 	   else if ((i == 3) && (FPGAMinor < 10))	  			   	 		   *(Current_Message + 4 + i) = 0x30 + FPGAMinor;
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1238
X309:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1238
X310:
	.dbline 1662
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMinor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1239
L1238:
	.dbline 1663
; 	   else if (i == 3) 	  			   	 		   					   *(Current_Message + 4 + i) = 0x30;
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne L1241
X311:
	.dbline 1663
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,48
	std z+0,R24
	xjmp L1242
L1241:
	.dbline 1665
; 			
; 	   else if ((i == 4) && (FPGALetter == 0x0C) && (FPGAMinor < 10))	   *(Current_Message + 4 + i) = 0x30 + FPGAMinor;
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne L1244
X312:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1244
X313:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1244
X314:
	.dbline 1665
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_FPGAMinor
	subi R24,208    ; addi 48
	std z+0,R24
	xjmp L1245
L1244:
	.dbline 1666
; 	   else if ((i == 4) && (FPGAMinor < 10))	  			   	 		   *(Current_Message + 4 + i) = NULL;
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne L1247
X315:
	lds R24,_FPGAMinor
	cpi R24,10
	brsh L1247
X316:
	.dbline 1666
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1248
L1247:
	.dbline 1667
; 	   else if (i == 4) 	  			   	 		   					   *(Current_Message + 4 + i) = NULL;
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne L1250
X317:
	.dbline 1667
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1251
L1250:
	.dbline 1669
; 
; 	   else if ((i == 5) && (FPGALetter == 0x0C))	   					   *(Current_Message + 4 + i) = NULL;
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne L1253
X318:
	lds R24,_FPGALetter
	cpi R24,12
	brne L1253
X319:
	.dbline 1669
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	xjmp L1254
L1253:
	.dbline 1670
; 	   else if (i == 5) 	  			   	 		   					   *(Current_Message + 3) = string_length - 1;
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne L1256
X320:
	.dbline 1670
	movw R24,R20
	sbiw R24,1
	sts _Current_Message+3,R24
L1256:
L1254:
L1251:
L1248:
L1245:
L1242:
L1239:
L1236:
L1233:
L1230:
L1227:
L1224:
L1221:
L1218:
L1215:
L1212:
L1209:
	.dbline 1672
;  
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1673
; 	}
L1206:
	.dbline 1648
	cp R22,R20
	cpc R23,R21
	brge X324
	xjmp L1205
X324:
X321:
	.dbline 1674
;  } else {
	xjmp L1203
L1202:
	.dbline 1674
	.dbline 1675
;    p = p1;
	movw R10,R12
	.dbline 1676
;    string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1677
;    *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1261
L1260:
	.dbline 1678
;    while (i < string_length){
	.dbline 1679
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
	.dbline 1680
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1681
; 	   }
L1261:
	.dbline 1678
	cp R22,R20
	cpc R23,R21
	brlt L1260
X322:
	.dbline 1683
;    
;  }
L1203:
	.dbline 1685
;  
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1687
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1688
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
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
L1197:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r p1 12 pc
	.dbsym r p2 20 pc
	.dbsym r p 10 pc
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
	.dbline 1698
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
	.dbline 1699
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1700
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1701
;  __flash char *p = "FPGA Software Rev";
	ldi R24,<L1268
	ldi R25,>L1268
	movw R10,R24
	.dbline 1703
;  
;  string_length = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R20,R16
	.dbline 1705
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1706
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1707
;  *(Current_Message + 2) = 0x09;
	ldi R24,9
	sts _Current_Message+2,R24
	.dbline 1708
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1709
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1710
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1711
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1712
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1713
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1714
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1279
L1278:
	.dbline 1715
;  while (i < string_length){
	.dbline 1716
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
	.dbline 1717
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1718
; 	   }
L1279:
	.dbline 1715
	cp R22,R20
	cpc R23,R21
	brlt L1278
X325:
	.dbline 1719
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1720
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1721
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1722
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1724
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1725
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
L1267:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION _MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION fV
;             p1 -> R10,R11
;             p2 -> R20,R21
; version_number -> R12
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_MAIN_SOFTWARE_REVISION::
	xcall push_xgsetF03C
	sbiw R28,2
	.dbline -1
	.dbline 1735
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
	.dbline 1736
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1737
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1738
;  __flash char *p2 = "AVR Software Rev";
	ldi R20,<L1291
	ldi R21,>L1291
	.dbline 1739
;  __flash char *p1 = "Software Rev";
	.dbline 1742
;  __flash char *p;
;  
;  p = p2;
	movw R10,R20
	.dbline 1744
;   
;  string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1746
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1747
;  *(Current_Message + 1) = 0x01;
	ldi R24,1
	sts _Current_Message+1,R24
	.dbline 1748
;  *(Current_Message + 2) = 0x0B;
	ldi R24,11
	sts _Current_Message+2,R24
	.dbline 1749
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1750
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1751
;  *(Current_Message + 6) = STRING_PARAM_SIZE;
	ldi R24,1
	sts _Current_Message+6,R24
	.dbline 1752
;  *(Current_Message + 7) = ACCESS_READWRITE;
	sts _Current_Message+7,R24
	.dbline 1753
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1754
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	sts _Current_Message+9,R24
	.dbline 1755
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1303
L1302:
	.dbline 1756
;  while (i < string_length){
	.dbline 1757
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
	.dbline 1758
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1759
; 	   }
L1303:
	.dbline 1756
	cp R22,R20
	cpc R23,R21
	brlt L1302
X326:
	.dbline 1760
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1761
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1762
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1763
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1765
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1766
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
L1290:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF03C
	.dbsym r p1 10 pc
	.dbsym r p2 20 pc
	.dbsym r version_number 12 c
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6204A\Software\atmel\V108-N~1\Dashboard.c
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
L1292:
	.byte 'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v,0
L1291:
	.byte 'A,'V,'R,32,'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e,'v
	.byte 0
L1268:
	.byte 'F,'P,'G,'A,32,'S,'o,'f,'t,'w,'a,'r,'e,32,'R,'e
	.byte 'v,0
L1199:
	.byte 'E,'r,'r,'o,'r,0
L1198:
	.byte 'V,49,46,48,48,0
L1186:
	.byte 'C,'a,'r,'d,32,'F,'a,'u,'l,'t,'s,0
L1163:
	.byte 'E,'r,'r,'o,'r,'s,0
L1151:
	.byte 'C,'o,'n,'f,'i,'g,'u,'r,'a,'t,'i,'o,'n,0
L1128:
	.byte 'S,'e,'t,'t,'i,'n,'g,'s,0
L1094:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
L1090:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L1088:
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
L1060:
	.byte 'D,54,50,48,52,'A,0
; }
; 		
