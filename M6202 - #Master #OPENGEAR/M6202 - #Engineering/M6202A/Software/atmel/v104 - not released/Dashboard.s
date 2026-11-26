	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e dashboard_enabled _dashboard_enabled c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e create_message _create_message c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_psmpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e psmpte_alarm_enabled _psmpte_alarm_enabled c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e restart_sent _restart_sent c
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
	.byte 0,5
	.byte 4,0
	.byte 3,2
	.byte 3,3
	.byte 3,4
	.byte 3,5
	.dbsym e Menu2OID_Message _Menu2OID_Message A[14:14]kc
_Menu1OID_Message::
	.byte 0,0
	.byte 1,7
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 2,4
	.byte 2,5
	.byte 2,6
	.byte 2,7
	.dbsym e Menu1OID_Message _Menu1OID_Message A[18:18]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,6
	.byte 4,0
	.byte 3,2
	.byte 3,3
	.byte 3,4
	.byte 3,5
	.byte 3,1
	.dbsym e Menu3OID_Message _Menu3OID_Message A[16:16]kc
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
	.byte 0,17
	.byte 4,0
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 2,4
	.byte 2,5
	.byte 2,6
	.byte 1,5
	.byte 1,4
	.byte 1,7
	.byte 1,2
	.byte 3,1
	.byte 3,2
	.byte 3,3
	.byte 3,4
	.byte 1,11
	.byte 2,7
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
	.byte 'M,54
	.byte 50,48
	.byte 50,'A
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
_ParamName_Message::
	.byte 0,1
	.byte 7,36
	.byte 'M,'D
	.byte 45,'S
	.byte 'D,'I
	.byte 32,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'D,'e
	.byte 'm,'u
	.byte 'l,'t
	.byte 'i,'p
	.byte 'l,'e
	.byte 'x,'e
	.byte 'r,0
	.dbsym e ParamName_Message _ParamName_Message A[40:40]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,52
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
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
	.byte 13,'M
	.byte 'a,'n
	.byte 'u,'f
	.byte 'a,'c
	.byte 't,'u
	.byte 'r,'e
	.byte 'r,0
	.byte 0,0
	.dbsym e ParameterManu_Message _ParameterManu_Message A[26:26]kc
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
_Parameter21_Message::
	.byte 0,2
	.byte 1,'q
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
	.byte 93,5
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
	.byte 2,2
	.byte 22,'N
	.byte 'o,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'D,'e
	.byte 't,'e
	.byte 'c,'t
	.byte 'e,'d
	.byte 0,3
	.byte 2,20
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'D,'e
	.byte 'c,'o
	.byte 'd,'e
	.byte 'r,32
	.byte 'E,'r
	.byte 'r,'o
	.byte 'r,0
	.byte 4,1
	.byte 19,'V
	.byte 'o,'i
	.byte 'c,'e
	.byte 'o,'v
	.byte 'e,'r
	.byte 32,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.dbsym e Parameter21_Message _Parameter21_Message A[118:118]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
	.area lit(rom, con, rel)
_Parameter22_Message::
	.byte 0,2
	.byte 2,44
	.byte 0,2
	.byte 2,0
	.byte 0,1
	.byte 10,'S
	.byte 'D,'I
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,10
	.byte 25,3
	.byte 0,2
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 1,0
	.byte 3,'S
	.byte 'D,0
	.byte 2,0
	.byte 3,'H
	.byte 'D,0
	.dbsym e Parameter22_Message _Parameter22_Message A[48:48]kc
_Parameter23_Message::
	.byte 0,2
	.byte 3,'X
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 16,'G
	.byte 'r,32
	.byte 49,32
	.byte 'E,'m
	.byte 'b,'d
	.byte 32,'A
	.byte 'E,'S
	.byte 32,49
	.byte 0,2
	.byte 'A,4
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 11,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,45
	.byte 'P,'C
	.byte 'M,0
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
	.dbsym e Parameter23_Message _Parameter23_Message A[94:94]kc
_Parameter24_Message::
	.byte 0,2
	.byte 4,'X
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 16,'G
	.byte 'r,32
	.byte 49,32
	.byte 'E,'m
	.byte 'b,'d
	.byte 32,'A
	.byte 'E,'S
	.byte 32,50
	.byte 0,2
	.byte 'A,4
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 11,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,45
	.byte 'P,'C
	.byte 'M,0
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
	.dbsym e Parameter24_Message _Parameter24_Message A[94:94]kc
_Parameter25_Message::
	.byte 0,2
	.byte 5,'X
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 16,'G
	.byte 'r,32
	.byte 50,32
	.byte 'E,'m
	.byte 'b,'d
	.byte 32,'A
	.byte 'E,'S
	.byte 32,49
	.byte 0,2
	.byte 'A,4
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 11,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,45
	.byte 'P,'C
	.byte 'M,0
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
	.dbsym e Parameter25_Message _Parameter25_Message A[94:94]kc
_Parameter26_Message::
	.byte 0,2
	.byte 6,'X
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 16,'G
	.byte 'r,32
	.byte 50,32
	.byte 'E,'m
	.byte 'b,'d
	.byte 32,'A
	.byte 'E,'S
	.byte 32,50
	.byte 0,2
	.byte 'A,4
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 11,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,45
	.byte 'P,'C
	.byte 'M,0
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
	.dbsym e Parameter26_Message _Parameter26_Message A[94:94]kc
_Parameter27_Message::
	.byte 0,2
	.byte 7,48
	.byte 0,2
	.byte 2,0
	.byte 0,1
	.byte 14,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'D
	.byte 'e,'c
	.byte 'o,'d
	.byte 'e,'r
	.byte 0,10
	.byte 23,3
	.byte 0,0
	.byte 3,'O
	.byte 'K,0
	.byte 1,2
	.byte 6,'E
	.byte 'r,'r
	.byte 'o,'r
	.byte 0,2
	.byte 0,4
	.byte 'N,47
	.byte 'A,0
	.dbsym e Parameter27_Message _Parameter27_Message A[50:50]kc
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
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
_save_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e save_settings _save_settings c
	.area lit(rom, con, rel)
_Parameter32_Message::
	.byte 0,3
	.byte 2,215
	.byte 0,2
	.byte 2,1
	.byte 0,1
	.byte 5,'M
	.byte 'o,'d
	.byte 'e,0
	.byte 2,201
	.byte 4,0
	.byte 0,34
	.byte 50,32
	.byte 'G,'r
	.byte 'o,'u
	.byte 'p,32
	.byte 'D,'e
	.byte 'm,'u
	.byte 'x,32
	.byte 40,'N
	.byte 'o,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'D,'e
	.byte 'c,'o
	.byte 'd,'i
	.byte 'n,'g
	.byte 41,0
	.byte 0,1
	.byte 51,49
	.byte 32,'G
	.byte 'r,'o
	.byte 'u,'p
	.byte 32,'D
	.byte 'e,'m
	.byte 'u,'x
	.byte 32,40
	.byte 54,32
	.byte 'C,'h
	.byte 'a,'n
	.byte 'n,'e
	.byte 'l,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'D,'e
	.byte 'c,'o
	.byte 'd,'i
	.byte 'n,'g
	.byte 32,'a
	.byte 'n,'d
	.byte 32,49
	.byte 32,'P
	.byte 'C,'M
	.byte 41,0
	.byte 0,2
	.byte 41,49
	.byte 32,'G
	.byte 'r,'o
	.byte 'u,'p
	.byte 32,'D
	.byte 'e,'m
	.byte 'u,'x
	.byte 32,40
	.byte 56,32
	.byte 'C,'h
	.byte 'a,'n
	.byte 'n,'e
	.byte 'l,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'D,'e
	.byte 'c,'o
	.byte 'd,'i
	.byte 'n,'g
	.byte 41,0
	.byte 0,3
	.byte 62,49
	.byte 32,'G
	.byte 'r,'o
	.byte 'u,'p
	.byte 32,'D
	.byte 'e,'m
	.byte 'u,'x
	.byte 32,40
	.byte 54,32
	.byte 'C,'h
	.byte 'a,'n
	.byte 'n,'e
	.byte 'l,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'D,'e
	.byte 'c,'o
	.byte 'd,'i
	.byte 'n,'g
	.byte 32,'a
	.byte 'n,'d
	.byte 32,49
	.byte 32,'D
	.byte 'o,'w
	.byte 'n,'m
	.byte 'i,'x
	.byte 32,40
	.byte 'L,'t
	.byte 'R,'t
	.byte 41,41
	.byte 0
	.dbsym e Parameter32_Message _Parameter32_Message A[219:219]kc
_Parameter33_Message::
	.byte 0,3
	.byte 3,47
	.byte 2,2
	.byte 2,1
	.byte 0,9
	.byte 17,'G
	.byte 'r,'o
	.byte 'u,'p
	.byte 32,49
	.byte 32,'S
	.byte 'e,'l
	.byte 'e,'c
	.byte 't,'o
	.byte 'r,0
	.byte 2,21
	.byte 4,0
	.byte 0,2
	.byte 49,0
	.byte 0,1
	.byte 2,50
	.byte 0,0
	.byte 2,2
	.byte 51,0
	.byte 0,3
	.byte 2,52
	.byte 0
	.dbsym e Parameter33_Message _Parameter33_Message A[51:51]kc
_Parameter34_Message::
	.byte 0,3
	.byte 4,47
	.byte 2,2
	.byte 2,1
	.byte 0,9
	.byte 17,'G
	.byte 'r,'o
	.byte 'u,'p
	.byte 32,50
	.byte 32,'S
	.byte 'e,'l
	.byte 'e,'c
	.byte 't,'o
	.byte 'r,0
	.byte 2,21
	.byte 4,0
	.byte 0,2
	.byte 49,0
	.byte 0,1
	.byte 2,50
	.byte 0,0
	.byte 2,2
	.byte 51,0
	.byte 0,3
	.byte 2,52
	.byte 0
	.dbsym e Parameter34_Message _Parameter34_Message A[51:51]kc
_Parameter35_Message::
	.byte 0,3
	.byte 5,49
	.byte 2,2
	.byte 2,1
	.byte 0,13
	.byte 16,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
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
	.dbsym e Parameter35_Message _Parameter35_Message A[53:53]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
_psdi_format::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e psdi_format _psdi_format c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e paes4_lock _paes4_lock c
_pod31_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e pod31_mode _pod31_mode c
_auto_swap::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbsym e auto_swap _auto_swap c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 234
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
; unsigned char create_message = YES;
; unsigned char smpte_alarm_enabled = NO, psmpte_alarm_enabled = 0xFF;
; unsigned char restore_start = NO, restart_sent = NO;
; 
; char Current_Message[260];
; void MESSAGE_CREATOR_PARAMETER_40(void);
; MultiFrameMessage Current_Message_Parameter;
; void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2);
; void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data);
; 
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x0, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 5, 4,0, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 3,5}; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 7, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 0x02, 0x05, 0x02, 0x06, 2,7}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x00, 6, 4,0, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 3,5,0x03, 0x01}; 
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 17, 4,0, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04,
; 	 					    0x02, 0x05, 0x02, 0x06, 0x01, 0x05, 0x01, 0x04, 0x01, 0x07, 0x01, 0x02, 0x03, 0x01,
; 							0x03, 0x02, 0x03, 0x03, 0x03, 0x04, 0x01, 0x0B, 0x02, 0x07, 3,5, }; 
; 
; #ifdef WARD_BECK
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 5, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04};
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
; #endif
; 
; #ifdef ROSS_VIDEO
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 15, chR, cho, chs, chs, SPACE, chV, chi, chd, che, cho, SPACE, chL, cht, chd, NULL};
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x07, 0x01, 0x02, 0x01, 0x0B}; 
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO2, chA, NULL};
; #endif
; 							
; const char ParamName_Message[] = {0x00, 0x01, 0x07, 36, 
; 	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
; 						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
; 						 chA, chu, chd, chi, cho, SPACE,
; 						 chD, che, chm, chu, chl, cht, chi, chp, chl, che, chx, che, chr, NULL};
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; 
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
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
; 							che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; // CARD STATUS
; const char Parameter21_Message[] = {0x00, 2, 1, 113, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 93, 5, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x02, 22, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL,
; 							0x03, 0x02, 20, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr, SPACE, chE, chr, chr, cho, chr, NULL,
; 							0x04, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL
; 							};
; 
; unsigned char signal_status_change = YES;
; 							
; 
; // SDI FORMAT
; const char Parameter22_Message[] = {0x00, 0x02, 0x02, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 10, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							ALARM_TABLE, 25, 3, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 3, chS, chD, NULL, 
; 							0x02, 0x00, 3, chH, chD, NULL,
; 							};
; // AES1
; const char Parameter23_Message[] = {0x00, 2, 3, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO1, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // AES2 
; const char Parameter24_Message[] = {0x00, 2, 4, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO1, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; // AES3
; const char Parameter25_Message[] = {0x00, 2, 5, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO2, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; // AES4 
; const char Parameter26_Message[] = {0x00, 2, 6, 88, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 16, chG, chr, SPACE, NO2, SPACE, chE, chm, chb, chd, SPACE, chA, chE, chS, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; // DOLBY DECODER INSTALLED
; const char Parameter27_Message[] = {0x00, 0x02, 0x07, 48, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 14, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr, NULL, 
; 							ALARM_TABLE, 23, 3, 
; 							0x00, 0x00, 3, chO, chK, NULL,
; 							0x01, 0x02, 6, chE, chr, chr, cho, chr, NULL, 
; 							0x02, 0x00, 4, chN, F_SLASH, chA, NULL,
; 							};
; 							
; 							
; // SET AND SAVE 
; const char Parameter31_Message[] = {0x00, 3, 1, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_PROMPT, 9, chS, che, cht, cht, chi, chn, chg, chs,
; 							NULL, CHOICE_CONSTRAINT, 9, 1, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL};
; 							
; unsigned char save_settings = NO;
; 
; /*// MODE 
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chM, cho, chd, che, NULL,
; 							CHOICE_CONSTRAINT, 21, 4, 
; 							0x00, 0x00, 2, NO1, NULL, 
; 							0x00, 0x01, 2, NO2, NULL,
; 							0x00, 0x02, 2, NO3, NULL,
; 							0x00, 0x03, 2, NO4, NULL};*/
; // MODE 
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 215, 0, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 5, chM, cho, chd, che, NULL,
; 							CHOICE_CONSTRAINT, 201, 4, 
; 							0x00, 0x00, 34, NO2, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
; 							chN, cho, SPACE, chD, cho, chl, chb, chy, SPACE, 
; 							chD, che, chc, cho, chd, chi, chn, chg, CLOSED_BRACKET, NULL, 
; 							
; 							0x00, 0x01, 51, NO1, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
; 							NO6, SPACE, chC, chh, cha, chn, chn, che, chl, SPACE, chD, cho, chl, chb, chy, SPACE, 
; 							chD, che, chc, cho, chd, chi, chn, chg, SPACE, cha, chn, chd, SPACE, NO1, SPACE, chP, chC, chM, CLOSED_BRACKET, NULL, 
; 							
; 							0x00, 0x02, 41, NO1, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
; 							NO8, SPACE, chC, chh, cha, chn, chn, che, chl, SPACE, chD, cho, chl, chb, chy, SPACE, 
; 							chD, che, chc, cho, chd, chi, chn, chg, CLOSED_BRACKET, NULL, 
; 							
; 							0x00, 0x03, 62, NO1, SPACE, chG, chr, cho, chu, chp, SPACE, chD, che, chm, chu, chx, SPACE, OPEN_BRACKET,
; 							NO6, SPACE, chC, chh, cha, chn, chn, che, chl, SPACE, chD, cho, chl, chb, chy, SPACE, 
; 							chD, che, chc, cho, chd, chi, chn, chg, SPACE, cha, chn, chd, SPACE, NO1, SPACE, chD, cho, chw, chn, chm, chi, chx,
; 							SPACE, OPEN_BRACKET, chL, cht, chR, cht, CLOSED_BRACKET, CLOSED_BRACKET, NULL, 
; 							};
; 
; 
; // FIRST GROUP SELECTOR
; const char Parameter33_Message[] = {0x00, 0x03, 0x03, 47, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 17, chG, chr, cho, chu, chp, SPACE, NO1, SPACE, chS, che, chl, che, 
; 							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 
; 							2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL, 0x00, 0x03, 2, NO4, NULL};
; 
; /// SECOND GROUP SELECTOR
; const char Parameter34_Message[] = {0x00, 0x03, 0x04, 47, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_HORIZONTAL, 17, chG, chr, cho, chu, chp, SPACE, NO2, SPACE, chS, che, chl, che, 
; 							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 0x00, 0x00, 2, NO1, NULL, 0x00, 0x01, 
; 							2, NO2, NULL, 0x00, 0x02, 2, NO3, NULL, 0x00, 0x03, 2, NO4, NULL};
; 
; // AUTO SWAP 
; const char Parameter35_Message[] = {0x00, 0x03, 0x05, 49, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 
; 							16, chD, cho, chl, chb, chy, SPACE, chA, chu, cht, cho, SPACE, chS, chw, cha, chp, NULL, 
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; 		
; MultiFrameMessage Parameter21, Parameter22, Parameter23;
; MultiFrameMessage Parameter24, Parameter25, Parameter26, Parameter27;
; MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuSet, MenuSet1;
; MultiFrameMessage MenuName, MenuName0, MenuName1;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParameterName, ParameterWebsite, ParamName, ParamWebsite;
; 
; unsigned char sdi_format, aes1_lock, aes2_lock, aes3_lock, aes4_lock;
; unsigned char psdi_format = 0, paes1_lock = 0, paes2_lock = 0, paes3_lock = 0, paes4_lock = 0;
; unsigned char pod31_mode = 0;
; unsigned char auto_swap = YES;
; unsigned char pgroup_sel1, pgroup_sel2;
; unsigned char ppod31_mode, pauto_swap;
; 							
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void CAN_TX_TIMER(void);
; extern void CANTX(unsigned char MOB_identifier);
; 
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 235
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X15
	xjmp L4
X15:
X0:
	.dbline 235
	.dbline 236
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L6
X1:
	.dbline 236
	.dbline 237
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 238
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 239
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 240
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 241
; 	   }
	xjmp L7
L6:
	.dbline 242
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L8
X2:
	.dbline 242
	.dbline 243
;  	   parameter_refresh = AES2_LOCK;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 244
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 245
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 246
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 247
; 	   }
	xjmp L9
L8:
	.dbline 248
;  	else if (aes3_lock != paes3_lock){
	lds R2,_paes3_lock
	lds R3,_aes3_lock
	cp R3,R2
	breq L10
X3:
	.dbline 248
	.dbline 249
;  	   parameter_refresh = AES3_LOCK;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 250
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 251
; 	   paes3_lock = aes3_lock;
	mov R2,R3
	sts _paes3_lock,R2
	.dbline 252
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 253
; 	   }
	xjmp L11
L10:
	.dbline 254
;  	else if (aes4_lock != paes4_lock){
	lds R2,_paes4_lock
	lds R3,_aes4_lock
	cp R3,R2
	breq L12
X4:
	.dbline 254
	.dbline 255
;  	   parameter_refresh = AES4_LOCK;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 256
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 257
; 	   paes4_lock = aes4_lock;
	mov R2,R3
	sts _paes4_lock,R2
	.dbline 258
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 259
; 	   }
	xjmp L13
L12:
	.dbline 260
; 	else if (sdi_format != psdi_format){
	lds R2,_psdi_format
	lds R3,_sdi_format
	cp R3,R2
	breq L14
X5:
	.dbline 260
	.dbline 261
;  	   parameter_refresh = SDI_FORMAT;
	clr R2
	sts _parameter_refresh,R2
	.dbline 262
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 263
; 	   psdi_format = sdi_format;
	mov R2,R3
	sts _psdi_format,R2
	.dbline 264
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 265
; 	   }
	xjmp L15
L14:
	.dbline 271
; /* 	else if (auto_swap != pauto_swap){
;  	   parameter_refresh = AUTO_SWAP;
; 	   parameter_change = YES;
; 	   pauto_swap = auto_swap;
; 	   }*/
;  	else if (pod31_mode != ppod31_mode){
	lds R2,_ppod31_mode
	lds R3,_pod31_mode
	cp R3,R2
	breq L16
X6:
	.dbline 271
	.dbline 272
;  	   parameter_refresh = POD31_MODE;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 273
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 274
; 	   ppod31_mode = pod31_mode;
	mov R2,R3
	sts _ppod31_mode,R2
	.dbline 276
; 	   //mode_changed = YES;
; 	   }
	xjmp L17
L16:
	.dbline 277
;  	else if (group_sel1 != pgroup_sel1){
	lds R2,_pgroup_sel1
	lds R3,_group_sel1
	cp R3,R2
	breq L18
X7:
	.dbline 277
	.dbline 278
;  	   parameter_refresh = GROUP_SEL1;
	ldi R24,6
	sts _parameter_refresh,R24
	.dbline 279
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 280
; 	   pgroup_sel1 = group_sel1;
	mov R2,R3
	sts _pgroup_sel1,R2
	.dbline 281
; 	   }
	xjmp L19
L18:
	.dbline 282
;  	else if (group_sel2 != pgroup_sel2){
	lds R2,_pgroup_sel2
	lds R3,_group_sel2
	cp R3,R2
	breq L20
X8:
	.dbline 282
	.dbline 283
;  	   parameter_refresh = GROUP_SEL2;
	ldi R24,7
	sts _parameter_refresh,R24
	.dbline 284
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 285
; 	   pgroup_sel2 = group_sel2;
	mov R2,R3
	sts _pgroup_sel2,R2
	.dbline 286
; 	   }
	xjmp L21
L20:
	.dbline 287
; 	else if (Dolby_card_installed != pDolby_card_installed){// || (mode_changed == YES)){
	lds R2,_pDolby_card_installed
	lds R3,_Dolby_card_installed
	cp R3,R2
	breq L22
X9:
	.dbline 287
	.dbline 288
;  	   parameter_refresh = DOLBY_DECODER;
	ldi R24,8
	sts _parameter_refresh,R24
	.dbline 289
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 290
; 	   pDolby_card_installed = Dolby_card_installed;
	mov R2,R3
	sts _pDolby_card_installed,R2
	.dbline 292
; 	   //mode_changed = NO;
; 	   }
	xjmp L23
L22:
	.dbline 293
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L24
X10:
	.dbline 293
	.dbline 294
; 	   parameter_refresh = SIGNAL_STATUS;
	ldi R24,9
	sts _parameter_refresh,R24
	.dbline 295
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 296
; 	   signal_status_change = NO;
	clr R2
	sts _signal_status_change,R2
	.dbline 297
; 	   }
	xjmp L25
L24:
	.dbline 298
; 	else if (smpte_alarm_enabled != psmpte_alarm_enabled){
	lds R2,_psmpte_alarm_enabled
	lds R3,_smpte_alarm_enabled
	cp R3,R2
	breq L26
X11:
	.dbline 298
	.dbline 299
; 	   parameter_refresh = SIGNAL_STATUS;
	ldi R24,9
	sts _parameter_refresh,R24
	.dbline 300
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 301
; 	   psmpte_alarm_enabled = smpte_alarm_enabled;
	mov R2,R3
	sts _psmpte_alarm_enabled,R2
	.dbline 302
; 	   }
	xjmp L27
L26:
	.dbline 303
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L28
X12:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L28
X13:
	.dbline 303
	.dbline 304
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,9
	brne L30
X14:
	.dbline 305
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L31
L30:
	.dbline 307
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L31:
	.dbline 308
; 	   }
L28:
L27:
L25:
L23:
L21:
L19:
L17:
L15:
L13:
L11:
L9:
L7:
	.dbline 309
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
	.dbline 316
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 319
;    unsigned char temp;
; 
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 320
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 321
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
	.dbline 323
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 324
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 325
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
	.dbline 327
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 328
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 329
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
	.dbline 331
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 332
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 333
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
	.dbline 335
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 336
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 337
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
	.dbline 339
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 340
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 341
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
	.dbline 343
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,18
	.dbline 344
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 345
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
	.dbline 347
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,14
	.dbline 348
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 349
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
	.dbline 351
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,16
	.dbline 352
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 353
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
	.dbline 355
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,40
	.dbline 356
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 357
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
	.dbline 359
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,118
	.dbline 360
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 361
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
	.dbline 363
;    
;    temp = sizeof(Parameter22_Message);
	ldi R20,48
	.dbline 364
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 365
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
	.dbline 367
;    
;    temp = sizeof(Parameter23_Message);
	ldi R20,94
	.dbline 368
;    Parameter23.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23+1,R3
	sts _Parameter23,R2
	.dbline 369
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
	.dbline 371
;    
;    temp = sizeof(Parameter24_Message);
	.dbline 372
;    Parameter24.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24+1,R3
	sts _Parameter24,R2
	.dbline 373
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
	.dbline 375
;    
;    temp = sizeof(Parameter25_Message);
	.dbline 376
;    Parameter25.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter25+1,R3
	sts _Parameter25,R2
	.dbline 377
;    Parameter25.CRC = getMessageCrc(Parameter25_Message, Parameter25.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter25
	lds R19,_Parameter25+1
	ldi R16,<_Parameter25_Message
	ldi R17,>_Parameter25_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter25+2+1,R11
	sts _Parameter25+2,R10
	.dbline 379
;    
;    temp = sizeof(Parameter26_Message);
	.dbline 380
;    Parameter26.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter26+1,R3
	sts _Parameter26,R2
	.dbline 381
;    Parameter26.CRC = getMessageCrc(Parameter26_Message, Parameter26.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter26
	lds R19,_Parameter26+1
	ldi R16,<_Parameter26_Message
	ldi R17,>_Parameter26_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter26+2+1,R11
	sts _Parameter26+2,R10
	.dbline 383
;    
;    temp = sizeof(Parameter27_Message);
	ldi R20,50
	.dbline 384
;    Parameter27.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter27+1,R3
	sts _Parameter27,R2
	.dbline 385
;    Parameter27.CRC = getMessageCrc(Parameter27_Message, Parameter27.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter27
	lds R19,_Parameter27+1
	ldi R16,<_Parameter27_Message
	ldi R17,>_Parameter27_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter27+2+1,R11
	sts _Parameter27+2,R10
	.dbline 387
;    
;    temp = sizeof(Parameter31_Message);
	ldi R20,31
	.dbline 388
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 389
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
	.dbline 391
;    
;    WDR();
	wdr
	.dbline 393
;    
;    temp = sizeof(Parameter32_Message);
	ldi R20,219
	.dbline 394
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 395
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
	.dbline 397
;    
;    temp = sizeof(Parameter33_Message);
	ldi R20,51
	.dbline 398
;    Parameter33.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33+1,R3
	sts _Parameter33,R2
	.dbline 399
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
	.dbline 401
;    
;    temp = sizeof(Parameter34_Message);
	.dbline 402
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 403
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
	.dbline 405
;   
;    temp = sizeof(Parameter35_Message);
	ldi R20,53
	.dbline 406
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 407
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
	.dbline 409
;   
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 410
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 411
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
	.dbline 413
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 414
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 415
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
	.dbline 417
; 
;    temp = sizeof(ParameterManu_Message);
	.dbline 418
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 419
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
	.dbline 421
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 422
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 423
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
	.dbline 425
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 426
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 427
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
	.dbline 429
;       
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 430
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 431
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
	.dbline 433
;   	   
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 434
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 435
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
	.dbline 437
;    
;    WDR();
	wdr
	.dbline 439
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 440
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 441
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
	.dbline 443
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 444
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 445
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
	.dbline 447
;    
;    WDR();
	wdr
	.dbline 449
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,40
	.dbline 450
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 451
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
	.dbline -2
L32:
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
	.dbline 456
;    
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 457
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X57
	xjmp L66
X57:
X16:
	.dbline 457
	.dbline 458
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 459
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X58
	xjmp L68
X58:
X17:
	lds R2,_restart_sent
	tst R2
	brne L68
X18:
	.dbline 459
	.dbline 461
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 462
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 463
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 465
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 466
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 467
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
	.dbline 469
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
	.dbline 472
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 473
; 		  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 474
; 	   	  }
	xjmp L67
L68:
	.dbline 475
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X59
	xjmp L71
X59:
X19:
	lds R2,_restore_start
	tst R2
	breq X60
	xjmp L71
X60:
X20:
	.dbline 475
	.dbline 477
;     		//COM_ACTIVITY_LED_ON;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 478
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 480
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X61
	xjmp L73
X61:
X21:
	.dbline 480
	.dbline 481
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 482
; 			   destination_address = GEAR_CONTROLLER;
	clr R2
	sts _destination_address,R2
	.dbline 483
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
	ldi R24,201
	sts _message_type_response,R24
	.dbline 484
; 			   message_type = CANMSG_GET_PARAM;
	ldi R24,73
	sts _message_type,R24
	.dbline 486
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
	ldi R24,13
	sts _mob_temp,R24
	.dbline 487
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
	.dbline 488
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
	.dbline 490
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L79
X22:
	.dbline 490
	.dbline 491
; 			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,3,aes1_lock);
	lds R2,_aes1_lock
	std y+0,R2
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 492
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 493
; 			   	  }
L79:
	.dbline 495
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
	.dbline 496
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X62
	xjmp L74
X62:
X23:
	.dbline 497
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 498
; 		 	   }
	xjmp L74
L73:
	.dbline 500
; 			
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X63
	xjmp L83
X63:
X24:
	.dbline 500
	.dbline 501
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 502
; 			   destination_address = GEAR_CONTROLLER;
	clr R2
	sts _destination_address,R2
	.dbline 503
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
	ldi R24,201
	sts _message_type_response,R24
	.dbline 504
; 			   message_type = CANMSG_GET_PARAM;
	ldi R24,73
	sts _message_type,R24
	.dbline 506
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
	ldi R24,13
	sts _mob_temp,R24
	.dbline 507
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
	.dbline 508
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
	.dbline 510
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L89
X25:
	.dbline 510
	.dbline 511
; 			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,4,aes2_lock);
	lds R2,_aes2_lock
	std y+0,R2
	ldi R18,4
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 512
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 513
; 			   	  }
L89:
	.dbline 515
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
	.dbline 516
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X64
	xjmp L84
X64:
X26:
	.dbline 517
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 518
; 		 	   }
	xjmp L84
L83:
	.dbline 520
; 			
; 			else if (parameter_refresh == AES3_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X65
	xjmp L93
X65:
X27:
	.dbline 520
	.dbline 521
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 522
; 			   destination_address = GEAR_CONTROLLER;
	clr R2
	sts _destination_address,R2
	.dbline 523
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
	ldi R24,201
	sts _message_type_response,R24
	.dbline 524
; 			   message_type = CANMSG_GET_PARAM;
	ldi R24,73
	sts _message_type,R24
	.dbline 526
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
	ldi R24,13
	sts _mob_temp,R24
	.dbline 527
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
	.dbline 528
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
	.dbline 530
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L99
X28:
	.dbline 530
	.dbline 531
; 			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,5,aes3_lock);
	lds R2,_aes3_lock
	std y+0,R2
	ldi R18,5
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 532
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 533
; 			   	  }
L99:
	.dbline 535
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
	.dbline 536
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X66
	xjmp L94
X66:
X29:
	.dbline 537
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 538
; 		 	   }
	xjmp L94
L93:
	.dbline 540
; 			
; 			else if (parameter_refresh == AES4_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X67
	xjmp L103
X67:
X30:
	.dbline 540
	.dbline 541
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 542
; 			   destination_address = GEAR_CONTROLLER;
	clr R2
	sts _destination_address,R2
	.dbline 543
; 			   message_type_response = BIT7 | CANMSG_GET_PARAM; 
	ldi R24,201
	sts _message_type_response,R24
	.dbline 544
; 			   message_type = CANMSG_GET_PARAM;
	ldi R24,73
	sts _message_type,R24
	.dbline 546
; 			   
; 			   mob_temp = NO_MOb_buffers-2;
	ldi R24,13
	sts _mob_temp,R24
	.dbline 547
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
	.dbline 548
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
	.dbline 550
; 			   
; 			   if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L109
X31:
	.dbline 550
	.dbline 551
; 			   	  MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,6,aes4_lock);
	lds R2,_aes4_lock
	std y+0,R2
	ldi R18,6
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 552
; 			   	  create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 553
; 			   	  }
L109:
	.dbline 555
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
	.dbline 556
; 		 	   if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X68
	xjmp L104
X68:
X32:
	.dbline 557
; 			   	  create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 558
; 		 	   }
	xjmp L104
L103:
	.dbline 560
; 			 
; 			 else if (parameter_refresh == SDI_FORMAT){ 
	lds R2,_parameter_refresh
	tst R2
	breq X69
	xjmp L113
X69:
X33:
	.dbline 560
	.dbline 561
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 562
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 563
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
	.dbline 565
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
	.dbline 566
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
	.dbline 568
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
	.dbline 570
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L122
X34:
	.dbline 570
	.dbline 571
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
	.dbline 572
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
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
	.dbline 573
; 			   	  }
	xjmp L114
L122:
	.dbline 574
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	brne L128
X35:
	.dbline 574
	.dbline 575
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
	.dbline 576
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // HD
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
	.dbline 577
; 			   	  }
	xjmp L114
L128:
	.dbline 578
; 			   else{
	.dbline 579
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
	.dbline 580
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
	.dbline 581
; 				  }
	.dbline 583
; 			   
; 			   }
	xjmp L114
L113:
	.dbline 585
; 		    
; 			else if (parameter_refresh == POD31_MODE){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X70
	xjmp L138
X70:
X36:
	.dbline 585
	.dbline 586
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 587
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 588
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
	.dbline 590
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
	.dbline 591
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
	.dbline 593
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
	.dbline 595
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
	.dbline 596
;  		   	   MOb_buffer[MOB_buffer_free].buffer[5] = pod31_mode;  // mode
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_pod31_mode
	std z+0,R2
	.dbline 598
; 			   //MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // mode
; 			   }
	xjmp L139
L138:
	.dbline 599
; 		    else if (parameter_refresh == GROUP_SEL1){ 
	lds R24,_parameter_refresh
	cpi R24,6
	breq X71
	xjmp L151
X71:
X37:
	.dbline 599
	.dbline 600
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 601
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 602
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
	.dbline 604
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
	.dbline 605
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
	.dbline 607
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
	.dbline 609
; 		 	   // value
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
	.dbline 610
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  // GROUP 1 SELECTOR
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_group_sel1
	std z+0,R2
	.dbline 611
; 			   }
	xjmp L152
L151:
	.dbline 612
; 		     else if (parameter_refresh == GROUP_SEL2){ 
	lds R24,_parameter_refresh
	cpi R24,7
	breq X72
	xjmp L164
X72:
X38:
	.dbline 612
	.dbline 613
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 614
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 615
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
	.dbline 617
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
	.dbline 618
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
	.dbline 620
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
	.dbline 622
; 		 	   // value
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
	.dbline 623
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  // GROUP 2 SELECTOR
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_group_sel2
	std z+0,R2
	.dbline 624
; 			   }
	xjmp L165
L164:
	.dbline 625
; 		     else if (parameter_refresh == AUTO_SWAP){ 
	lds R24,_parameter_refresh
	cpi R24,20
	breq X73
	xjmp L177
X73:
X39:
	.dbline 625
	.dbline 626
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 627
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 628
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
	.dbline 630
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
	.dbline 631
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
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
	.dbline 633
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
	.dbline 635
; 		 	   // value
; 		 	   if (auto_swap == YES){
	lds R24,_auto_swap
	cpi R24,1
	brne L186
X40:
	.dbline 635
	.dbline 636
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
	.dbline 637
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
	.dbline 638
; 			   	  }
	xjmp L178
L186:
	.dbline 639
; 			   else{
	.dbline 640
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
	.dbline 641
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
	.dbline 642
; 			   	  }
	.dbline 643
; 			   }
	xjmp L178
L177:
	.dbline 645
; 		       
; 			else if (parameter_refresh == DOLBY_DECODER){ 
	lds R24,_parameter_refresh
	cpi R24,8
	breq X74
	xjmp L196
X74:
X41:
	.dbline 645
	.dbline 646
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 647
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 648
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
	.dbline 650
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
	.dbline 651
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x07;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,7
	std z+0,R24
	.dbline 653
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
	.dbline 655
; 		 	   // value
; 		 	   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L205
X42:
	.dbline 655
	.dbline 656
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
	.dbline 657
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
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
	.dbline 658
; 			   	  }
	xjmp L197
L205:
	.dbline 659
; 			   else if (pod31_mode == 0){
	lds R2,_pod31_mode
	tst R2
	brne L211
X43:
	.dbline 659
	.dbline 660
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
	.dbline 661
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // N/A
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
	.dbline 662
; 			   	  }
	xjmp L197
L211:
	.dbline 663
; 			   else{
	.dbline 664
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
	.dbline 665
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
	.dbline 666
; 			   	  }
	.dbline 667
; 			   }
	xjmp L197
L196:
	.dbline 669
; 		    
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R24,_parameter_refresh
	cpi R24,9
	breq X75
	xjmp L221
X75:
X44:
	.dbline 669
	.dbline 670
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 671
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 672
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 673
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
	.dbline 675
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
	.dbline 676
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
	.dbline 678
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
	.dbline 680
; 		 		 // value
; 				 if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_sdi_format
	tst R2
	brne L230
X45:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L230
X46:
	.dbline 680
	.dbline 681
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
	.dbline 682
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // sdi no lock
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
	.dbline 683
; 			   	 	}
	xjmp L231
L230:
	.dbline 684
; 				 else if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (aes3_lock == NO_LOCK) && (aes4_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L236
X47:
	lds R2,_aes2_lock
	tst R2
	brne L236
X48:
	lds R2,_aes3_lock
	tst R2
	brne L236
X49:
	lds R2,_aes4_lock
	tst R2
	brne L236
X50:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L236
X51:
	.dbline 684
	.dbline 685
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
	.dbline 686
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
	.dbline 687
; 			   	 	}
	xjmp L237
L236:
	.dbline 688
; 				 else if ((Dolby_card_installed == NO) && (pod31_mode > 0) && (smpte_alarm_enabled)){  
	lds R2,_Dolby_card_installed
	tst R2
	brne L242
X52:
	ldi R24,0
	lds R2,_pod31_mode
	cp R24,R2
	brsh L242
X53:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L242
X54:
	.dbline 688
	.dbline 689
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
	.dbline 690
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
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
	.dbline 691
; 			   		}
	xjmp L243
L242:
	.dbline 692
; 		    	 else{
	.dbline 693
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
	.dbline 694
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
	.dbline 695
; 			   	 	}
L243:
L237:
L231:
	.dbline 696
; 			     }
L221:
L197:
L178:
L165:
L152:
L139:
L114:
L104:
L94:
L84:
L74:
	.dbline 701
; 			  
; 			//parameter_tx_complete = YES;
; 			//parameter_change = NO;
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
	.dbline 702
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 705
; 	   		
; 			//added 19 jan 09
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	brne L252
X55:
	.dbline 705
	.dbline 706
; 			   parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 707
; 			   parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 708
; 			   }
L252:
	.dbline 710
; 			 
; 			time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 712
; 	   
; 	   		}
	xjmp L67
L71:
	.dbline 713
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L67
X56:
	.dbline 713
	.dbline 714
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 716
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 717
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 719
; 	   
; 			}
	.dbline 721
; 	   
; 	}
	xjmp L67
L66:
	.dbline 723
;  else
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
L67:
	.dbline -2
L65:
	.dbline 0 ; func end
	adiw R28,5
	ld R10,y+
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1060:
	.word `L1051
	.word `L257
	.word `L260
	.word `L267
	.word `L275
	.word `L257
	.word `L405
	.word `L714
	.word `L257
	.word `L257
	.word `L257
	.word `L257
	.word `L257
	.word `L975
	.word `L985
	.word `L1009
	.word `L1029
	.word `L257
	.word `L257
	.word `L1053
	.word `L1055
	.word `L1057
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 727
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 728
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 729
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X224
	xjmp L257
X224:
X76:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X225
	xjmp L257
X225:
X77:
	ldi R24,<L1060
	ldi R25,>L1060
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
X78:
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
	.dbline 729
L260:
	.dbline 732
;  	case CANMSG_GET_NUMPARAMS:
; 		 //initial_start = YES; //TRAP RESTART has been acknowledged
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 733
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 734
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 735
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 738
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
	.dbline 740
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
	.dbline 741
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
	.dbline 744
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L258
L267:
	.dbline 746
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 748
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
	brne L268
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L268
X80:
	.dbline 748
	.dbline 749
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
	.dbline 750
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 751
; 			}
	xjmp L258
L268:
	.dbline 752
; 		 else{
	.dbline 753
; 		 	 ERROR_LED_ON;
	sbi 0xe,6
	.dbline 754
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 755
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 756
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 759
; 		 
; 		 	 // return code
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
	.dbline 760
; 			 } 
	.dbline 761
; 		 break;
	xjmp L258
L275:
	.dbline 763
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 764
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
	brne L276
X81:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L276
X82:
	.dbline 764
	.dbline 765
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
	.dbline 766
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 767
; 		 	}
	xjmp L258
L276:
	.dbline 768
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
	brne L282
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L282
X84:
	.dbline 768
	.dbline 769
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
	.dbline 770
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 771
; 		 	}
	xjmp L258
L282:
	.dbline 772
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
	breq X226
	xjmp L288
X226:
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L288
X86:
	.dbline 772
	.dbline 773
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L294
X87:
	.dbline 773
	.dbline 774
; 			   MESSAGE_CREATOR_PARAMETER_23(2,3);
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 775
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 776
; 			   }
L294:
	.dbline 778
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
	.dbline 779
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 780
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X227
	xjmp L258
X227:
X88:
	.dbline 781
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 782
; 		 	}
	xjmp L258
L288:
	.dbline 783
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
	breq X228
	xjmp L298
X228:
X89:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L298
X90:
	.dbline 783
	.dbline 784
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L304
X91:
	.dbline 784
	.dbline 785
; 			   MESSAGE_CREATOR_PARAMETER_23(2,4);
	ldi R18,4
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 786
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 787
; 			   }
L304:
	.dbline 789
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
	.dbline 790
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 791
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X229
	xjmp L258
X229:
X92:
	.dbline 792
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 793
; 		 	}
	xjmp L258
L298:
	.dbline 794
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	breq X230
	xjmp L308
X230:
X93:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L308
X94:
	.dbline 794
	.dbline 795
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L314
X95:
	.dbline 795
	.dbline 796
; 			   MESSAGE_CREATOR_PARAMETER_23(2,5);
	ldi R18,5
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 797
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 798
; 			   }
L314:
	.dbline 800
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
	.dbline 801
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 802
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X231
	xjmp L258
X231:
X96:
	.dbline 803
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 804
; 		 	}
	xjmp L258
L308:
	.dbline 805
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
	breq X232
	xjmp L318
X232:
X97:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L318
X98:
	.dbline 805
	.dbline 806
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L324
X99:
	.dbline 806
	.dbline 807
; 			   MESSAGE_CREATOR_PARAMETER_23(2,6);
	ldi R18,6
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23
	.dbline 808
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 809
; 			   }
L324:
	.dbline 811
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
	.dbline 812
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 813
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X233
	xjmp L258
X233:
X100:
	.dbline 814
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 815
; 		 	}
	xjmp L258
L318:
	.dbline 816
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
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
	brne L328
X101:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L328
X102:
	.dbline 816
	.dbline 817
; 		 	frame_count = MultiFrameMessageTransmission(Parameter27, Parameter27_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter27_Message
	ldi R19,>_Parameter27_Message
	ldi R24,<_Parameter27
	ldi R25,>_Parameter27
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 818
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 819
; 		 	}
	xjmp L258
L328:
	.dbline 820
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
	brne L334
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L334
X104:
	.dbline 820
	.dbline 821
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
	.dbline 822
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 823
; 		 	}
	xjmp L258
L334:
	.dbline 824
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
	brne L340
X105:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L340
X106:
	.dbline 824
	.dbline 825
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
	.dbline 826
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 827
; 		 	}
	xjmp L258
L340:
	.dbline 828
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
	brne L346
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L346
X108:
	.dbline 828
	.dbline 829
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
	.dbline 830
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 831
; 		 	}
	xjmp L258
L346:
	.dbline 832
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
	brne L352
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L352
X110:
	.dbline 832
	.dbline 833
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
	.dbline 834
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 835
; 		 	}
	xjmp L258
L352:
	.dbline 836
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
	brne L358
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L358
X112:
	.dbline 836
	.dbline 837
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
	.dbline 838
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 839
; 		 	}
	xjmp L258
L358:
	.dbline 840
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
	breq X234
	xjmp L364
X234:
X113:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L364
X114:
	.dbline 840
	.dbline 841
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L370
X115:
	.dbline 841
	.dbline 842
; 			   MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 843
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 844
; 			   }
L370:
	.dbline 846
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
	.dbline 847
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 848
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X235
	xjmp L258
X235:
X116:
	.dbline 849
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 850
; 		 	}
	xjmp L258
L364:
	.dbline 851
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
	brne L374
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L374
X118:
	.dbline 851
	.dbline 852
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
	.dbline 853
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 854
; 		 	}
	xjmp L258
L374:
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
	brne L380
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L380
X120:
	.dbline 855
	.dbline 856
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
	.dbline 857
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 858
; 		 	}
	xjmp L258
L380:
	.dbline 859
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
	brne L386
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L386
X122:
	.dbline 859
	.dbline 860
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
	.dbline 861
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 862
; 		 	}
	xjmp L258
L386:
	.dbline 863
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
	brne L392
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L392
X124:
	.dbline 863
	.dbline 864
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
	.dbline 865
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 866
; 		 	}
	xjmp L258
L392:
	.dbline 867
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
	brne L398
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L398
X126:
	.dbline 867
	.dbline 868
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
	.dbline 869
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 870
; 		 	}
	xjmp L258
L398:
	.dbline 872
; 		 
; 		 else{
	.dbline 874
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 875
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 876
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 879
; 		 
; 		 	 // return code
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
	.dbline 880
; 			 } 
	.dbline 882
; 		 
; 		 break;
	xjmp L258
L405:
	.dbline 884
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 885
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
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
	breq X236
	xjmp L406
X236:
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L406
X128:
	.dbline 885
	.dbline 886
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L412
X129:
	.dbline 886
	.dbline 887
; 			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,3,aes1_lock);
	lds R2,_aes1_lock
	std y+0,R2
	ldi R18,3
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 888
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 889
; 			   }
L412:
	.dbline 891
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
	.dbline 892
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 893
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X237
	xjmp L258
X237:
X130:
	.dbline 894
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 895
; 		 	}
	xjmp L258
L406:
	.dbline 896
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
	breq X238
	xjmp L416
X238:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X239
	xjmp L416
X239:
X132:
	.dbline 896
	.dbline 897
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 898
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 899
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
	.dbline 901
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
	.dbline 902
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
	.dbline 904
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
	.dbline 906
; 		 	// value
; 		 	if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_sdi_format
	tst R2
	brne L433
X133:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L433
X134:
	.dbline 906
	.dbline 907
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
	.dbline 908
; 			 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // sdi no lock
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
	.dbline 909
; 			 	}
	xjmp L258
L433:
	.dbline 910
; 			else if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK) && (aes3_lock == NO_LOCK) && (aes4_lock == NO_LOCK) && (smpte_alarm_enabled)){  
	lds R2,_aes1_lock
	tst R2
	brne L439
X135:
	lds R2,_aes2_lock
	tst R2
	brne L439
X136:
	lds R2,_aes3_lock
	tst R2
	brne L439
X137:
	lds R2,_aes4_lock
	tst R2
	brne L439
X138:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L439
X139:
	.dbline 910
	.dbline 911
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
	.dbline 912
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
	.dbline 913
; 			 	}
	xjmp L258
L439:
	.dbline 914
; 			else if ((Dolby_card_installed == NO) && (pod31_mode > 0) && (smpte_alarm_enabled)){  
	lds R2,_Dolby_card_installed
	tst R2
	brne L445
X140:
	ldi R24,0
	lds R2,_pod31_mode
	cp R24,R2
	brsh L445
X141:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L445
X142:
	.dbline 914
	.dbline 915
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
	.dbline 916
; 			   	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes1 no lock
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
	.dbline 917
; 			   	}
	xjmp L258
L445:
	.dbline 918
; 			else{
	.dbline 919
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
	.dbline 920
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
	.dbline 921
; 			   }
	.dbline 922
; 			}
	xjmp L258
L416:
	.dbline 923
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
	breq X240
	xjmp L455
X240:
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L455
X144:
	.dbline 923
	.dbline 924
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L461
X145:
	.dbline 924
	.dbline 925
; 			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,4,aes2_lock);
	lds R2,_aes2_lock
	std y+0,R2
	ldi R18,4
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 926
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 927
; 			   }
L461:
	.dbline 929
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
	.dbline 930
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 931
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X241
	xjmp L258
X241:
X146:
	.dbline 932
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 933
; 		 	}
	xjmp L258
L455:
	.dbline 934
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
	breq X242
	xjmp L465
X242:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L465
X148:
	.dbline 934
	.dbline 935
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L471
X149:
	.dbline 935
	.dbline 936
; 			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,5,aes3_lock);
	lds R2,_aes3_lock
	std y+0,R2
	ldi R18,5
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 937
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 938
; 			   }
L471:
	.dbline 940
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
	.dbline 941
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 942
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X243
	xjmp L258
X243:
X150:
	.dbline 943
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 944
; 		 	}
	xjmp L258
L465:
	.dbline 945
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
	breq X244
	xjmp L475
X244:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L475
X152:
	.dbline 945
	.dbline 946
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L481
X153:
	.dbline 946
	.dbline 947
; 			   MESSAGE_CREATOR_PARAMETER_23_RESPONSE(2,6,aes4_lock);
	lds R2,_aes4_lock
	std y+0,R2
	ldi R18,6
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_23_RESPONSE
	.dbline 948
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 949
; 			   }
L481:
	.dbline 951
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
	.dbline 952
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 953
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X245
	xjmp L258
X245:
X154:
	.dbline 954
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 955
; 		 	}
	xjmp L258
L475:
	.dbline 957
; 			
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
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
	breq X246
	xjmp L485
X246:
X155:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X247
	xjmp L485
X247:
X156:
	.dbline 957
	.dbline 958
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 959
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 960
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
	.dbline 962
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
	.dbline 963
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
	.dbline 965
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
	.dbline 967
; 		 	// value
; 		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,2
	brne L502
X157:
	.dbline 967
	.dbline 968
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
	.dbline 969
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // HD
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
	.dbline 970
; 			   }
	xjmp L258
L502:
	.dbline 971
; 			else if (sdi_format == SD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,1
	brne L508
X158:
	.dbline 971
	.dbline 972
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
	.dbline 973
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SD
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
	.dbline 974
; 			   }
	xjmp L258
L508:
	.dbline 975
; 			else{
	.dbline 976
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
	.dbline 977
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
	.dbline 978
; 			   }
	.dbline 979
; 			}
	xjmp L258
L485:
	.dbline 981
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
	breq X248
	xjmp L518
X248:
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X249
	xjmp L518
X249:
X160:
	.dbline 981
	.dbline 982
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 983
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 984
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
	.dbline 986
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
	.dbline 987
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
	.dbline 989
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
	.dbline 991
; 		 	// value
; 		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L535
X161:
	.dbline 991
	.dbline 992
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
	.dbline 993
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // YES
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
	.dbline 994
; 			   }
	xjmp L258
L535:
	.dbline 995
; 			else if (pod31_mode == 0){
	lds R2,_pod31_mode
	tst R2
	brne L541
X162:
	.dbline 995
	.dbline 996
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
	.dbline 997
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // N/A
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
	.dbline 998
; 			   }
	xjmp L258
L541:
	.dbline 999
; 			else{
	.dbline 1000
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
	.dbline 1001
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
	.dbline 1002
; 			   }
	.dbline 1003
; 			}
	xjmp L258
L518:
	.dbline 1005
; 			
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
	breq X250
	xjmp L551
X250:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X251
	xjmp L551
X251:
X164:
	.dbline 1005
	.dbline 1006
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1007
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1008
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
	.dbline 1010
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
	.dbline 1011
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
	.dbline 1013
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
	.dbline 1015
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
	.dbline 1016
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
	.dbline 1017
; 			}
	xjmp L258
L551:
	.dbline 1018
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
	breq X252
	xjmp L572
X252:
X165:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X253
	xjmp L572
X253:
X166:
	.dbline 1018
	.dbline 1019
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1020
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1021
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
	.dbline 1023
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
	.dbline 1024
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
	.dbline 1026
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
	.dbline 1028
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
	.dbline 1029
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
	.dbline 1030
; 			}
	xjmp L258
L572:
	.dbline 1032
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
	breq X254
	xjmp L593
X254:
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X255
	xjmp L593
X255:
X168:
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
	.dbline 1038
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
	.dbline 1043
; 			MOb_buffer[MOB_buffer_free].buffer[5] = pod31_mode;  // mode
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_pod31_mode
	std z+0,R2
	.dbline 1059
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // mode
; 						   
; /*			if (select1 == OUTPUT1){  // AES1 SELECTOR
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
; 			   }
; 			else if (select1 == OUTPUT2){
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
; 			   }
; 			else{  
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
; 			   }*/
; 			
; 			}
	xjmp L258
L593:
	.dbline 1060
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
	breq X256
	xjmp L614
X256:
X169:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X257
	xjmp L614
X257:
X170:
	.dbline 1060
	.dbline 1061
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1062
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1063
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
	.dbline 1065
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
	.dbline 1066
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
	.dbline 1068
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
	.dbline 1070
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
	.dbline 1071
; 			MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  // GROUP 1 SELECTOR
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_group_sel1
	std z+0,R2
	.dbline 1091
; 			
; 			   
; /*		 	if (select2 == OUTPUT1){  // AES1 SELECTOR
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
; 			   }
; 			else if (select2 == OUTPUT2){
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
; 			   }
; 			else if (select2 == OUTPUT2){
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
; 			   }
; 			else{  
; 			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
; 			   }*/
; 			
; 			}
	xjmp L258
L614:
	.dbline 1092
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
	breq X258
	xjmp L635
X258:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X259
	xjmp L635
X259:
X172:
	.dbline 1092
	.dbline 1093
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1094
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1095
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
	.dbline 1097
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
	.dbline 1098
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
	.dbline 1100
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
	.dbline 1102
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
	.dbline 1103
; 			MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  // GROUP 2 SELECTOR
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_group_sel2
	std z+0,R2
	.dbline 1113
; 			   
; //		 	if (eq1_active == YES){
; //		   	   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; //			   }
; //			else{
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; //			   }
; 			}
	xjmp L258
L635:
	.dbline 1114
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
	breq X260
	xjmp L656
X260:
X173:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X261
	xjmp L656
X261:
X174:
	.dbline 1114
	.dbline 1115
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1116
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1117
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
	.dbline 1119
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
	.dbline 1120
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
	.dbline 1122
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
	.dbline 1124
; 		 	// value
; 		 	if (auto_swap == YES){
	lds R24,_auto_swap
	cpi R24,1
	brne L673
X175:
	.dbline 1124
	.dbline 1125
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
	.dbline 1126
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
	.dbline 1127
; 			   }
	xjmp L258
L673:
	.dbline 1128
; 			else{
	.dbline 1129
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
	.dbline 1130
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
	.dbline 1131
; 			   }
	.dbline 1132
; 			}
	xjmp L258
L656:
	.dbline 1134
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
	brne L683
X176:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L683
X177:
	.dbline 1134
	.dbline 1135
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
	.dbline 1136
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1137
; 		 	  }
	xjmp L258
L683:
	.dbline 1139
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
	brne L689
X178:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L689
X179:
	.dbline 1139
	.dbline 1140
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
	.dbline 1141
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1142
; 		 	  }
	xjmp L258
L689:
	.dbline 1144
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
	brne L695
X180:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L695
X181:
	.dbline 1144
	.dbline 1145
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
	.dbline 1146
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1147
; 		 	  }
	xjmp L258
L695:
	.dbline 1149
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
	brne L701
X182:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L701
X183:
	.dbline 1149
	.dbline 1150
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
	.dbline 1151
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1152
; 		 	  }
	xjmp L258
L701:
	.dbline 1154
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
	brne L707
X184:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L707
X185:
	.dbline 1154
	.dbline 1155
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
	.dbline 1156
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1157
; 		 	  }
	xjmp L258
L707:
	.dbline 1158
; 		 else{
	.dbline 1160
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1161
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1162
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1165
; 		 
; 		 	 // return code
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
	.dbline 1166
; 			 } 
	.dbline 1168
; 		 
; 		 break;
	xjmp L258
L714:
	.dbline 1170
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1171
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
	breq X262
	xjmp L715
X262:
X186:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X263
	xjmp L715
X263:
X187:
	.dbline 1171
	.dbline 1172
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1173
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1174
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
	.dbline 1176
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
	.dbline 1177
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
	.dbline 1179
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
	.dbline 1181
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
	.dbline 1182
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
	.dbline 1183
; 			}
	xjmp L258
L715:
	.dbline 1184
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
	breq X264
	xjmp L740
X264:
X188:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X265
	xjmp L740
X265:
X189:
	.dbline 1184
	.dbline 1185
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1186
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1187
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
	.dbline 1189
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
	.dbline 1190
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
	.dbline 1192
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
	.dbline 1194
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
	.dbline 1195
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
	.dbline 1196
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
	.dbline 1197
; 			}
	xjmp L258
L740:
	.dbline 1198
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
	breq X266
	xjmp L767
X266:
X190:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X267
	xjmp L767
X267:
X191:
	.dbline 1198
	.dbline 1199
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1200
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1201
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
	.dbline 1203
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
	.dbline 1204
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
	.dbline 1206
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
	.dbline 1208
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
	.dbline 1209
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
	.dbline 1210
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
	.dbline 1211
; 			}
	xjmp L258
L767:
	.dbline 1212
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
	breq X268
	xjmp L794
X268:
X192:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X269
	xjmp L794
X269:
X193:
	.dbline 1212
	.dbline 1213
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1214
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1215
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
	.dbline 1217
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
	.dbline 1218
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
	.dbline 1220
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
	.dbline 1222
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
	.dbline 1223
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
	.dbline 1224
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
	.dbline 1225
; 			}
	xjmp L258
L794:
	.dbline 1226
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
	breq X270
	xjmp L821
X270:
X194:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X271
	xjmp L821
X271:
X195:
	.dbline 1226
	.dbline 1227
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1228
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1229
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
	.dbline 1231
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
	.dbline 1232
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
	.dbline 1234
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
	.dbline 1236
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
	.dbline 1237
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
	.dbline 1238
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
	.dbline 1239
; 			}
	xjmp L258
L821:
	.dbline 1240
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
	breq X272
	xjmp L848
X272:
X196:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X273
	xjmp L848
X273:
X197:
	.dbline 1240
	.dbline 1241
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1242
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1243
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
	.dbline 1245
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
	.dbline 1246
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
	.dbline 1248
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
	.dbline 1250
; 		 	// value
; 			pod31_mode = 0;
	clr R2
	sts _pod31_mode,R2
	.dbline 1251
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
	.dbline 1252
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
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
	.dbline 1309
; 				
; /*		 	if (dashboard_enabled == YES){
; 			 if (Dolby_card_installed == YES){
; 			   if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
; 		 	   	  pod31_mode = 1;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // mode 2
; 			   	  }
; 			   else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x02)){
; 			   	  pod31_mode = 2;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // mode 3
; 			   	  }
; 			   else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x03)){
; 			      pod31_mode = 3;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // mode 4
; 			   	  }
; 			   else{
; 		 	      pod31_mode = 0;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
; 			   	  }
; 			   }
; 			  else{
; 				pod31_mode = 0;
; 				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
; 				}
; 			  }
; 			else{
; 			  if (Dolby_card_installed == YES){
; 			   if (pod31_mode == 1){
; 		 	   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // mode 2
; 			   	  }
; 			   else if (pod31_mode == 2){
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // mode 3
; 			   	  }
; 			   else if (pod31_mode == 3){
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // mode 4
; 			   	  }
; 			   else{
; 		 	      pod31_mode = 0;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
; 			   	  }
; 			   }
; 			  else{
; 				pod31_mode = 0;
; 				MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			    MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // mode 1
; 				}
; 			  }*/
; 			}
	xjmp L258
L848:
	.dbline 1310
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
	breq X274
	xjmp L869
X274:
X198:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X275
	xjmp L869
X275:
X199:
	.dbline 1310
	.dbline 1311
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1312
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1313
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
	.dbline 1315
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
	.dbline 1316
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
	.dbline 1318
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
	.dbline 1320
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X276
	xjmp L886
X276:
X200:
	.dbline 1320
	.dbline 1321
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
	.dbline 1322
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
	.dbline 1323
; 			   group_sel1 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _group_sel1,R2
	.dbline 1324
; 			   audio1 = group_sel1 << 1;
	lsl R2
	sts _audio1,R2
	.dbline 1325
; 			   }
	xjmp L258
L886:
	.dbline 1326
; 			else{
	.dbline 1327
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
	.dbline 1328
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel1;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_group_sel1
	std z+0,R2
	.dbline 1329
; 			   audio1 = group_sel1 << 1;
	lds R2,_group_sel1
	lsl R2
	sts _audio1,R2
	.dbline 1330
; 			   }
	.dbline 1331
; 			}
	xjmp L258
L869:
	.dbline 1332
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
	breq X277
	xjmp L904
X277:
X201:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X278
	xjmp L904
X278:
X202:
	.dbline 1332
	.dbline 1333
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1334
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1335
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
	.dbline 1337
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
	.dbline 1338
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
	.dbline 1340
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
	.dbline 1342
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X279
	xjmp L921
X279:
X203:
	.dbline 1342
	.dbline 1343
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
	.dbline 1344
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
	.dbline 1345
; 			   group_sel2 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _group_sel2,R2
	.dbline 1346
; 			   audio2 = group_sel2 << 1;
	lsl R2
	sts _audio2,R2
	.dbline 1347
; 			   }
	xjmp L258
L921:
	.dbline 1348
; 			else{
	.dbline 1349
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
	.dbline 1350
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = group_sel2;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_group_sel2
	std z+0,R2
	.dbline 1351
; 			   audio2 = group_sel2 << 1;
	lds R2,_group_sel2
	lsl R2
	sts _audio2,R2
	.dbline 1352
; 			   }
	.dbline 1353
; 			}
	xjmp L258
L904:
	.dbline 1354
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
	breq X280
	xjmp L939
X280:
X204:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X281
	xjmp L939
X281:
X205:
	.dbline 1354
	.dbline 1355
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1356
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1357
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
	.dbline 1359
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
	.dbline 1360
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
	.dbline 1362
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
	.dbline 1364
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X282
	xjmp L956
X282:
X206:
	.dbline 1364
	.dbline 1365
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
	.dbline 1366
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
	.dbline 1367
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
	.dbline 1368
; 			   }
	xjmp L258
L956:
	.dbline 1369
; 			else{
	.dbline 1370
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
	.dbline 1371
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
	.dbline 1372
; 			   }
	.dbline 1373
; 			}
	xjmp L258
L939:
	.dbline 1374
; 		 else{
	.dbline 1376
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1377
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1378
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1381
; 		 
; 		 	 // return code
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
	.dbline 1382
; 			 } 
	.dbline 1384
; 		 
; 		 break;
	xjmp L258
L975:
	.dbline 1387
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1388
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
	brne L976
X207:
	.dbline 1388
	.dbline 1389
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
	.dbline 1390
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1391
; 		 	}
	xjmp L258
L976:
	.dbline 1392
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
	brne L980
X208:
	.dbline 1392
	.dbline 1393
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
	.dbline 1394
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1395
; 		 	}
	xjmp L258
L980:
	.dbline 1396
; 		 else{
	.dbline 1398
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1399
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1400
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1403
; 		 
; 		 	 // return code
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
	.dbline 1404
; 			 } 
	.dbline 1405
; 		 break;
	xjmp L258
L985:
	.dbline 1407
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1408
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1409
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1411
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
	brne L986
X209:
	.dbline 1411
	.dbline 1413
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
	.dbline 1415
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
	.dbline 1417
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
	.dbline 1418
; 			}
	xjmp L258
L986:
	.dbline 1419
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
	brne L997
X210:
	.dbline 1419
	.dbline 1421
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
	.dbline 1423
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
	.dbline 1425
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
	.dbline 1426
; 			}
	xjmp L258
L997:
	.dbline 1428
; 		 
; 		 else{
	.dbline 1430
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1431
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1432
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1435
; 		 
; 		 	 // return code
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
	.dbline 1436
; 			 } 
	.dbline 1437
; 		 break;
	xjmp L258
L1009:
	.dbline 1439
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1440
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
	brne L1010
X211:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1010
X212:
	.dbline 1440
	.dbline 1441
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
	.dbline 1442
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1443
; 		 	}
	xjmp L258
L1010:
	.dbline 1444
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
	brne L1016
X213:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1016
X214:
	.dbline 1444
	.dbline 1445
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
	.dbline 1446
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1447
; 		 	}
	xjmp L258
L1016:
	.dbline 1448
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
	brne L1022
X215:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1022
X216:
	.dbline 1448
	.dbline 1449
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
	.dbline 1450
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1451
; 		 	}
	xjmp L258
L1022:
	.dbline 1452
; 		 else{
	.dbline 1454
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1455
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1456
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1459
; 		 
; 		 	 // return code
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
	.dbline 1460
; 			 } 
	.dbline 1461
; 		 break;
	xjmp L258
L1029:
	.dbline 1463
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1464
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
	brne L1030
X217:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1030
X218:
	.dbline 1464
	.dbline 1465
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
	.dbline 1466
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1467
; 		 	}
	xjmp L258
L1030:
	.dbline 1468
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
	brne L1036
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1036
X220:
	.dbline 1468
	.dbline 1469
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
	.dbline 1470
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1471
; 		 	}
	xjmp L258
L1036:
	.dbline 1472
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
	breq X283
	xjmp L1042
X283:
X221:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X284
	xjmp L1042
X284:
X222:
	.dbline 1472
	.dbline 1473
; 		 	if (dashboard_enabled == YES)
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L1048
X223:
	.dbline 1474
; 			   frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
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
	xjmp L1049
L1048:
	.dbline 1476
; 		 	else
; 				frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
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
L1049:
	.dbline 1477
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1478
; 		 	}
	xjmp L258
L1042:
	.dbline 1479
; 		 else{
	.dbline 1481
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1482
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1483
; 		 	 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1486
; 		 
; 		 	 // return code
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
	.dbline 1487
; 			 } 
	.dbline 1488
; 		 break;
	xjmp L258
L1051:
	.dbline 1490
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1491
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1492
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1494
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
	.dbline 1495
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1496
; 		 break;
	xjmp L258
L1053:
	.dbline 1499
; 	case CANMSG_GET_SNMP_BASE:
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1500
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1502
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
	.dbline 1503
; 		 break;
	xjmp L258
L1055:
	.dbline 1506
; 	case CANMSG_GET_SNMP_OID:
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1507
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1509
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
	.dbline 1510
; 		 break;
	xjmp L258
L1057:
	.dbline 1513
; 	case CANMSG_GET_SNMP_TRAP:
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1514
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1516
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
	.dbline 1517
; 		 break;
	xjmp L258
L257:
	.dbline 1521
; 	
; 	default:
; 	 	//ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1522
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1523
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1526
; 		 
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
	.dbline 1527
; 		}
L258:
	.dbline -2
L256:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 1531
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 1533
; 	
;  eepromWriteByte(10, 0xAA);
	ldi R18,170
	ldi R16,10
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1535
;  
;  WDR();
	wdr
	.dbline 1537
;  
;  eepromWriteByte(11, pod31_mode);   
	lds R18,_pod31_mode
	ldi R16,11
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1539
;  
;  WDR();
	wdr
	.dbline 1541
;  
;  eepromWriteByte(12, group_sel1);  
	lds R18,_group_sel1
	ldi R16,12
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1543
;  
;  WDR();
	wdr
	.dbline 1545
;  
;  eepromWriteByte(13, group_sel2);  
	lds R18,_group_sel2
	ldi R16,13
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1547
;  
;  WDR();
	wdr
	.dbline 1549
;  
;  eepromWriteByte(14, auto_swap);  
	lds R18,_auto_swap
	ldi R16,14
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1551
;  
;  WDR();
	wdr
	.dbline 1553
;  
;  eepromWriteByte(15, smpte_alarm_enabled);  
	lds R18,_smpte_alarm_enabled
	ldi R16,15
	ldi R17,0
	xcall _eepromWriteByte
	.dbline 1555
;  
;  WDR();
	wdr
	.dbline -2
L1061:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 1560
; 
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 1561
;  if (eepromReadByte(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _eepromReadByte
	cpi R16,170
	brne L1063
X285:
	.dbline 1561
	.dbline 1563
;  	
; 	WDR();
	wdr
	.dbline 1564
; 	pod31_mode = eepromReadByte(11);
	ldi R16,11
	ldi R17,0
	xcall _eepromReadByte
	sts _pod31_mode,R16
	.dbline 1565
;  	group_sel1 = eepromReadByte(12);
	ldi R16,12
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _group_sel1,R10
	.dbline 1566
;     group_sel2 = eepromReadByte(13);
	ldi R16,13
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _group_sel2,R10
	.dbline 1567
;  	auto_swap = eepromReadByte(14);
	ldi R16,14
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _auto_swap,R10
	.dbline 1568
; 	smpte_alarm_enabled = eepromReadByte(15);
	ldi R16,15
	ldi R17,0
	xcall _eepromReadByte
	mov R10,R16
	sts _smpte_alarm_enabled,R10
	.dbline 1569
;     WDR();
	wdr
	.dbline 1570
; 	}
L1063:
	.dbline -2
L1062:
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
	.dbline 1576
; 
; }
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1578
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1578
	std y+17,R1
	std y+16,R0
	.dbline 1578
	clr R20
	clr R21
	.dbline 1579
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1580
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L1066
	ldi R25,>L1066
	movw R12,R24
	.dbline 1586
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  __flash char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1588
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L1068
	ldi R25,>L1068
	std y+9,R25
	std y+8,R24
	.dbline 1589
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 1590
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1592
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L1072
	ldi R25,>L1072
	std y+7,R25
	std y+6,R24
	.dbline 1593
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 1594
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1597
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1598
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1599
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1600
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1601
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1602
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1603
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1604
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1605
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1606
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1607
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1083
L1082:
	.dbline 1608
;  while (i < string_length_parameter){
	.dbline 1609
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
	.dbline 1610
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1611
; 	   }
L1083:
	.dbline 1608
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L1082
X286:
	.dbline 1612
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1613
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1614
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1615
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1616
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1617
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1618
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1094
L1093:
	.dbline 1619
;  while (j < P40_ENTRIES){
	.dbline 1621
;  	  
; 	  WDR();
	wdr
	.dbline 1622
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
	.dbline 1623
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
	.dbline 1624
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
	.dbline 1625
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L1097
L1096:
	.dbline 1626
; 	  while (i < string_length_entries[j]){
	.dbline 1627
;  	   		WDR();
	wdr
	.dbline 1628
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
	.dbline 1629
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1630
; 	   		}
L1097:
	.dbline 1626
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
	brge X289
	xjmp L1096
X289:
X287:
	.dbline 1631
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
	.dbline 1632
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1633
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1634
;  	  }
L1094:
	.dbline 1619
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X290
	xjmp L1093
X290:
X288:
	.dbline 1636
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1637
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1639
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1640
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
L1065:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_23 _MESSAGE_CREATOR_PARAMETER_23 fV
;             p4 -> R20,R21
;             p3 -> R14,R15
;             p2 -> R22,R23
;             p1 -> R10,R11
; version_number -> R12
;              p -> y+4
;  string_length -> R20,R21
;              i -> y+2
;           OID2 -> y+18
;           OID1 -> y+16
	.even
_MESSAGE_CREATOR_PARAMETER_23::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,6
	.dbline -1
	.dbline 1645
; }
; /******************************************************************************/
; #define P21_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_23(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1646
;  int string_length, i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 1647
;  char version_number = 2;
	ldi R24,2
	mov R12,R24
	.dbline 1648
;  __flash char *p1 = "Gr 1 Embd AES 1";
	ldi R24,<L1106
	ldi R25,>L1106
	movw R10,R24
	.dbline 1649
;  __flash char *p2 = "Gr 1 Embd AES 2";
	ldi R22,<L1107
	ldi R23,>L1107
	.dbline 1650
;  __flash char *p3 = "Gr 2 Embd AES 1";
	ldi R24,<L1108
	ldi R25,>L1108
	movw R14,R24
	.dbline 1651
;  __flash char *p4 = "Gr 2 Embd AES 2";
	ldi R20,<L1109
	ldi R21,>L1109
	.dbline 1654
;  __flash char *p;
;  
;  if (OID2 == 3)
	ldd R24,y+18
	cpi R24,3
	brne L1110
X291:
	.dbline 1655
;  	p = p1;
	std y+5,R11
	std y+4,R10
	xjmp L1111
L1110:
	.dbline 1656
;  else if (OID2 == 4)
	ldd R24,y+18
	cpi R24,4
	brne L1112
X292:
	.dbline 1657
;  	p = p2;
	std y+5,R23
	std y+4,R22
	xjmp L1113
L1112:
	.dbline 1658
;  else if (OID2 == 5)
	ldd R24,y+18
	cpi R24,5
	brne L1114
X293:
	.dbline 1659
;  	p = p3;
	std y+5,R15
	std y+4,R14
	xjmp L1115
L1114:
	.dbline 1660
;  else if (OID2 == 6)
	ldd R24,y+18
	cpi R24,6
	brne L1116
X294:
	.dbline 1661
;  	p = p4;
	std y+5,R21
	std y+4,R20
L1116:
L1115:
L1113:
L1111:
	.dbline 1663
; 	
;  string_length = cstrlen(p);
	ldd R16,y+4
	ldd R17,y+5
	xcall _cstrlen
	movw R20,R16
	.dbline 1665
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1666
;  *(Current_Message + 1) = OID1;
	ldd R0,y+16
	sts _Current_Message+1,R0
	.dbline 1667
;  *(Current_Message + 2) = OID2;
	ldd R0,y+18
	sts _Current_Message+2,R0
	.dbline 1668
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R12
	.dbline 1669
;  *(Current_Message + 5) = STRING_PARAM_TYPE;
	ldi R24,7
	sts _Current_Message+5,R24
	.dbline 1670
;  *(Current_Message + 6) = 0;
	sts _Current_Message+6,R2
	.dbline 1671
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1672
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1673
;  *(Current_Message + 9) = WIDGET_ICON_DISPLAY;
	ldi R24,12
	sts _Current_Message+9,R24
	.dbline 1674
;  *(Current_Message + 10) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+10,R24
	xjmp L1128
L1127:
	.dbline 1675
;  while (i < string_length){
	.dbline 1676
;  	   *(Current_Message + 11 + i) = *(p+i);
	ldd R30,y+2
	ldd R31,y+3
	ldd R0,y+4
	ldd R1,y+5
	add R30,R0
	adc R31,R1
	elpm R2,Z
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	ldd R30,y+2
	ldd R31,y+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1677
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 1678
; 	   }
L1128:
	.dbline 1675
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R20
	cpc R1,R21
	brlt L1127
X295:
	.dbline 1679
;  *(Current_Message + 11 + string_length) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1680
;  *(Current_Message + 11 + string_length + 1) = NULL_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1681
;  *(Current_Message + 11 + string_length + 2) = 0;
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1682
;  *(Current_Message + 3) = string_length + 7 + 3;
	movw R24,R20
	adiw R24,10
	sts _Current_Message+3,R24
	.dbline 1684
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1685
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
L1105:
	.dbline 0 ; func end
	adiw R28,6
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r p4 20 pc
	.dbsym r p3 14 pc
	.dbsym r p2 22 pc
	.dbsym r p1 10 pc
	.dbsym r version_number 12 c
	.dbsym l p 4 pc
	.dbsym r string_length 20 I
	.dbsym l i 2 I
	.dbsym l OID2 18 c
	.dbsym l OID1 16 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_23_RESPONSE _MESSAGE_CREATOR_PARAMETER_23_RESPONSE fV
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
_MESSAGE_CREATOR_PARAMETER_23_RESPONSE::
	st -y,r19
	st -y,r18
	xcall push_xgsetF0FC
	mov R22,R16
	sbiw R28,4
	.dbline -1
	.dbline 1689
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_23_RESPONSE(unsigned char OID1, unsigned char OID2, unsigned char data)
; {
	.dbline 1690
;  int string_length, i = 0;
	clr R0
	clr R1
	std y+3,R1
	std y+2,R0
	.dbline 1691
;  __flash char *p1 = "Unlocked <#FF0000>";
	ldi R20,<L1140
	ldi R21,>L1140
	.dbline 1692
;  __flash char *p2 = "Locked - PCM <#00FF00>";
	ldi R24,<L1141
	ldi R25,>L1141
	movw R10,R24
	.dbline 1693
;  __flash char *p3 = "Locked - Dolby AC3 <#00FF00>";
	ldi R24,<L1142
	ldi R25,>L1142
	movw R14,R24
	.dbline 1694
;  __flash char *p4 = "Locked - Dolby E <#00FF00>";
	ldi R24,<L1143
	ldi R25,>L1143
	movw R12,R24
	.dbline 1698
;  __flash char *p;
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1699
;  *(Current_Message + 1) = OID1;
	sts _Current_Message+1,R22
	.dbline 1700
;  *(Current_Message + 2) = OID2;
	ldd R0,y+14
	sts _Current_Message+2,R0
	.dbline 1702
;  
;  if (data == 1){
	ldd R24,y+16
	cpi R24,1
	brne L1146
X296:
	.dbline 1702
	.dbline 1703
;  	p = p2;
	.dbline 1704
; 	}
	xjmp L1147
L1146:
	.dbline 1705
;  else if (data == 2){
	ldd R24,y+16
	cpi R24,2
	brne L1148
X297:
	.dbline 1705
	.dbline 1706
;  	p = p3;
	movw R10,R14
	.dbline 1707
; 	}
	xjmp L1149
L1148:
	.dbline 1708
;  else if (data == 3){
	ldd R24,y+16
	cpi R24,3
	brne L1150
X298:
	.dbline 1708
	.dbline 1709
;  	p = p4;
	movw R10,R12
	.dbline 1710
; 	}
	xjmp L1151
L1150:
	.dbline 1711
;  else{
	.dbline 1712
;  	p = p1;
	movw R10,R20
	.dbline 1713
; 	}
L1151:
L1149:
L1147:
	.dbline 1715
;  
;  string_length = cstrlen(p);
	movw R16,R10
	xcall _cstrlen
	movw R20,R16
	.dbline 1716
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1154
L1153:
	.dbline 1718
;  
;  while (i < string_length){
	.dbline 1719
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
	.dbline 1720
; 	   i++;
	ldd R24,y+2
	ldd R25,y+3
	adiw R24,1
	std y+3,R25
	std y+2,R24
	.dbline 1721
; 	   }
L1154:
	.dbline 1718
	ldd R0,y+2
	ldd R1,y+3
	cp R0,R20
	cpc R1,R21
	brlt L1153
X299:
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
L1139:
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
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6202\Software\atmel\V104-N~1\Dashboard.c
_pauto_swap::
	.blkb 1
	.dbsym e pauto_swap _pauto_swap c
_ppod31_mode::
	.blkb 1
	.dbsym e ppod31_mode _ppod31_mode c
_pgroup_sel2::
	.blkb 1
	.dbsym e pgroup_sel2 _pgroup_sel2 c
_pgroup_sel1::
	.blkb 1
	.dbsym e pgroup_sel1 _pgroup_sel1 c
_ParamWebsite::
	.blkb 4
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
	.dbsym e ParamWebsite _ParamWebsite S[.1]
_ParamName::
	.blkb 4
	.dbsym e ParamName _ParamName S[.1]
_ParameterWebsite::
	.blkb 4
	.dbsym e ParameterWebsite _ParameterWebsite S[.1]
_ParameterName::
	.blkb 4
	.dbsym e ParameterName _ParameterName S[.1]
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
_aes4_lock::
	.blkb 1
	.dbsym e aes4_lock _aes4_lock c
_aes3_lock::
	.blkb 1
	.dbsym e aes3_lock _aes3_lock c
_aes2_lock::
	.blkb 1
	.dbsym e aes2_lock _aes2_lock c
_aes1_lock::
	.blkb 1
	.dbsym e aes1_lock _aes1_lock c
_sdi_format::
	.blkb 1
	.dbsym e sdi_format _sdi_format c
	.area lit(rom, con, rel)
L1143:
	.byte 'L,'o,'c,'k,'e,'d,32,45,32,'D,'o,'l,'b,'y,32,'E
	.byte 32,60,35,48,48,'F,'F,48,48,62,0
L1142:
	.byte 'L,'o,'c,'k,'e,'d,32,45,32,'D,'o,'l,'b,'y,32,'A
	.byte 'C,51,32,60,35,48,48,'F,'F,48,48,62,0
L1141:
	.byte 'L,'o,'c,'k,'e,'d,32,45,32,'P,'C,'M,32,60,35,48
	.byte 48,'F,'F,48,48,62,0
L1140:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,32,60,35,'F,'F,48,48,48
	.byte 48,62,0
L1109:
	.byte 'G,'r,32,50,32,'E,'m,'b,'d,32,'A,'E,'S,32,50,0
L1108:
	.byte 'G,'r,32,50,32,'E,'m,'b,'d,32,'A,'E,'S,32,49,0
L1107:
	.byte 'G,'r,32,49,32,'E,'m,'b,'d,32,'A,'E,'S,32,50,0
L1106:
	.byte 'G,'r,32,49,32,'E,'m,'b,'d,32,'A,'E,'S,32,49,0
L1072:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
L1068:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L1066:
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
;  
; }
; 		
