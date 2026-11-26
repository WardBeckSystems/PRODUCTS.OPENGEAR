	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e create_message _create_message c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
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
	.byte 51,'A
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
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
	.byte 3,2
	.byte 3,3
	.byte 3,5
	.byte 3,1
	.dbsym e Menu2OID_Message _Menu2OID_Message A[14:14]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,4
	.byte 4,0
	.byte 3,2
	.byte 3,3
	.byte 3,5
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
	.byte 0,9
	.byte 2,2
	.byte 1,5
	.byte 1,11
	.byte 1,7
	.byte 3,1
	.byte 3,2
	.byte 3,3
	.byte 1,4
	.byte 1,2
	.byte 2,1
	.byte 4,0
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[26:26]kc
_ParamName_Message::
	.byte 0,1
	.byte 7,34
	.byte 'A,'n
	.byte 'a,'l
	.byte 'o,'g
	.byte 32,'t
	.byte 'o,32
	.byte 'D,'i
	.byte 'g,'i
	.byte 't,'a
	.byte 'l,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'C,'o
	.byte 'n,'v
	.byte 'e,'r
	.byte 't,'e
	.byte 'r,0
	.dbsym e ParamName_Message _ParamName_Message A[38:38]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,51
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.blkb 2
	.area idata
	.byte 'S,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e ParamSoftwareRev_Message _ParamSoftwareRev_Message A[10:10]c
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
	.byte 17,'R
	.byte 'e,'f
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
	.byte 2,1
	.byte 19,'R
	.byte 'e,'f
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
	.area lit(rom, con, rel)
_Parameter22_Message::
	.byte 0,2
	.byte 2,42
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 10,'R
	.byte 'e,'f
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e save_settings _save_settings c
	.area lit(rom, con, rel)
_Parameter33_Message::
	.byte 0,3
	.byte 3,'K
	.byte 2,2
	.byte 2,1
	.byte 0,9
	.byte 10,'R
	.byte 'e,'f
	.byte 'e,'r
	.byte 'e,'n
	.byte 'c,'e
	.byte 0,2
	.byte 55,4
	.byte 0,0
	.byte 12,'F
	.byte 'r,'a
	.byte 'm,'e
	.byte 32,'R
	.byte 'e,'f
	.byte 32,49
	.byte 0,0
	.byte 1,12
	.byte 'F,'r
	.byte 'a,'m
	.byte 'e,32
	.byte 'R,'e
	.byte 'f,32
	.byte 50,0
	.byte 0,2
	.byte 9,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,0
	.byte 0,3
	.byte 9,'I
	.byte 'n,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,0
	.dbsym e Parameter33_Message _Parameter33_Message A[78:78]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_reference::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e reference _reference c
_preference::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e preference _preference c
	.area lit(rom, con, rel)
_Parameter32_Message::
	.byte 0,3
	.byte 2,'T
	.byte 2,2
	.byte 2,1
	.byte 0,9
	.byte 25,'I
	.byte 'n,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'R,'e
	.byte 'f,32
	.byte 'S,'a
	.byte 'm,'p
	.byte 'l,'e
	.byte 32,'R
	.byte 'a,'t
	.byte 'e,0
	.byte 2,49
	.byte 5,0
	.byte 0,6
	.byte 51,50
	.byte 'k,'H
	.byte 'z,0
	.byte 0,1
	.byte 8,52
	.byte 52,46
	.byte 49,'k
	.byte 'H,'z
	.byte 0,0
	.byte 2,6
	.byte 52,56
	.byte 'k,'H
	.byte 'z,0
	.byte 0,3
	.byte 6,57
	.byte 54,'k
	.byte 'H,'z
	.byte 0,0
	.byte 4,7
	.byte 49,57
	.byte 50,'k
	.byte 'H,'z
	.byte 0
	.dbsym e Parameter32_Message _Parameter32_Message A[87:87]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_sample_rate::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e sample_rate _sample_rate c
_psample_rate::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e psample_rate _psample_rate c
_send_parameter_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbsym e send_parameter_change _send_parameter_change c
	.area lit(rom, con, rel)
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 202
; // Dashboard.c
; 
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CANmsg.h"
; #include "CAN.h"
; #include "Dashboard.h"
; 
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
; 
; unsigned char dashboard_enabled = YES;
; unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; unsigned char parameter_tx_complete = NO;
; unsigned char smpte_alarm_enabled = NO;
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; 
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; 
; #ifdef WARD_BECK
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO3, chA, NULL};
; #endif
; 
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 9, chA, chD, chC, DASH, NO8, NO4, NO3, NO2, NULL};
; #endif
; 
; #ifdef COBALT
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chC, cho, chb, cha, chl, cht, SPACE, chD, chi, chg, chi, cht, cha, chl, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 5, NO9, NO3, NO4, NO5, NULL};
; #endif
; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 2, 0x02, 0x01, 0x02, 0x02};
; #ifdef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 6, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05, 0x03, 0x01, 3,6}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05, 3,6};
; extern unsigned char slot_address; 
; #endif
; #ifndef DEBUG
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05, 0x03, 0x01,}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 4, 4,0, 0x03, 2, 0x03, 0x03, 0x03, 0x05,}; 
; #endif
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; #ifndef DEBUG
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 9, 
; 	  	   					   	 		2,2, 0x01, 0x05, 0x01, 0x0B, 0x01, 0x07, 
; 										0x03, 0x01, 0x03, 0x02,
; 										3,3, 0x01, 0x04, 1,2, 0x02, 0x01, 4,0, };
; #endif										 
; #ifdef DEBUG
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 
; 	  	   					   	 		2,2, 0x01, 0x05, 0x01, 0x0B, 0x01, 0x07, 
; 										3,6, 0x03, 0x01, 0x03, 0x02,
; 										3,3, 0x01, 0x04, 1,2, 0x02, 0x01, 4,0, }; 
; #endif
; //char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; //	 					    0x03, 0x03, 0x03, 0x04}; 
; 
; const char ParamName_Message[] = {0x00, 0x01, 0x07, 34, 
; 	 					 chA, chn, cha, chl, cho, chg, SPACE, 
; 						 cht, cho, SPACE, chD, chi, chg, chi, cht, cha, chl, SPACE,
; 						 chA, chu, chd, chi, cho, SPACE,
; 						 chC, cho, chn, chv, che, chr, cht, che, chr, NULL};
; 							
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 6, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, chS, NULL};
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
; 							0x00, 0x00, 17, chR, che, chf, SPACE, chI, chn, chp, chu, cht, SPACE, chL, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x01, 19, chR, che, chf, SPACE, chI, chn, chp, chu, cht, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							};
; 							
; unsigned char signal_status_change = NO;
; 
; // AES1 
; const char Parameter22_Message[] = {0x00, 2, 2, 42, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chR, che, chf, SPACE, chI, chn ,chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 23, 2, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL};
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
; // REFERENCE 
; const char Parameter33_Message[] = {0x00, 0x03, 0x03, 75, 0x02,INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 10, chR, che, chf, che, chr, che, chn, chc, che, NULL, 
; 							CHOICE_CONSTRAINT, 55, 4, 
; 							0x00, 0x00, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO1, NULL,
; 							0x00, 0x01, 12, chF, chr, cha, chm, che, SPACE, chR, che, chf, SPACE, NO2, NULL,
; 							0x00, 0x02, 9, chE, chx, cht, che, chr, chn, cha, chl, NULL, 
; 							0x00, 0x03, 9, chI, chn, cht, che, chr, chn, cha, chl, NULL, 
; 							};
; 
; unsigned char reference =0, preference = 0xFF;
; 							
; // REFERENCE 
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 84, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 25, chI, chn, cht, che, chr, chn, cha, chl, SPACE, chR, che, chf, SPACE, chS, cha, chm, chp, chl, che, SPACE, chR, cha, cht, che, NULL, 
; 							CHOICE_CONSTRAINT, 49, 5, 
; 							0x00, 0x00, 6, NO3, NO2, chk, chH, chz, NULL, 
; 							0x00, 0x01, 8, NO4, NO4, DOT, NO1, chk, chH, chz, NULL, 
; 							0x00, 0x02, 6, NO4, NO8, chk, chH, chz, NULL,
; 							0x00, 0x03, 6, NO9, NO6, chk, chH, chz, NULL,
; 							0x00, 0x04, 7, NO1, NO9, NO2, chk, chH, chz, NULL
; 							};
; 
; unsigned char sample_rate = 0, psample_rate = 0xFF;
; 							
; unsigned char send_parameter_change = YES;
; 
; // AD RESULT 
; const char Parameter36_Message[] = {0x00, 3, 6, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chD, SPACE, chR, che, chs, chu, chl, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x03, 0xff, 0,1};
; 
; 		
; MultiFrameMessage Parameter21, Parameter22, Parameter31;
; MultiFrameMessage Parameter32, Parameter36, Parameter33;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
; MultiFrameMessage MenuName, MenuName0, MenuName1;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; MultiFrameMessage ParamName, ParameterName;
; 
; void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void);
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_21(void);
; void MESSAGE_CREATOR_PARAMETER_40(void);
; void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
; void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; 
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; 
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 203
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X8
	xjmp L4
X8:
X0:
	.dbline 203
	.dbline 205
;  	//if (Astatus != pAstatus){
; 	if (Astatus_change == YES){
	lds R24,_Astatus_change
	cpi R24,1
	brne L6
X1:
	.dbline 205
	.dbline 206
;  	   Astatus_change = NO;
	clr R2
	sts _Astatus_change,R2
	.dbline 207
; 	   parameter_refresh = AES1_LOCK;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 208
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 210
; 	   //pAstatus = Astatus;
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 213
; 	   //send_parameter_change = YES;
; 	   //lock_status_changed = YES;
; 	   }
	xjmp L7
L6:
	.dbline 214
; 	else if (reference != preference){
	lds R2,_preference
	lds R3,_reference
	cp R3,R2
	breq L8
X2:
	.dbline 214
	.dbline 215
;  	   parameter_refresh = REFERENCE;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 216
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 217
; 	   preference = reference;
	mov R2,R3
	sts _preference,R2
	.dbline 219
; 	   //send_parameter_change = YES;
; 	   }
	xjmp L9
L8:
	.dbline 221
;  	//else if (sample_rate != psample_rate){
; 	else if (sample_rate_change == YES){
	lds R24,_sample_rate_change
	cpi R24,1
	brne L10
X3:
	.dbline 221
	.dbline 222
; 	   sample_rate_change = NO;
	clr R2
	sts _sample_rate_change,R2
	.dbline 223
; 	   parameter_refresh = SAMPLE_RATE;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 224
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 228
; 	   //psample_rate = sample_rate;
; 	   //if (reference_sel == INTERNAL_REF)
; 	   //	  reset_adc = YES;
; 	   }
	xjmp L11
L10:
	.dbline 229
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L12
X4:
	.dbline 229
	.dbline 230
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 231
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 232
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 233
; 	   }
	xjmp L13
L12:
	.dbline 239
; /*	else if (send_parameter_change == YES){
; 	   parameter_refresh = PARAMETER_CHANGE;
; 	   parameter_change = YES;
; 	   send_parameter_change = NO;
; 	   }*/
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L14
X5:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L14
X6:
	.dbline 239
	.dbline 240
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,3
	brlo L16
X7:
	.dbline 241
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L17
L16:
	.dbline 243
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L17:
	.dbline 244
; 	   }
L14:
L13:
L11:
L9:
L7:
	.dbline 245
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
	.dbline 252
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 257
;    unsigned char temp;
;    
; //   *(ParamBoardRev_Message+8) = board_revision;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 258
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 259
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
	.dbline 261
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 262
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 263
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
	.dbline 265
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 266
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 267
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
	.dbline 269
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 270
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 271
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
	.dbline 273
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 274
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 275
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
	.dbline 277
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 278
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 279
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
	.dbline 281
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,8
	.dbline 282
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 283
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
	.dbline 285
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,14
	.dbline 286
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 287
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
	.dbline 289
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,12
	.dbline 290
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 291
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
	.dbline 293
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,26
	.dbline 294
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 295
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
	.dbline 297
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,101
	.dbline 298
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 299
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
	.dbline 301
;    
;    temp = sizeof(Parameter22_Message);
	ldi R20,46
	.dbline 302
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 303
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
	.dbline 305
;    
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 306
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 307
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
	.dbline 309
;    
;    temp = sizeof(Parameter32_Message);
	ldi R20,87
	.dbline 310
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 311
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
	.dbline 313
;    
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 314
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 315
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
	.dbline 317
;   
;    temp = sizeof(Parameter33_Message);
	ldi R20,78
	.dbline 318
;    Parameter33.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33+1,R3
	sts _Parameter33,R2
	.dbline 319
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
	.dbline 321
;    
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 322
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 323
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
	.dbline 325
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 326
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 327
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
	.dbline 329
;    
;    WDR();
	wdr
	.dbline 331
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 332
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 333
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
	.dbline 335
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 336
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 337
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
	.dbline 339
;    
;    WDR();
	wdr
	.dbline 341
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,38
	.dbline 342
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 343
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
	.dbline 345
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 346
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 347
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
	.dbline 349
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 350
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 351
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
	.dbline 353
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 354
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 355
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
	.dbline 357
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 358
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 359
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
	.dbline 361
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,10
	.dbline 362
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 363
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
L18:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 368
;  	 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 369
;  	 if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X27
	xjmp L46
X27:
X9:
	.dbline 369
	.dbline 370
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 371
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L48
X10:
	lds R2,_start_parameter_dump
	tst R2
	brne L48
X11:
	.dbline 371
	.dbline 373
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 374
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 376
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 377
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 378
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
	.dbline 380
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
	.dbline 383
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 384
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 385
; 	   	  }
	xjmp L47
L48:
	.dbline 386
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X28
	xjmp L51
X28:
X12:
	.dbline 386
	.dbline 387
;     		COM_ACTIVITY_LED_ON;
	sbi 0xe,7
	.dbline 388
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 390
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 392
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X29
	xjmp L53
X29:
X13:
	.dbline 392
	.dbline 410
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
; 			 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 412
; 	   		     
; 			length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 413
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
	.dbline 415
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
	.dbline 416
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
	.dbline 418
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
	.dbline 420
; 		 	   // value
; 		 	if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
	lds R2,_Astatus
	tst R2
	brne L62
X14:
	lds R24,_reference
	cpi R24,3
	breq L62
X15:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L62
X16:
	.dbline 420
	.dbline 421
; 		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 422
; 		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 423
; 		 		 }
	xjmp L54
L62:
	.dbline 424
; 			else if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled != YES)){  
	lds R2,_Astatus
	tst R2
	brne L68
X17:
	lds R24,_reference
	cpi R24,3
	breq L68
X18:
	lds R24,_smpte_alarm_enabled
	cpi R24,1
	breq L68
X19:
	.dbline 424
	.dbline 425
; 		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 426
; 		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 no lock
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
	.dbline 427
; 		 		 }
	xjmp L54
L68:
	.dbline 428
; 			else{
	.dbline 429
; 		     	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 		 	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 431
; 		 	 	  }
	.dbline 433
; 			
; 		 	   }
	xjmp L54
L53:
	.dbline 448
; /*			else if (parameter_refresh == PARAMETER_CHANGE){
; 			  destination_address = CANADDR_TRAP;
; 		  	  flags = 3;
; 			
; 		  	  message_type_response = CANMSG_TRAP;
; 		  	  length = 4;
; 		  	  MOb_buffer[MOB_buffer_free].buffer[0] = OGP_PARAM_CHANGE; // return code
; 		  	  MOb_buffer[MOB_buffer_free].buffer[1] = 3; // return code
; 		  	  MOb_buffer[MOB_buffer_free].buffer[2] = 2; // return code
; 		  	  if ((reference == INTERNAL_REF) || (Astatus == NO_LOCK))
; 			  	 MOb_buffer[MOB_buffer_free].buffer[3] = ACCESS_READWRITE; // return code
; 		  	  else
; 			  	  MOb_buffer[MOB_buffer_free].buffer[3] = ACCESS_READONLY; // return code
; 			  }*/
; 			else if (parameter_refresh == REFERENCE){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X30
	xjmp L78
X30:
X20:
	.dbline 448
	.dbline 449
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 450
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 451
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
	.dbline 453
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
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
	.dbline 454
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
	.dbline 456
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
	.dbline 458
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
	.dbline 459
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = reference;  // NO LOCK
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_reference
	std z+0,R2
	.dbline 460
; 			   }
	xjmp L79
L78:
	.dbline 462
; 			
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X31
	xjmp L91
X31:
X21:
	.dbline 462
	.dbline 463
; 				 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 464
; 	   			 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 465
; 				 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 466
; 				 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 468
; 				 // OID for which the value will be provided
; 				 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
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
	.dbline 469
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
	.dbline 471
; 				 // data field length  = 2
; 				 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 473
; 				 // value
; 				 if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
	lds R2,_Astatus
	tst R2
	brne L100
X22:
	lds R24,_reference
	cpi R24,3
	breq L100
X23:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L100
X24:
	.dbline 473
	.dbline 474
; 		 		 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 475
; 		 		 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 476
; 		 		 	}
	xjmp L92
L100:
	.dbline 477
; 				 else{
	.dbline 478
; 		    	 	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 479
; 		 		 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
	.dbline 480
; 		 		 	  }
	.dbline 481
; 				 }
	xjmp L92
L91:
	.dbline 483
; 			
; 			else if (parameter_refresh == SAMPLE_RATE){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X32
	xjmp L110
X32:
X25:
	.dbline 483
	.dbline 484
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 485
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 486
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
	.dbline 488
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x03;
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
	.dbline 489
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
	.dbline 491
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
	.dbline 493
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
	.dbline 494
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = sample_rate;  // DISABLED
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_sample_rate
	std z+0,R2
	.dbline 495
; 			   }
L110:
L92:
L79:
L54:
	.dbline 497
; 			           
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 498
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 500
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
	.dbline 503
; 			//initial_start = YES;
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 504
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 506
; 	   
; 	   		}
	xjmp L47
L51:
	.dbline 507
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L47
X26:
	.dbline 507
	.dbline 508
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 510
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 511
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 513
; 	   
; 			}
	.dbline 515
; 	   
; 	   }
	xjmp L47
L46:
	.dbline 516
;  else{
	.dbline 517
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 518
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0xe,7
	.dbline 519
; 	 }
L47:
	.dbline -2
L45:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L748:
	.word `L650
	.word `L126
	.word `L129
	.word `L136
	.word `L144
	.word `L126
	.word `L230
	.word `L427
	.word `L126
	.word `L126
	.word `L126
	.word `L126
	.word `L126
	.word `L574
	.word `L584
	.word `L608
	.word `L628
	.word `L126
	.word `L126
	.word `L652
	.word `L657
	.word `L723
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 523
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 524
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 525
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X152
	xjmp L126
X152:
X33:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X153
	xjmp L126
X153:
X34:
	ldi R24,<L748
	ldi R25,>L748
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
X35:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
	.dbline 525
L129:
	.dbline 527
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 528
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 529
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 531
; 		 //initial_start = YES;
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 534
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
	.dbline 536
; 		 // number of parameters = 11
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
	.dbline 537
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
	.dbline 540
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L127
L136:
	.dbline 542
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 544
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
	brne L137
X36:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L137
X37:
	.dbline 544
	.dbline 545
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
	.dbline 546
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 547
; 			}
	xjmp L127
L137:
	.dbline 548
; 		 else{
	.dbline 550
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 551
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 553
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
	.dbline 554
; 		 	 }
	.dbline 555
; 		 break;
	xjmp L127
L144:
	.dbline 557
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 558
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
	breq X154
	xjmp L145
X154:
X38:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L145
X39:
	.dbline 558
	.dbline 559
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L151
X40:
	.dbline 559
	.dbline 560
; 			  	 MESSAGE_CREATOR_PARAMETER_21();
	xcall _MESSAGE_CREATOR_PARAMETER_21
	.dbline 561
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 562
; 				 }
L151:
	.dbline 564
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
	.dbline 565
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 567
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X155
	xjmp L127
X155:
X41:
	.dbline 568
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 569
; 		 	}
	xjmp L127
L145:
	.dbline 570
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
	breq X156
	xjmp L155
X156:
X42:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L155
X43:
	.dbline 570
	.dbline 571
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L161
X44:
	.dbline 571
	.dbline 572
; 			  	 MESSAGE_CREATOR_PARAMETER_22(2,2);
	ldi R18,2
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_22
	.dbline 573
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 574
; 				 }
L161:
	.dbline 576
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
	.dbline 577
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 579
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X157
	xjmp L127
X157:
X45:
	.dbline 580
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 582
; 			 
; 		 	}
	xjmp L127
L155:
	.dbline 583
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
	breq X158
	xjmp L165
X158:
X46:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L165
X47:
	.dbline 583
	.dbline 584
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L171
X48:
	.dbline 584
	.dbline 585
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 586
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 587
; 				 }
L171:
	.dbline 589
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
	.dbline 590
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 592
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X159
	xjmp L127
X159:
X49:
	.dbline 593
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 594
; 		 	}
	xjmp L127
L165:
	.dbline 595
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
	brne L175
X50:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L175
X51:
	.dbline 595
	.dbline 596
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
	.dbline 597
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 598
; 		 	}
	xjmp L127
L175:
	.dbline 599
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
	brne L181
X52:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L181
X53:
	.dbline 599
	.dbline 600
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
	.dbline 601
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 602
; 		 	}
	xjmp L127
L181:
	.dbline 603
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
	brne L187
X54:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L187
X55:
	.dbline 603
	.dbline 604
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
	.dbline 605
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 606
; 		 	}
	xjmp L127
L187:
	.dbline 607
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
	brne L193
X56:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L193
X57:
	.dbline 607
	.dbline 608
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
	.dbline 609
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 610
; 		 	}
	xjmp L127
L193:
	.dbline 611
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
	brne L199
X58:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L199
X59:
	.dbline 611
	.dbline 612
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
	.dbline 613
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 614
; 		 	}
	xjmp L127
L199:
	.dbline 615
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
	brne L205
X60:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L205
X61:
	.dbline 615
	.dbline 616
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
	.dbline 617
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 618
; 		 	}
	xjmp L127
L205:
	.dbline 619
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
	brne L211
X62:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L211
X63:
	.dbline 619
	.dbline 620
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
	.dbline 621
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 622
; 		 	}
	xjmp L127
L211:
	.dbline 627
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}*/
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
	brne L217
X64:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L217
X65:
	.dbline 627
	.dbline 628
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
	.dbline 629
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 630
; 		 	}
	xjmp L127
L217:
	.dbline 631
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
	brne L223
X66:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L223
X67:
	.dbline 631
	.dbline 632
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
	.dbline 633
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 634
; 		 	}
	xjmp L127
L223:
	.dbline 635
; 		 else{
	.dbline 637
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 638
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 640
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
	.dbline 641
; 		 	 }
	.dbline 643
; 		 	 
; 		 break;
	xjmp L127
L230:
	.dbline 645
; 	  case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 646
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
	breq X160
	xjmp L231
X160:
X68:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X161
	xjmp L231
X161:
X69:
	.dbline 646
	.dbline 647
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 648
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 649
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
	.dbline 651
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
	.dbline 652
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
	.dbline 654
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
	.dbline 656
; 		 	// value
; 		 	if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
	lds R2,_Astatus
	tst R2
	brne L248
X70:
	lds R24,_reference
	cpi R24,3
	breq L248
X71:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L248
X72:
	.dbline 656
	.dbline 657
; 		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 658
; 		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 659
; 		 		 }
	xjmp L127
L248:
	.dbline 660
; 			else{
	.dbline 661
; 		     	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 662
; 		 	 	  MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // LOCKED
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
	.dbline 663
; 		 	 	  }
	.dbline 664
; 			}
	xjmp L127
L231:
	.dbline 665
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
	breq X162
	xjmp L258
X162:
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X163
	xjmp L258
X163:
X74:
	.dbline 665
	.dbline 676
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
; 			length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 677
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 678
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
	.dbline 680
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
	.dbline 681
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
	.dbline 683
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
	.dbline 685
; 		 	// value
; 		 	if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled)){  
	lds R2,_Astatus
	tst R2
	brne L275
X75:
	lds R24,_reference
	cpi R24,3
	breq L275
X76:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L275
X77:
	.dbline 685
	.dbline 686
; 		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 687
; 		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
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
	.dbline 688
; 		 		 }
	xjmp L127
L275:
	.dbline 689
; 			else if ((Astatus == NO_LOCK) && (reference != INTERNAL_REF) && (smpte_alarm_enabled != YES)){  
	lds R2,_Astatus
	tst R2
	brne L281
X78:
	lds R24,_reference
	cpi R24,3
	breq L281
X79:
	lds R24,_smpte_alarm_enabled
	cpi R24,1
	breq L281
X80:
	.dbline 689
	.dbline 690
; 		 		 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 691
; 		 		 MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // aes1 no lock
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
	.dbline 692
; 		 		 }
	xjmp L127
L281:
	.dbline 693
; 			else{
	.dbline 694
; 		     	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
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
; 		 	 	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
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
	.dbline 696
; 		 	 	  }
	.dbline 698
; 			
; 		 	}
	xjmp L127
L258:
	.dbline 699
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
	breq X164
	xjmp L291
X164:
X81:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X165
	xjmp L291
X165:
X82:
	.dbline 699
	.dbline 700
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 701
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 702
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
	.dbline 704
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
	.dbline 705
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
	.dbline 707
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
	.dbline 709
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
	.dbline 710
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
	.dbline 711
; 			}
	xjmp L127
L291:
	.dbline 713
; 		 
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
	breq X166
	xjmp L312
X166:
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X167
	xjmp L312
X167:
X84:
	.dbline 713
	.dbline 714
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 715
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 716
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
	.dbline 718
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
	.dbline 719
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
	.dbline 721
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
	.dbline 723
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
	.dbline 724
; 			MOb_buffer[MOB_buffer_free].buffer[5] = reference;  // OUTPUT1
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_reference
	std z+0,R2
	.dbline 725
; 			}
	xjmp L127
L312:
	.dbline 726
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
	breq X168
	xjmp L333
X168:
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X169
	xjmp L333
X169:
X86:
	.dbline 726
	.dbline 727
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 728
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 729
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
	.dbline 731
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
	.dbline 732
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
	.dbline 734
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
	.dbline 736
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
	.dbline 737
; 			MOb_buffer[MOB_buffer_free].buffer[5] = sample_rate;  // OUTPUT1
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_sample_rate
	std z+0,R2
	.dbline 738
; 			}
	xjmp L127
L333:
	.dbline 739
; 	  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	xjmp L354
X170:
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X171
	xjmp L354
X171:
X88:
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
	.dbline 751
; 			}
	xjmp L127
L354:
	.dbline 752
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
	breq X172
	xjmp L375
X172:
X89:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X173
	xjmp L375
X173:
X90:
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
	.dbline 763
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
	.dbline 766
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = slot_address;  // ENABLED
; 			}
	xjmp L127
L375:
	.dbline 768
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
	brne L396
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L396
X92:
	.dbline 768
	.dbline 769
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
	.dbline 770
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 771
; 		 	  }
	xjmp L127
L396:
	.dbline 773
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
	brne L402
X93:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L402
X94:
	.dbline 773
	.dbline 774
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
	.dbline 775
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 776
; 		 	  }
	xjmp L127
L402:
	.dbline 778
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
	brne L408
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L408
X96:
	.dbline 778
	.dbline 779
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
	.dbline 780
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 781
; 		 	  }
	xjmp L127
L408:
	.dbline 788
; 
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		      frame_count = MultiFrameMessageTransmission1(ParamBoardRev, ParamBoardRev_Message, frame_count);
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
	brne L414
X97:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L414
X98:
	.dbline 788
	.dbline 789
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
	.dbline 790
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 791
; 		 	  }
	xjmp L127
L414:
	.dbline 792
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
	brne L420
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L420
X100:
	.dbline 792
	.dbline 793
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
	.dbline 794
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 795
; 		 	  }
	xjmp L127
L420:
	.dbline 797
; 
; 		 else{
	.dbline 799
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 800
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 802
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
	.dbline 803
; 		 	 }
	.dbline 804
; 		 break;
	xjmp L127
L427:
	.dbline 806
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 807
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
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
	breq X174
	xjmp L428
X174:
X101:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X175
	xjmp L428
X175:
X102:
	.dbline 807
	.dbline 808
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 809
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 810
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
	.dbline 812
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
	.dbline 813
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
	.dbline 815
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
	.dbline 817
; 		 	// value
; 		 	if (dashboard_enabled){
	lds R2,_dashboard_enabled
	tst R2
	brne X176
	xjmp L445
X176:
X103:
	.dbline 817
	.dbline 818
; 			   reference = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _reference,R2
	.dbline 819
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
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
	.dbline 820
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; //0x02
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
	.dbline 821
; 			   }
	xjmp L127
L445:
	.dbline 822
; 			else{
	.dbline 823
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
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
	.dbline 824
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = reference; //0x02
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_reference
	std z+0,R2
	.dbline 825
; 			   }
	.dbline 826
; 			}
	xjmp L127
L428:
	.dbline 827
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
	breq X177
	xjmp L463
X177:
X104:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X178
	xjmp L463
X178:
X105:
	.dbline 827
	.dbline 828
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 829
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 830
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
	.dbline 832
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
	.dbline 833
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
	.dbline 835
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
	.dbline 837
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
	.dbline 838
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
	.dbline 839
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
	.dbline 840
; 			}
	xjmp L127
L463:
	.dbline 841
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
	breq X179
	xjmp L490
X179:
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X180
	xjmp L490
X180:
X107:
	.dbline 841
	.dbline 842
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 843
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 845
; 		 	
; 			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 847
; 			// OID for which the value will be provided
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
	.dbline 848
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
	.dbline 850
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
	.dbline 852
; 		 	// value
; 		 	if (dashboard_enabled){
	lds R2,_dashboard_enabled
	tst R2
	brne X181
	xjmp L507
X181:
X108:
	.dbline 852
	.dbline 853
; 			   sample_rate = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _sample_rate,R2
	.dbline 854
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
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
	.dbline 855
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5]; //0x02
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
	.dbline 856
; 			   }
	xjmp L127
L507:
	.dbline 857
; 			else{
	.dbline 858
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4]; //0x02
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
	.dbline 859
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = sample_rate; //0x02
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_sample_rate
	std z+0,R2
	.dbline 860
; 			   }
	.dbline 861
; 			}
	xjmp L127
L490:
	.dbline 862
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
	breq X182
	xjmp L525
X182:
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X183
	xjmp L525
X183:
X110:
	.dbline 862
	.dbline 863
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 864
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 865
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
	.dbline 867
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
	.dbline 868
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
	.dbline 870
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
	.dbline 872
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
	.dbline 873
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
	.dbline 876
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = slot_address;  // ENABLED
; 			}
	xjmp L127
L525:
	.dbline 877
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
	breq X184
	xjmp L546
X184:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X185
	xjmp L546
X185:
X112:
	.dbline 877
	.dbline 878
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 879
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 880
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
	.dbline 882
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
	.dbline 883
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
	.dbline 885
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
	.dbline 887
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
	.dbline 888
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
	.dbline 889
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
	.dbline 890
; 			}
	xjmp L127
L546:
	.dbline 892
; 		 
; 		 else{
	.dbline 894
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 895
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 897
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
	.dbline 898
; 		 	 }
	.dbline 899
; 		 break;
	xjmp L127
L574:
	.dbline 902
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 903
; 		 COM_ERROR_LED_OFF;
	cbi 0x5,0
	.dbline 904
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
	brne L575
X113:
	.dbline 904
	.dbline 905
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
	.dbline 906
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 907
; 		 	}
	xjmp L127
L575:
	.dbline 908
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
	brne L579
X114:
	.dbline 908
	.dbline 909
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
	.dbline 910
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 911
; 		 	}
	xjmp L127
L579:
	.dbline 912
; 		 else{
	.dbline 914
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 915
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 917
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
	.dbline 919
; 		 	 
; 			 }
	.dbline 920
; 		 break;
	xjmp L127
L584:
	.dbline 922
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 923
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 924
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 925
; 		 COM_ERROR_LED_OFF;
	cbi 0x5,0
	.dbline 927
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
	brne L585
X115:
	.dbline 927
	.dbline 929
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
	.dbline 931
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
	.dbline 933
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
	.dbline 934
; 			}
	xjmp L127
L585:
	.dbline 935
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
	brne L596
X116:
	.dbline 935
	.dbline 937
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
	.dbline 939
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
	.dbline 941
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
	.dbline 942
; 			}
	xjmp L127
L596:
	.dbline 944
; 		 
; 		 else{
	.dbline 946
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 947
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 949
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
	.dbline 951
; 		 	 
; 			 }
	.dbline 952
; 		 break;
	xjmp L127
L608:
	.dbline 954
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 955
; 		 COM_ERROR_LED_OFF;
	cbi 0x5,0
	.dbline 956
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
	brne L609
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L609
X118:
	.dbline 956
	.dbline 957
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
	.dbline 958
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 959
; 		 	}
	xjmp L127
L609:
	.dbline 960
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
	brne L615
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L615
X120:
	.dbline 960
	.dbline 961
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
	.dbline 962
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 963
; 		 	}
	xjmp L127
L615:
	.dbline 964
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
	brne L621
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L621
X122:
	.dbline 964
	.dbline 965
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
	.dbline 966
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 967
; 		 	}
	xjmp L127
L621:
	.dbline 968
; 		 else{
	.dbline 970
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 971
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 973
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
	.dbline 974
; 		 	 }
	.dbline 975
; 		 break;
	xjmp L127
L628:
	.dbline 977
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 978
; 		 COM_ERROR_LED_OFF;
	cbi 0x5,0
	.dbline 979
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
	brne L629
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L629
X124:
	.dbline 979
	.dbline 980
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
	.dbline 981
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 982
; 		 	}
	xjmp L127
L629:
	.dbline 983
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
	brne L635
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L635
X126:
	.dbline 983
	.dbline 984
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
	.dbline 985
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 986
; 		 	}
	xjmp L127
L635:
	.dbline 987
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
	breq X186
	xjmp L641
X186:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X187
	xjmp L641
X187:
X128:
	.dbline 987
	.dbline 988
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L647
X129:
	.dbline 989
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
	xjmp L648
L647:
	.dbline 991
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
L648:
	.dbline 992
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 993
; 		 	}
	xjmp L127
L641:
	.dbline 994
; 		 else{
	.dbline 996
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 997
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 999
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
	.dbline 1001
; 		 	 
; 			 } 
	.dbline 1002
; 		 break;
	xjmp L127
L650:
	.dbline 1004
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1005
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1006
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1008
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
	.dbline 1009
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1010
; 		 break;
	xjmp L127
L652:
	.dbline 1012
;    case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1018
; 		 //length = 1;
; 		 //frame_count = 0;  // reset count
; 		 // return code
; 		 //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
; 		 
; 		 if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L653
X130:
	.dbline 1018
	.dbline 1019
; 			MESSAGE_CREATOR_SNMP_BASE_RESPONSE();
	xcall _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
	.dbline 1020
; 			create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1021
; 			}
L653:
	.dbline 1023
; 				 
; 		 frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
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
	.dbline 1024
; 		 mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1026
; 			  
; 		 if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X188
	xjmp L127
X188:
X131:
	.dbline 1027
; 			create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1028
; 		 break;
	xjmp L127
L657:
	.dbline 1030
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1031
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
	breq X189
	xjmp L658
X189:
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X190
	xjmp L658
X190:
X133:
	.dbline 1031
	.dbline 1032
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L664
X134:
	.dbline 1032
	.dbline 1033
; 			   MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE
	.dbline 1034
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1035
; 			   }
L664:
	.dbline 1037
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1038
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1040
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X191
	xjmp L127
X191:
X135:
	.dbline 1041
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1042
; 		    }
	xjmp L127
L658:
	.dbline 1057
; 		 
; /*		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
; 			   create_message = NO;
; 			   }
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			  
; 		 	if (flags == 1)
; 			   create_message = YES;
; 		    }*/
; #ifdef WARD_BECK			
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
	breq X192
	xjmp L672
X192:
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X193
	xjmp L672
X193:
X137:
	.dbline 1057
	.dbline 1058
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L678
X138:
	.dbline 1058
	.dbline 1059
; 			   MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE
	.dbline 1060
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1061
; 			   }
L678:
	.dbline 1063
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1064
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1066
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X194
	xjmp L127
X194:
X139:
	.dbline 1067
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1068
; 		    }
	xjmp L127
L672:
	.dbline 1119
; #endif
; /*		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
; 			   create_message = NO;
; 			   }
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			  
; 		 	if (flags == 1)
; 			   create_message = YES;
; 		    }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
; 			   create_message = NO;
; 			   }
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			  
; 		 	if (flags == 1)
; 			   create_message = YES;
; 		    }
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
; 			   create_message = NO;
; 			   }
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			  
; 		 	if (flags == 1)
; 			   create_message = YES;
; 		    }*/
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
; 		 	if (create_message == YES){
; 			   MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
; 			   create_message = NO;
; 			   }
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 			  
; 		 	if (flags == 1)
; 			   create_message = YES;
; 		    }*/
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
	breq X195
	xjmp L686
X195:
X140:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X196
	xjmp L686
X196:
X141:
	.dbline 1119
	.dbline 1120
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L692
X142:
	.dbline 1120
	.dbline 1121
; 			   MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE
	.dbline 1122
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1123
; 			   }
L692:
	.dbline 1125
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1126
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1128
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X197
	xjmp L127
X197:
X143:
	.dbline 1129
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1130
; 		    }
	xjmp L127
L686:
	.dbline 1131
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
	breq X198
	xjmp L700
X198:
X144:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X199
	xjmp L700
X199:
X145:
	.dbline 1131
	.dbline 1132
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L706
X146:
	.dbline 1132
	.dbline 1133
; 			   MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE
	.dbline 1134
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1135
; 			   }
L706:
	.dbline 1137
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1138
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1140
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X200
	xjmp L127
X200:
X147:
	.dbline 1141
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1142
; 		    }
	xjmp L127
L700:
	.dbline 1143
; 		 else{
	.dbline 1144
; 		    length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1145
; 		 	frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1147
; 		 	// return code
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND;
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
	.dbline 1148
; 			MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1];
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
	.dbline 1149
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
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
	.dbline 1151
; 			
; 			}
	.dbline 1152
; 		 break;
	xjmp L127
L723:
	.dbline 1154
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1155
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
	breq X201
	xjmp L724
X201:
X148:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X202
	xjmp L724
X202:
X149:
	.dbline 1155
	.dbline 1156
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L730
X150:
	.dbline 1156
	.dbline 1157
; 			   MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R18,z+0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE
	.dbline 1158
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1159
; 			   }
L730:
	.dbline 1161
; 				 
; 		 	frame_count = MultiFrameMessageTransmission1(Current_Message_Parameter, Current_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Current_Message
	ldi R19,>_Current_Message
	ldi R24,<_Current_Message_Parameter
	ldi R25,>_Current_Message_Parameter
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1162
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1164
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X203
	xjmp L127
X203:
X151:
	.dbline 1165
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1166
; 		    }
	xjmp L127
L724:
	.dbline 1167
; 		 else{
	.dbline 1168
; 		 	length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1169
; 		 	frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1171
; 		 	// return code
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_NOTFOUND;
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
	.dbline 1172
; 			MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1];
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
	.dbline 1173
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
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
	.dbline 1174
; 			}
	.dbline 1175
; 		 break;
	xjmp L127
L126:
	.dbline 1178
; 
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1180
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1181
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1183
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
	.dbline 1184
; 		}
L127:
	.dbline -2
L125:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1188
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1190
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 1192
;  
;  WDR();
	wdr
	.dbline 1194
;  
;  SAVE_DATA(13, reference);      
	lds R18,_reference
	ldi R16,13
	xcall _SAVE_DATA
	.dbline 1196
;  
;  WDR();
	wdr
	.dbline 1198
;  
;  SAVE_DATA(14, sample_rate);  
	lds R18,_sample_rate
	ldi R16,14
	xcall _SAVE_DATA
	.dbline 1200
;  
;  WDR();
	wdr
	.dbline -2
L749:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 1204
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1205
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L751
X204:
	.dbline 1205
	.dbline 1207
;  	
; 	WDR();
	wdr
	.dbline 1208
; 	reference =	EEPROMread(13);
	ldi R16,13
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _reference,R16
	.dbline 1209
;  	sample_rate = EEPROMread(14);
	ldi R16,14
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _sample_rate,R10
	.dbline 1210
;     WDR();
	wdr
	.dbline 1211
; 	}
L751:
	.dbline -2
L750:
	.dbline 0 ; func end
	ld R10,y+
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
	.dbline 1249
; 
; }
; /******************************************************************************
; #define P22_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
; {
;  int string_length, i = 0;
;  char version_number = 2;
;  char *p = "Ref Input";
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
; /******************************************************************************/
; #define P22_ENTRIES 3
; void MESSAGE_CREATOR_PARAMETER_22(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1251
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	.dbline 1251
	std y+23,R1
	std y+22,R0
	.dbline 1251
	clr R20
	clr R21
	.dbline 1252
;  char version_number = 0;
	clr R14
	.dbline 1253
;  char *p = "Ref Input";
	ldi R24,<L754
	ldi R25,>L754
	movw R12,R24
	.dbline 1259
;  
;  int string_length_entries[P22_ENTRIES];
;  int value[P22_ENTRIES];
;  char *p_entries[P22_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1261
;  
;  p_entries[0] = "Locked";
	ldi R24,<L755
	ldi R25,>L755
	std y+9,R25
	std y+8,R24
	.dbline 1262
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+15,R3
	std y+14,R2
	.dbline 1263
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 1265
;  
;  p_entries[1] = "Unlocked";
	ldi R24,<L757
	ldi R25,>L757
	std y+11,R25
	std y+10,R24
	.dbline 1266
;  value[1] = 0x0101;
	ldi R24,257
	ldi R25,1
	std y+17,R25
	std y+16,R24
	.dbline 1267
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1269
;  
;  p_entries[2] = "Unlocked";
	ldi R24,<L757
	ldi R25,>L757
	std y+13,R25
	std y+12,R24
	.dbline 1270
;  value[2] = 0x0201;
	ldi R24,513
	ldi R25,2
	std y+19,R25
	std y+18,R24
	.dbline 1271
;  string_length_entries[2] = strlen(p_entries[2]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _strlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 1273
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1274
;  *(Current_Message + 1) = OID1;
	ldd R0,y+34
	sts _Current_Message+1,R0
	.dbline 1275
;  *(Current_Message + 2) = OID2;
	ldd R0,y+36
	sts _Current_Message+2,R0
	.dbline 1276
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1277
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1278
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1279
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1280
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1281
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1282
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1283
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L775
L774:
	.dbline 1284
;  while (i < string_length_parameter){
	.dbline 1285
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
	.dbline 1286
; 	   i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1287
; 	   }
L775:
	.dbline 1284
	ldd R0,y+20
	ldd R1,y+21
	cp R0,R22
	cpc R1,R23
	brlt L774
X205:
	.dbline 1288
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1289
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1290
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1291
;  *(Current_Message + 11 + string_length_parameter + 3) = P22_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 1292
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1293
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1294
;  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L786
L785:
	.dbline 1295
;  while (j < P22_ENTRIES){
	.dbline 1297
;  	  
; 	  WDR();
	wdr
	.dbline 1298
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
	.dbline 1299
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
	.dbline 1300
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
	.dbline 1301
;  	  i = 0;
	clr R0
	clr R1
	std y+21,R1
	std y+20,R0
	xjmp L789
L788:
	.dbline 1302
; 	  while (i < string_length_entries[j]){
	.dbline 1303
;  	   		WDR();
	wdr
	.dbline 1304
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
	ld R2,x
	std z+0,R2
	.dbline 1305
; 	   		i++;
	ldd R24,y+20
	ldd R25,y+21
	adiw R24,1
	std y+21,R25
	std y+20,R24
	.dbline 1306
; 	   		}
L789:
	.dbline 1302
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
	brge X208
	xjmp L788
X208:
X206:
	.dbline 1307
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
	.dbline 1308
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1309
; 	  j++;
	ldd R24,y+22
	ldd R25,y+23
	adiw R24,1
	std y+23,R25
	std y+22,R24
	.dbline 1310
;  	  }
L786:
	.dbline 1295
	ldd R24,y+22
	ldd R25,y+23
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brge X209
	xjmp L785
X209:
X207:
	.dbline 1312
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1313
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1315
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1316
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
L753:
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
;             p2 -> R10,R11
;             p1 -> R20,R21
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_PARAMETER_22_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1320
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_22_RESPONSE(void)
; {
	.dbline 1321
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1322
;  char *p1 = "Unlocked <#FF0000>";
	ldi R20,<L798
	ldi R21,>L798
	.dbline 1323
;  char *p2 = "Locked <#00FF00>";
	ldi R24,<L799
	ldi R25,>L799
	movw R10,R24
	.dbline 1327
;  char *p;
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1328
;  *(Current_Message + 1) = 2;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1329
;  *(Current_Message + 2) = 2;
	sts _Current_Message+2,R24
	.dbline 1331
;  
;  if ((Astatus != NO_LOCK) || (reference == INTERNAL_REF)){
	lds R2,_Astatus
	tst R2
	brne L804
X210:
	lds R24,_reference
	cpi R24,3
	brne L802
X211:
L804:
	.dbline 1331
	.dbline 1332
;  	p = p2;
	.dbline 1333
; 	}
	xjmp L803
L802:
	.dbline 1334
;  else{
	.dbline 1335
;  	p = p1;
	movw R10,R20
	.dbline 1336
; 	}
L803:
	.dbline 1338
;  
;  string_length = strlen(p);
	movw R16,R10
	xcall _strlen
	movw R20,R16
	.dbline 1339
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L807
L806:
	.dbline 1341
;  
;  while (i < string_length){
	.dbline 1342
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
	.dbline 1343
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1344
; 	   }
L807:
	.dbline 1341
	cp R22,R20
	cpc R23,R21
	brlt L806
X212:
	.dbline 1345
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1347
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1348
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
L797:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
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
	.dbline 1354
;  
; }
; /*******************************************************************************/
; #define P21_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_21(void)
; {
	.dbline 1356
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1356
	std y+17,R1
	std y+16,R0
	.dbline 1356
	clr R20
	clr R21
	.dbline 1357
;  char version_number = 0;
	clr R14
	.dbline 1358
;  char *p = "Card Status";
	ldi R24,<L814
	ldi R25,>L814
	movw R12,R24
	.dbline 1364
;  
;  int string_length_entries[P21_ENTRIES];
;  int value[P21_ENTRIES];
;  char *p_entries[P21_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1366
;  
;  p_entries[0] = "OK";
	ldi R24,<L815
	ldi R25,>L815
	std y+7,R25
	std y+6,R24
	.dbline 1367
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 1368
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 1370
;  
;  p_entries[1] = "Ref Input Unlocked";
	ldi R24,<L817
	ldi R25,>L817
	std y+9,R25
	std y+8,R24
	.dbline 1371
;  value[1] = 0x0201;
	ldi R24,513
	ldi R25,2
	std y+13,R25
	std y+12,R24
	.dbline 1373
;  //value[1] = 0x0000;
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1376
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1377
;  *(Current_Message + 1) = 0x02;
	ldi R24,2
	sts _Current_Message+1,R24
	.dbline 1378
;  *(Current_Message + 2) = 0x01;
	ldi R24,1
	sts _Current_Message+2,R24
	.dbline 1379
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1380
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1381
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1382
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1383
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1384
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1385
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1386
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L831
L830:
	.dbline 1387
;  while (i < string_length_parameter){
	.dbline 1388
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
	.dbline 1389
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1390
; 	   }
L831:
	.dbline 1387
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L830
X213:
	.dbline 1391
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1392
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1393
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1394
;  *(Current_Message + 11 + string_length_parameter + 3) = P21_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1395
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1396
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1397
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L842
L841:
	.dbline 1398
;  while (j < P21_ENTRIES){
	.dbline 1400
;  	  
; 	  WDR();
	wdr
	.dbline 1401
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
	.dbline 1402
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
	.dbline 1403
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
	.dbline 1404
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L845
L844:
	.dbline 1405
; 	  while (i < string_length_entries[j]){
	.dbline 1406
;  	   		WDR();
	wdr
	.dbline 1407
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
	.dbline 1408
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1409
; 	   		}
L845:
	.dbline 1405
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
	brge X216
	xjmp L844
X216:
X214:
	.dbline 1410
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
	.dbline 1411
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1412
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1413
;  	  }
L842:
	.dbline 1398
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X217
	xjmp L841
X217:
X215:
	.dbline 1415
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1416
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1418
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1419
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
L813:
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
	.dbline 1424
; }
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1426
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1426
	std y+17,R1
	std y+16,R0
	.dbline 1426
	clr R20
	clr R21
	.dbline 1427
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1428
;  char *p = "Notify on Card Fault";
	ldi R24,<L854
	ldi R25,>L854
	movw R12,R24
	.dbline 1434
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R22,R16
	.dbline 1436
;  
;  p_entries[0] = "No";
	ldi R24,<L855
	ldi R25,>L855
	std y+7,R25
	std y+6,R24
	.dbline 1437
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+11,R3
	std y+10,R2
	.dbline 1438
;  string_length_entries[0] = strlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _strlen
	std y+3,R17
	std y+2,R16
	.dbline 1440
;  
;  p_entries[1] = "Yes";
	ldi R24,<L857
	ldi R25,>L857
	std y+9,R25
	std y+8,R24
	.dbline 1441
;  value[1] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+13,R25
	std y+12,R24
	.dbline 1442
;  string_length_entries[1] = strlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _strlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1445
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1446
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1447
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1448
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1449
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1450
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1451
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1452
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1453
;  *(Current_Message + 9) = WIDGET_CHECKBOX;
	ldi R24,8
	sts _Current_Message+9,R24
	.dbline 1454
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1455
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L871
L870:
	.dbline 1456
;  while (i < string_length_parameter){
	.dbline 1457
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
	.dbline 1458
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1459
; 	   }
L871:
	.dbline 1456
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L870
X218:
	.dbline 1460
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1461
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1462
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1463
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1464
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1465
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1466
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L882
L881:
	.dbline 1467
;  while (j < P40_ENTRIES){
	.dbline 1469
;  	  
; 	  WDR();
	wdr
	.dbline 1470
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
	.dbline 1471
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
	.dbline 1472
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
	.dbline 1473
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L885
L884:
	.dbline 1474
; 	  while (i < string_length_entries[j]){
	.dbline 1475
;  	   		WDR();
	wdr
	.dbline 1476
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
	.dbline 1477
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1478
; 	   		}
L885:
	.dbline 1474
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
	brge X221
	xjmp L884
X221:
X219:
	.dbline 1479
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
	.dbline 1480
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1481
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1482
;  	  }
L882:
	.dbline 1467
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X222
	xjmp L881
X222:
X220:
	.dbline 1484
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1485
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1487
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1488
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
L853:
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
	.dbfunc e MESSAGE_CREATOR_SNMP_BASE_RESPONSE _MESSAGE_CREATOR_SNMP_BASE_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
	.even
_MESSAGE_CREATOR_SNMP_BASE_RESPONSE::
	xcall push_xgsetF00C
	sbiw R28,2
	.dbline -1
	.dbline 1492
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void)
; {
	.dbline 1493
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1499
; #ifdef ROSS_VIDEO
;  char *p = "27399.1.1.12";
; #endif
; 
; #ifdef WARD_BECK
;  char *p = "25030.1.1.12";
	ldi R24,<L894
	ldi R25,>L894
	movw R10,R24
	.dbline 1504
; #endif
;  
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1506
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1507
;  *(Current_Message + 1) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+1,R24
	xjmp L897
L896:
	.dbline 1509
;  
;  while (i < string_length){
	.dbline 1510
;  	   *(Current_Message + 2 + i) = *(p+i);
	movw R30,R22
	add R30,R10
	adc R31,R11
	ldd R2,z+0
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1511
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1512
; 	   }
L897:
	.dbline 1509
	cp R22,R20
	cpc R23,R21
	brlt L896
X223:
	.dbline 1513
;  *(Current_Message + 2 + string_length) = NULL;
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1515
;  
;  Current_Message_Parameter.length = *(Current_Message + 1) + 2;
	lds R24,_Current_Message+1
	clr R25
	adiw R24,2
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1516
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
L893:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF00C
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1521
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1522
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1524
; // char *p = "0.1";
;  char *p = "1.4.1.1";
	ldi R24,<L904
	ldi R25,>L904
	movw R10,R24
	.dbline 1527
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1528
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1529
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1530
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1531
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L909
L908:
	.dbline 1533
;  
;  while (i < string_length){
	.dbline 1534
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
	.dbline 1535
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1536
; 	   }
L909:
	.dbline 1533
	cp R22,R20
	cpc R23,R21
	brlt L908
X224:
	.dbline 1537
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1539
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1540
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
L903:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE _MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1545
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1546
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1547
;  char *p = "0.1";
	ldi R24,<L916
	ldi R25,>L916
	movw R10,R24
	.dbline 1551
; // char *p = "1.4.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1552
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1553
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1554
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1555
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L921
L920:
	.dbline 1557
;  
;  while (i < string_length){
	.dbline 1558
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
	.dbline 1559
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1560
; 	   }
L921:
	.dbline 1557
	cp R22,R20
	cpc R23,R21
	brlt L920
X225:
	.dbline 1561
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1563
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1564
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
L915:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1569
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1570
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1571
;  char *p = "1.2.1.8";
	ldi R24,<L928
	ldi R25,>L928
	movw R10,R24
	.dbline 1574
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1575
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1576
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1577
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1578
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L933
L932:
	.dbline 1580
;  
;  while (i < string_length){
	.dbline 1581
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
	.dbline 1582
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1583
; 	   }
L933:
	.dbline 1580
	cp R22,R20
	cpc R23,R21
	brlt L932
X226:
	.dbline 1584
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1586
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1587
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
L927:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1592
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_15_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1593
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1594
;  char *p = "1.2.1.3";
	ldi R24,<L940
	ldi R25,>L940
	movw R10,R24
	.dbline 1597
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1598
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1599
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1600
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1601
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L945
L944:
	.dbline 1603
;  
;  while (i < string_length){
	.dbline 1604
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
	.dbline 1605
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1606
; 	   }
L945:
	.dbline 1603
	cp R22,R20
	cpc R23,R21
	brlt L944
X227:
	.dbline 1607
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1609
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1610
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
L939:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1615
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_12_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1616
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1617
;  char *p = "1.2.1.2";
	ldi R24,<L952
	ldi R25,>L952
	movw R10,R24
	.dbline 1620
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1621
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1622
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1623
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1624
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L957
L956:
	.dbline 1626
;  
;  while (i < string_length){
	.dbline 1627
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
	.dbline 1628
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1629
; 	   }
L957:
	.dbline 1626
	cp R22,R20
	cpc R23,R21
	brlt L956
X228:
	.dbline 1630
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1632
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1633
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
L951:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1638
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_17_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1639
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1640
;  char *p = "1.2.1.7";
	ldi R24,<L964
	ldi R25,>L964
	movw R10,R24
	.dbline 1643
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1644
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1645
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1646
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1647
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L969
L968:
	.dbline 1649
;  
;  while (i < string_length){
	.dbline 1650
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
	.dbline 1651
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1652
; 	   }
L969:
	.dbline 1649
	cp R22,R20
	cpc R23,R21
	brlt L968
X229:
	.dbline 1653
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1655
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1656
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
L963:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1661
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_1B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1662
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1663
;  char *p = "1.2.1.4";
	ldi R24,<L976
	ldi R25,>L976
	movw R10,R24
	.dbline 1666
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1667
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1668
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1669
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1670
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L981
L980:
	.dbline 1672
;  
;  while (i < string_length){
	.dbline 1673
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
	.dbline 1674
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1675
; 	   }
L981:
	.dbline 1672
	cp R22,R20
	cpc R23,R21
	brlt L980
X230:
	.dbline 1676
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1678
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1679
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
L975:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1684
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1685
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1686
;  char *p = "1.3.1.3";
	ldi R24,<L988
	ldi R25,>L988
	movw R10,R24
	.dbline 1689
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1690
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1691
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1692
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1693
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L993
L992:
	.dbline 1695
;  
;  while (i < string_length){
	.dbline 1696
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
	.dbline 1697
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1698
; 	   }
L993:
	.dbline 1695
	cp R22,R20
	cpc R23,R21
	brlt L992
X231:
	.dbline 1699
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1701
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1702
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
L987:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1707
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1708
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1709
;  char *p = "1.3.1.1";
	ldi R24,<L1000
	ldi R25,>L1000
	movw R10,R24
	.dbline 1712
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1713
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1714
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1715
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1716
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1005
L1004:
	.dbline 1718
;  
;  while (i < string_length){
	.dbline 1719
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
	.dbline 1720
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1721
; 	   }
L1005:
	.dbline 1718
	cp R22,R20
	cpc R23,R21
	brlt L1004
X232:
	.dbline 1722
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1724
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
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
L999:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1730
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1731
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1732
;  char *p = "1.3.1.2";
	ldi R24,<L1012
	ldi R25,>L1012
	movw R10,R24
	.dbline 1735
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1736
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1737
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1738
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1739
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1017
L1016:
	.dbline 1741
;  
;  while (i < string_length){
	.dbline 1742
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
	.dbline 1743
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1744
; 	   }
L1017:
	.dbline 1741
	cp R22,R20
	cpc R23,R21
	brlt L1016
X233:
	.dbline 1745
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1747
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1748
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
L1011:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_SNMP_OID_RESPONSE _MESSAGE_CREATOR_SNMP_OID_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_SNMP_OID_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 1753
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 1754
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 1755
;  char *p = "1.1";
	ldi R24,<L1024
	ldi R25,>L1024
	movw R10,R24
	.dbline 1758
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1759
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 1760
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 1761
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 1762
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1029
L1028:
	.dbline 1764
;  
;  while (i < string_length){
	.dbline 1765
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
	.dbline 1766
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 1767
; 	   }
L1029:
	.dbline 1764
	cp R22,R20
	cpc R23,R21
	brlt L1028
X234:
	.dbline 1768
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1770
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1771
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
L1023:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
_ParameterName::
	.blkb 4
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
	.dbsym e ParameterName _ParameterName S[.1]
_ParamName::
	.blkb 4
	.dbsym e ParamName _ParamName S[.1]
_ParameterWebsite::
	.blkb 4
	.dbsym e ParameterWebsite _ParameterWebsite S[.1]
_ParamWebsite::
	.blkb 4
	.dbsym e ParamWebsite _ParamWebsite S[.1]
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
_Parameter33::
	.blkb 4
	.dbsym e Parameter33 _Parameter33 S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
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
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L1024:
	.blkb 4
	.area idata
	.byte 49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L1012:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L1000:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L988:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,51,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L976:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,52,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L964:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,55,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L952:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L940:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,51,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L928:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,56,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L916:
	.blkb 4
	.area idata
	.byte 48,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L904:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L894:
	.blkb 13
	.area idata
	.byte 50,53,48,51,48,46,49,46,49,46,49,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L857:
	.blkb 4
	.area idata
	.byte 'Y,'e,'s,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L855:
	.blkb 3
	.area idata
	.byte 'N,'o,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L854:
	.blkb 21
	.area idata
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L817:
	.blkb 19
	.area idata
	.byte 'R,'e,'f,32,'I,'n,'p,'u,'t,32,'U,'n,'l,'o,'c,'k
	.byte 'e,'d,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L815:
	.blkb 3
	.area idata
	.byte 'O,'K,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L814:
	.blkb 12
	.area idata
	.byte 'C,'a,'r,'d,32,'S,'t,'a,'t,'u,'s,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L799:
	.blkb 17
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,32,60,35,48,48,'F,'F,48,48,62
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L798:
	.blkb 19
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,32,60,35,'F,'F,48,48,48
	.byte 48,62,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L757:
	.blkb 9
	.area idata
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L755:
	.blkb 7
	.area idata
	.byte 'L,'o,'c,'k,'e,'d,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
L754:
	.blkb 10
	.area idata
	.byte 'R,'e,'f,32,'I,'n,'p,'u,'t,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6203A\Software\atmel\v102\Dashboard.c
;  
; }
; 			
