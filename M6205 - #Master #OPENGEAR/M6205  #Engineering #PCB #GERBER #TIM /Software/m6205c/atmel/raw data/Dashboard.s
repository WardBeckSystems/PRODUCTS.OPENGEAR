	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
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
_MenuName0_Message::
	.byte 0,0
	.byte 1,14
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 'S,'i
	.byte 'g,'n
	.byte 'a,'l
	.byte 's,0
	.dbsym e MenuName0_Message _MenuName0_Message A[18:18]kc
_MenuName1_Message::
	.byte 0,0
	.byte 2,9
	.byte 'M,'e
	.byte 't,'a
	.byte 'd,'a
	.byte 't,'a
	.byte 0
	.dbsym e MenuName1_Message _MenuName1_Message A[13:13]kc
_MenuName5_Message::
	.byte 0,0
	.byte 3,9
	.byte 'R,'a
	.byte 'w,32
	.byte 'D,'a
	.byte 't,'a
	.byte 0
	.dbsym e MenuName5_Message _MenuName5_Message A[13:13]kc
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
	.byte 0,0
	.byte 1,8
	.byte 2,4
	.byte 2,1
	.byte 2,15
	.byte 2,13
	.byte 2,14
	.byte 5,6
	.byte 2,2
	.byte 2,3
	.dbsym e Menu1OID_Message _Menu1OID_Message A[20:20]kc
_Menu2OID_Message::
	.byte 0,0
	.byte 2,24
	.byte 5,3
	.byte 2,16
	.byte 2,20
	.byte 2,21
	.byte 2,22
	.byte 5,4
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,4
	.byte 6,5
	.byte 6,6
	.byte 6,7
	.byte 6,17
	.byte 6,18
	.byte 6,19
	.byte 5,1
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.dbsym e Menu2OID_Message _Menu2OID_Message A[52:52]kc
_Menu6OID_Message::
	.byte 0,0
	.byte 3,7
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.dbsym e Menu6OID_Message _Menu6OID_Message A[18:18]kc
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
	.byte 0,35
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.byte 1,4
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.byte 2,14
	.byte 2,13
	.byte 5,1
	.byte 5,2
	.byte 5,3
	.byte 5,4
	.byte 5,5
	.byte 5,6
	.byte 5,7
	.byte 2,15
	.byte 2,16
	.byte 2,20
	.byte 2,21
	.byte 2,22
	.byte 6,1
	.byte 6,2
	.byte 6,17
	.byte 6,18
	.byte 6,19
	.byte 6,3
	.byte 6,4
	.byte 6,5
	.byte 6,6
	.byte 6,7
	.byte 7,17
	.byte 7,18
	.byte 7,19
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.byte 8,17
	.byte 8,18
	.byte 8,19
	.byte 9,17
	.byte 9,18
	.byte 9,19
	.byte 2,17
	.byte 2,18
	.byte 2,19
	.byte 3,51
	.byte 3,52
	.byte 3,53
	.byte 3,54
	.byte 55,3
	.byte 49,3
	.byte 50,3
	.byte 48
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[121:121]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,8
	.byte 'M,54
	.byte 50,48
	.byte 53,'C
	.byte 'R,0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[12:12]kc
_ParamName_Message::
	.byte 0,1
	.byte 6,50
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
	.byte 'P,'r
	.byte 'o,'c
	.byte 'e,'s
	.byte 's,'o
	.byte 'r,32
	.byte 'w,47
	.byte 32,'V
	.byte 'A,'N
	.byte 'C,32
	.byte 'D,'e
	.byte 't,'e
	.byte 'c,'t
	.byte 'i,'o
	.byte 'n,0
	.dbsym e ParamName_Message _ParamName_Message A[54:54]kc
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
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 7,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'I,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 's,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e ParamBoardRev_Message _ParamBoardRev_Message A[10:10]c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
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
	.byte 2,1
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
	.byte 2,1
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
	.byte 2,1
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
_ParameterBoard_Message::
	.byte 0,1
	.byte 7,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 10,'B
	.byte 'o,'a
	.byte 'r,'d
	.byte 32,'R
	.byte 'e,'v
	.byte 0,0
	.byte 0
	.dbsym e ParameterBoard_Message _ParameterBoard_Message A[23:23]kc
_ParameterSoftware_Message::
	.byte 0,1
	.byte 11,22
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 13,'S
	.byte 'o,'f
	.byte 't,'w
	.byte 'a,'r
	.byte 'e,32
	.byte 'R,'e
	.byte 'v,0
	.byte 0,0
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]kc
_Parameter24_Message::
	.byte 0,2
	.byte 4,'O
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 14,'S
	.byte 'i,'g
	.byte 'n,'a
	.byte 'l,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 57,4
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
	.byte 2,1
	.byte 14,'A
	.byte 'E,'S
	.byte 49,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,3
	.byte 1,14
	.byte 'A,'E
	.byte 'S,50
	.byte 32,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.dbsym e Parameter24_Message _Parameter24_Message A[84:84]kc
_Parameter21A_Message::
	.byte 0,2
	.byte 1,135
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 4,'S
	.byte 'D,'I
	.byte 0,10
	.byte 'z,9
	.byte 0,2
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 1,0
	.byte 7,'S
	.byte 'D,45
	.byte 53,50
	.byte 53,0
	.byte 2,0
	.byte 7,'S
	.byte 'D,45
	.byte 54,50
	.byte 53,0
	.byte 3,0
	.byte 12,'H
	.byte 'D,45
	.byte 49,48
	.byte 56,48
	.byte 'i,47
	.byte 53,48
	.byte 0,4
	.byte 0,12
	.byte 'H,'D
	.byte 45,49
	.byte 48,56
	.byte 48,'i
	.byte 47,54
	.byte 48,0
	.byte 5,0
	.byte 15,'H
	.byte 'D,45
	.byte 49,48
	.byte 56,48
	.byte 'i,47
	.byte 53,57
	.byte 46,57
	.byte 52,0
	.byte 6,0
	.byte 14,'H
	.byte 'D,45
	.byte 55,50
	.byte 48,'p
	.byte 47,53
	.byte 57,46
	.byte 57,52
	.byte 0,7
	.byte 0,11
	.byte 'H,'D
	.byte 45,55
	.byte 50,48
	.byte 'p,47
	.byte 54,48
	.byte 0,8
	.byte 0,7
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter21A_Message _Parameter21A_Message A[139:139]kc
_Parameter21B_Message::
	.byte 0,2
	.byte 1,135
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 4,'S
	.byte 'D,'I
	.byte 0,2
	.byte 'z,9
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 7,'S
	.byte 'D,45
	.byte 53,50
	.byte 53,0
	.byte 0,2
	.byte 7,'S
	.byte 'D,45
	.byte 54,50
	.byte 53,0
	.byte 0,3
	.byte 12,'H
	.byte 'D,45
	.byte 49,48
	.byte 56,48
	.byte 'i,47
	.byte 53,48
	.byte 0,0
	.byte 4,12
	.byte 'H,'D
	.byte 45,49
	.byte 48,56
	.byte 48,'i
	.byte 47,54
	.byte 48,0
	.byte 0,5
	.byte 15,'H
	.byte 'D,45
	.byte 49,48
	.byte 56,48
	.byte 'i,47
	.byte 53,57
	.byte 46,57
	.byte 52,0
	.byte 0,6
	.byte 14,'H
	.byte 'D,45
	.byte 55,50
	.byte 48,'p
	.byte 47,53
	.byte 57,46
	.byte 57,52
	.byte 0,0
	.byte 7,11
	.byte 'H,'D
	.byte 45,55
	.byte 50,48
	.byte 'p,47
	.byte 54,48
	.byte 0,0
	.byte 8,7
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0
	.dbsym e Parameter21B_Message _Parameter21B_Message A[139:139]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_sdi_alarm::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e sdi_alarm _sdi_alarm c
	.area lit(rom, con, rel)
_Parameter22A_Message::
	.byte 0,2
	.byte 2,93
	.byte 0,10
	.byte 2,0
	.byte 2,1
	.byte 21,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,0
	.byte 10,'A
	.byte 4,0
	.byte 2,9
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,1
	.byte 0,11
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'P
	.byte 'C,'M
	.byte 0,2
	.byte 0,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,3
	.byte 0,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter22A_Message _Parameter22A_Message A[99:99]kc
_Parameter22B_Message::
	.byte 0,2
	.byte 2,93
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 21,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,0
	.byte 2,'A
	.byte 4,0
	.byte 0,9
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,0
	.byte 1,11
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'P
	.byte 'C,'M
	.byte 0,0
	.byte 2,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 3,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter22B_Message _Parameter22B_Message A[99:99]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_aes1_alarm::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes1_alarm _aes1_alarm c
	.area lit(rom, con, rel)
_Parameter23A_Message::
	.byte 0,2
	.byte 3,93
	.byte 0,10
	.byte 2,0
	.byte 2,1
	.byte 21,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,0
	.byte 10,'A
	.byte 4,0
	.byte 2,9
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,1
	.byte 0,11
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'P
	.byte 'C,'M
	.byte 0,2
	.byte 0,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,3
	.byte 0,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter23A_Message _Parameter23A_Message A[99:99]kc
_Parameter23B_Message::
	.byte 0,2
	.byte 3,93
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 21,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,0
	.byte 2,'A
	.byte 4,0
	.byte 0,9
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,0
	.byte 1,11
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'P
	.byte 'C,'M
	.byte 0,0
	.byte 2,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 3,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter23B_Message _Parameter23B_Message A[99:99]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_aes2_alarm::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes2_alarm _aes2_alarm c
_Parameter2D_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 13,43
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 5,'V
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'A,'N
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'C,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 10,29
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,13
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'N,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'D,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'c,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,9
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'D,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'c,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e Parameter2D_Message _Parameter2D_Message A[47:47]c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e line_number_LSB _line_number_LSB c
	.area lit(rom, con, rel)
_Parameter2E_Message::
	.byte 0,2
	.byte 14,32
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 17,'V
	.byte 'A,'N
	.byte 'C,32
	.byte 'L,'i
	.byte 'n,'e
	.byte 32,'N
	.byte 'u,'m
	.byte 'b,'e
	.byte 'r,0
	.byte 1,6
	.byte 0,0
	.byte 7,255
	.byte 0,1
	.dbsym e Parameter2E_Message _Parameter2E_Message A[36:36]kc
_Parameter2F_Message::
	.byte 0,2
	.byte 15,24
	.byte 0,7
	.byte 1,0
	.byte 0,1
	.byte 15,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,0
	.byte 0,0
	.dbsym e Parameter2F_Message _Parameter2F_Message A[28:28]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_Response2F_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 15,23
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'E,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'P,'P
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,45
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,45
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,45
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,45
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,45
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,45
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e Response2F_Message _Response2F_Message A[27:27]c
	.area lit(rom, con, rel)
_Parameter210_Message::
	.byte 0,2
	.byte 16,37
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'C
	.byte 'o,'n
	.byte 'f,'i
	.byte 'g,'u
	.byte 'r,'a
	.byte 't,'i
	.byte 'o,'n
	.byte 0,2
	.byte 15,2
	.byte 0,1
	.byte 4,50
	.byte 47,48
	.byte 0,0
	.byte 0,4
	.byte 53,46
	.byte 49,0
	.dbsym e Parameter210_Message _Parameter210_Message A[42:42]kc
_Parameter214_Message::
	.byte 0,2
	.byte 20,36
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 11,'F
	.byte 'r,'a
	.byte 'm,'e
	.byte 32,'R
	.byte 'a,'t
	.byte 'e,0
	.byte 2,16
	.byte 2,0
	.byte 0,6
	.byte 50,57
	.byte 46,57
	.byte 55,0
	.byte 0,1
	.byte 3,51
	.byte 48,0
	.dbsym e Parameter214_Message _Parameter214_Message A[40:40]kc
_Parameter215_Message::
	.byte 0,2
	.byte 21,27
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'R
	.byte 'e,'v
	.byte 'i,'s
	.byte 'i,'o
	.byte 'n,32
	.byte 'i,'d
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 15,0
	.byte 1
	.dbsym e Parameter215_Message _Parameter215_Message A[31:31]kc
_Parameter216_Message::
	.byte 0,2
	.byte 22,28
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'O
	.byte 'r,'i
	.byte 'g,'i
	.byte 'n,'a
	.byte 't,'o
	.byte 'r,32
	.byte 'i,'d
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 255,0
	.byte 1
	.dbsym e Parameter216_Message _Parameter216_Message A[33:33]kc
_Parameter61_Message::
	.byte 0,6
	.byte 1,26
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 11,'P
	.byte 'r,'o
	.byte 'g,'r
	.byte 'a,'m
	.byte 32,'i
	.byte 'd,0
	.byte 1,6
	.byte 0,0
	.byte 0,15
	.byte 0,1
	.dbsym e Parameter61_Message _Parameter61_Message A[30:30]kc
_Parameter62_Message::
	.byte 0,6
	.byte 2,24
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 9,'D
	.byte 'a,'t
	.byte 'a,'r
	.byte 'a,'t
	.byte 'e,0
	.byte 1,6
	.byte 0,0
	.byte 0,15
	.byte 0,1
	.dbsym e Parameter62_Message _Parameter62_Message A[28:28]kc
_Parameter63_Message::
	.byte 0,6
	.byte 3,26
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 11,'a
	.byte 'c,51
	.byte 95,'a
	.byte 'c,'m
	.byte 'o,'d
	.byte 'e,0
	.byte 1,6
	.byte 0,0
	.byte 0,7
	.byte 0,1
	.dbsym e Parameter63_Message _Parameter63_Message A[30:30]kc
_Parameter64_Message::
	.byte 0,6
	.byte 4,27
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'a
	.byte 'c,51
	.byte 95,'d
	.byte 's,'u
	.byte 'r,'m
	.byte 'o,'d
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 7,0
	.byte 1
	.dbsym e Parameter64_Message _Parameter64_Message A[31:31]kc
_Parameter65_Message::
	.byte 0,6
	.byte 5,25
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 10,'a
	.byte 'c,51
	.byte 95,'l
	.byte 'f,'e
	.byte 'o,'n
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 7,0
	.byte 1
	.dbsym e Parameter65_Message _Parameter65_Message A[29:29]kc
_Parameter66_Message::
	.byte 0,6
	.byte 6,28
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 13,'a
	.byte 'c,51
	.byte 95,'m
	.byte 'i,'x
	.byte 'l,'e
	.byte 'v,'e
	.byte 'l,0
	.byte 1,6
	.byte 0,0
	.byte 0,7
	.byte 0,1
	.dbsym e Parameter66_Message _Parameter66_Message A[32:32]kc
_Parameter67_Message::
	.byte 0,6
	.byte 7,28
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 13,'a
	.byte 'c,51
	.byte 95,'r
	.byte 'o,'o
	.byte 'm,'t
	.byte 'y,'p
	.byte 'e,0
	.byte 1,6
	.byte 0,0
	.byte 0,7
	.byte 0,1
	.dbsym e Parameter67_Message _Parameter67_Message A[32:32]kc
_Parameter611_Message::
	.byte 0,6
	.byte 17,24
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 9,'D
	.byte 'i,'a
	.byte 'l,'n
	.byte 'o,'r
	.byte 'm,0
	.byte 1,6
	.byte 0,0
	.byte 0,31
	.byte 0,1
	.dbsym e Parameter611_Message _Parameter611_Message A[28:28]kc
_Parameter612_Message::
	.byte 0,6
	.byte 18,41
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 15,'C
	.byte 'e,'n
	.byte 't,'e
	.byte 'r,32
	.byte 'D,'o
	.byte 'w,'n
	.byte 'm,'i
	.byte 'x,0
	.byte 2,17
	.byte 2,0
	.byte 0,5
	.byte 45,51
	.byte 'd,'B
	.byte 0,0
	.byte 1,5
	.byte 45,54
	.byte 'd,'B
	.byte 0
	.dbsym e Parameter612_Message _Parameter612_Message A[45:45]kc
_Parameter613_Message::
	.byte 0,6
	.byte 19,43
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 17,'S
	.byte 'u,'r
	.byte 'r,'o
	.byte 'u,'n
	.byte 'd,32
	.byte 'D,'o
	.byte 'w,'n
	.byte 'm,'i
	.byte 'x,0
	.byte 2,17
	.byte 2,0
	.byte 0,5
	.byte 45,51
	.byte 'd,'B
	.byte 0,0
	.byte 1,5
	.byte 45,54
	.byte 'd,'B
	.byte 0
	.dbsym e Parameter613_Message _Parameter613_Message A[47:47]kc
_Parameter711_Message::
	.byte 0,7
	.byte 17,24
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 9,'D
	.byte 'i,'a
	.byte 'l,'n
	.byte 'o,'r
	.byte 'm,0
	.byte 1,6
	.byte 0,0
	.byte 0,31
	.byte 0,1
	.dbsym e Parameter711_Message _Parameter711_Message A[28:28]kc
_Parameter712_Message::
	.byte 0,7
	.byte 18,41
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 15,'C
	.byte 'e,'n
	.byte 't,'e
	.byte 'r,32
	.byte 'D,'o
	.byte 'w,'n
	.byte 'm,'i
	.byte 'x,0
	.byte 2,17
	.byte 2,0
	.byte 0,5
	.byte 45,51
	.byte 'd,'B
	.byte 0,0
	.byte 1,5
	.byte 45,54
	.byte 'd,'B
	.byte 0
	.dbsym e Parameter712_Message _Parameter712_Message A[45:45]kc
_Parameter713_Message::
	.byte 0,7
	.byte 19,43
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 17,'S
	.byte 'u,'r
	.byte 'r,'o
	.byte 'u,'n
	.byte 'd,32
	.byte 'D,'o
	.byte 'w,'n
	.byte 'm,'i
	.byte 'x,0
	.byte 2,17
	.byte 2,0
	.byte 0,5
	.byte 45,51
	.byte 'd,'B
	.byte 0,0
	.byte 1,5
	.byte 45,54
	.byte 'd,'B
	.byte 0
	.dbsym e Parameter713_Message _Parameter713_Message A[47:47]kc
_Parameter41_Message::
	.byte 0,4
	.byte 1,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 49,0
	.byte 0,0
	.dbsym e Parameter41_Message _Parameter41_Message A[24:24]kc
_Parameter42_Message::
	.byte 0,4
	.byte 2,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 50,0
	.byte 0,0
	.dbsym e Parameter42_Message _Parameter42_Message A[24:24]kc
_Parameter43_Message::
	.byte 0,4
	.byte 3,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 51,0
	.byte 0,0
	.dbsym e Parameter43_Message _Parameter43_Message A[24:24]kc
_Parameter44_Message::
	.byte 0,4
	.byte 4,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 52,0
	.byte 0,0
	.dbsym e Parameter44_Message _Parameter44_Message A[24:24]kc
_Parameter45_Message::
	.byte 0,4
	.byte 5,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 53,0
	.byte 0,0
	.dbsym e Parameter45_Message _Parameter45_Message A[24:24]kc
_Parameter46_Message::
	.byte 0,4
	.byte 6,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 54,0
	.byte 0,0
	.dbsym e Parameter46_Message _Parameter46_Message A[24:24]kc
_Parameter47_Message::
	.byte 0,4
	.byte 7,20
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 11,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,32
	.byte 55,0
	.byte 0,0
	.dbsym e Parameter47_Message _Parameter47_Message A[24:24]kc
_Parameter51_Message::
	.byte 0,5
	.byte 1,18
	.byte 2,7
	.byte 1,0
	.byte 0,8
	.byte 9,'R
	.byte 'a,'w
	.byte 32,'D
	.byte 'a,'t
	.byte 'a,0
	.byte 0,0
	.dbsym e Parameter51_Message _Parameter51_Message A[22:22]kc
_Response51_Message::
	.byte 0,5
	.byte 1,9
	.byte 'R,'a
	.byte 'w,32
	.byte 'D,'a
	.byte 't,'a
	.byte 0
	.dbsym e Response51_Message _Response51_Message A[13:13]kc
_Parameter52_Message::
	.byte 0,5
	.byte 2,15
	.byte 2,7
	.byte 1,0
	.byte 0,8
	.byte 6,'P
	.byte 'G,'M
	.byte 32,51
	.byte 0,0
	.byte 0
	.dbsym e Parameter52_Message _Parameter52_Message A[19:19]kc
_Response52_Message::
	.byte 0,5
	.byte 2,6
	.byte 'P,'G
	.byte 'M,32
	.byte 51,0
	.dbsym e Response52_Message _Response52_Message A[10:10]kc
_Parameter53_Message::
	.byte 0,5
	.byte 3,17
	.byte 2,7
	.byte 1,0
	.byte 0,8
	.byte 8,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 0
	.dbsym e Parameter53_Message _Parameter53_Message A[21:21]kc
_Response53_Message::
	.byte 0,5
	.byte 3,8
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,0
	.dbsym e Response53_Message _Response53_Message A[12:12]kc
_Parameter54_Message::
	.byte 0,5
	.byte 4,15
	.byte 2,7
	.byte 1,0
	.byte 0,8
	.byte 6,'P
	.byte 'G,'M
	.byte 32,49
	.byte 0,0
	.byte 0
	.dbsym e Parameter54_Message _Parameter54_Message A[19:19]kc
_Response54_Message::
	.byte 0,5
	.byte 4,6
	.byte 'P,'G
	.byte 'M,32
	.byte 49,0
	.dbsym e Response54_Message _Response54_Message A[10:10]kc
_Parameter55_Message::
	.byte 0,5
	.byte 5,15
	.byte 2,7
	.byte 1,0
	.byte 0,8
	.byte 6,'P
	.byte 'G,'M
	.byte 32,50
	.byte 0,0
	.byte 0
	.dbsym e Parameter55_Message _Parameter55_Message A[19:19]kc
_Response55_Message::
	.byte 0,5
	.byte 5,6
	.byte 'P,'G
	.byte 'M,32
	.byte 50,0
	.dbsym e Response55_Message _Response55_Message A[10:10]kc
_Parameter56_Message::
	.byte 0,5
	.byte 6,15
	.byte 2,7
	.byte 1,0
	.byte 0,6
	.byte 6,'P
	.byte 'G,'M
	.byte 32,50
	.byte 0,0
	.byte 0
	.dbsym e Parameter56_Message _Parameter56_Message A[19:19]kc
_Response56_Message::
	.byte 0,5
	.byte 6,6
	.byte 'P,'G
	.byte 'M,32
	.byte 50,0
	.dbsym e Response56_Message _Response56_Message A[10:10]kc
_Parameter57_Message::
	.byte 0,5
	.byte 7,15
	.byte 2,7
	.byte 1,0
	.byte 0,8
	.byte 6,'P
	.byte 'G,'M
	.byte 32,52
	.byte 0,0
	.byte 0
	.dbsym e Parameter57_Message _Parameter57_Message A[19:19]kc
_Response57_Message::
	.byte 0,5
	.byte 7,6
	.byte 'P,'G
	.byte 'M,32
	.byte 52,0
	.dbsym e Response57_Message _Response57_Message A[10:10]kc
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
_group_sel1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e group_sel1 _group_sel1 c
_group_sel2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e group_sel2 _group_sel2 c
_cascade::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e cascade _cascade c
_aes1_output::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes1_output _aes1_output c
_aes2_output::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes2_output _aes2_output c
_aes3_output::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes3_output _aes3_output c
_aes4_output::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes4_output _aes4_output c
_aes5_output::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes5_output _aes5_output c
_aes6_output::
	.blkb 1
	.area idata
	.byte 6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes6_output _aes6_output c
_aes7_output::
	.blkb 1
	.area idata
	.byte 7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes7_output _aes7_output c
_aes8_output::
	.blkb 1
	.area idata
	.byte 8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes8_output _aes8_output c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes_lock2 _aes_lock2 c
_aes1_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes1_output_trimH _aes1_output_trimH c
_aes2_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes2_output_trimH _aes2_output_trimH c
_aes3_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes3_output_trimH _aes3_output_trimH c
_aes4_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes4_output_trimH _aes4_output_trimH c
_aes5_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes5_output_trimH _aes5_output_trimH c
_aes6_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes6_output_trimH _aes6_output_trimH c
_aes7_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes7_output_trimH _aes7_output_trimH c
_aes8_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes8_output_trimH _aes8_output_trimH c
_aes1_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes1_output_trimL _aes1_output_trimL c
_aes2_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes2_output_trimL _aes2_output_trimL c
_aes3_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes3_output_trimL _aes3_output_trimL c
_aes4_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes4_output_trimL _aes4_output_trimL c
_aes5_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes5_output_trimL _aes5_output_trimL c
_aes6_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes6_output_trimL _aes6_output_trimL c
_aes7_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes7_output_trimL _aes7_output_trimL c
_aes8_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes8_output_trimL _aes8_output_trimL c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e psdi_format _psdi_format c
_pgroup_sel1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e pgroup_sel1 _pgroup_sel1 c
_pgroup_sel2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e pgroup_sel2 _pgroup_sel2 c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e audio2 _audio2 c
_save_settings_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e save_settings_output _save_settings_output c
_save_settings_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e save_settings_input _save_settings_input c
_save_settings_audio::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e save_settings_audio _save_settings_audio c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
_aes1_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes1_output_agc_enabled _aes1_output_agc_enabled c
_aes2_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes2_output_agc_enabled _aes2_output_agc_enabled c
_aes3_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes3_output_agc_enabled _aes3_output_agc_enabled c
_aes4_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes4_output_agc_enabled _aes4_output_agc_enabled c
_aes5_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes5_output_agc_enabled _aes5_output_agc_enabled c
_aes6_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes6_output_agc_enabled _aes6_output_agc_enabled c
_aes7_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes7_output_agc_enabled _aes7_output_agc_enabled c
_aes8_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e aes8_output_agc_enabled _aes8_output_agc_enabled c
_target1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e target1 _target1 c
_target2::
	.blkb 1
	.area idata
	.byte 227
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e target2 _target2 c
_ratio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e ratio1 _ratio1 c
_ratio2::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e ratio2 _ratio2 c
_range1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e range1 _range1 c
_range2::
	.blkb 1
	.area idata
	.byte 12
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e range2 _range2 c
_peak1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e peak1 _peak1 c
_peak2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e peak2 _peak2 c
_threshold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e threshold _threshold c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbsym e frame_tx _frame_tx c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 578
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
; 
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock60_5994;
; 	
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL};
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};
; const char MenuName1_Message[] = {0x00, 0x00, 0x02, 9, chM, che, cht, cha, chd, cha, cht, cha, NULL}; 
; #ifndef RAW_DATA
; const char MenuName2_Message[] = {0x00, 0x01, 0x03, 13, chC, cho, chn, chf, chi, chg, chu, chr, cha, cht, chi, cho, chn, NULL}; 
; const char MenuName3_Message[] = {0x00, 0x01, 0x02, 8, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName4_Message[] = {0x00, 0x01, 0x04, 7, chP, chr, che, chs, che, cht, chs, NULL}; 
; #endif
; #ifdef RAW_DATA
; const char MenuName5_Message[] = {0x00, 0x00, 0x03, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};
; #endif
; 
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x06, 0x02, 0x02, 0x02, 0x03};
; const char Menu2OID_Message[] = {0x00, 0x00, 0x02, 24, 0x05, 0x03, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 0x05,0x04, 6,1, 6,2, 6,3, 6,4, 6,5, 6,6, 6,7, 6, 0x11, 6, 0x12, 6, 0x13, 0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; #ifndef RAW_DATA
; const char Menu3OID_Message[] = {0x00, 0x01, 0x03, 3, 0x03, 0x31, 0x03, 0x32, 0x03, 0x33, 0x03, 0x12, 0x03, 0x13, 0x03, 0x14, 0x03, 0x15, 0x03, 0x16, 0x03, 0x17, 0x03, 0x18, 0x03, 0x19, 0x03, 0x10, 0x03, 0x11, 0x03, 0x0D}; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 2, 0x03, 0x34, 0x03, 0x35}; 
; const char Menu5OID_Message[] = {0x00, 0x01, 0x04, 2, 0x03, 0x36, 0x03, 0x37}; 
; #endif
; #ifdef RAW_DATA
; const char Menu6OID_Message[] = {0x00, 0x00, 0x03, 7, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; #endif
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; #ifdef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 9, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 
; 							0x03, 0x1B, 0x03, 0x1F,	0x03, 0x1D,	0x03, 0x1E, 0x03, 0x1C, 0x03, 0x23,	
; 							0x03, 0x02, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	
; 							0x02, 0x0A, 0x02, 0x0B, 0x02, 0x0C, 0x03, 0x01, 0x03, 0x05, 0x03, 0x03, 
; 							0x03, 0x04, 
; 							}; 
; #endif
; 
; #ifndef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 35, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 
; 							0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 
; 							0x02, 0x0E,	0x02, 0x0D, 
; 							0x05, 0x01, 5, 2, 5,3, 5,4 , 5,5, 5,6,5,7,
; 											
; 							0x02, 0x0F, 
; 							0x02, 0x10, 2, 0x14, 2, 0x15, 2, 0x16,
; 							
; 							6,1, 6,2,  6,0x11, 6, 0x12, 6, 0x13, 
; 							6,3, 6,4, 6,5, 6,6, 6,7, 
; 							7,0x11, 7, 0x12, 7, 0x13, 
; 							 
; 							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
; 							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
; 							
; 							8,0x11, 8, 0x12, 8, 0x13, 
; 							9, 0x11, 9, 0x12, 9, 0x13,
; 							
; 							0x02, 0x11, 0x02, 0x12, 0x02, 0x13,
; 							
; 							0x03, 0x33, 0x03, 0x34, 0x03, 0x35,
; 							0x03, 0x36, 0x37,
; 							0x03, 0x31, 0x03, 0x32,0x03, 0x30,
; 							};    
; /*							
; 							0x02, 0x05, 0x02, 0x06, 
; 							0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,	0x02, 0x0B, 
; 							0x02, 0x0C, }; */
; #endif
; 							
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 8, chM, NO6, NO2, NO0, NO5, chC, chR, NULL};
; const char ParamName_Message[] = {0x00, 0x01, 0x06, 50, 
; 	 					 chM, chD, DASH, chS, chD, chI, SPACE, 
; 						 chE, chm, chb, che, chd, chd, che, chd, SPACE,
; 						 chA, chu, chd, chi, cho, SPACE,
; 						 chP, chr, cho, chc, che, chs, chs, cho, chr, SPACE, 
; 						 chw, F_SLASH, SPACE, chV, chA, chN, chC, 
; 						 SPACE, chD, che, cht, che, chc, cht, chi, cho, chn, NULL};
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; 
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; 							
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; 
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; 
; // Manufacturer Name
; const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 9, 
; 							chS, chu, chp, chp, chl, chi, che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Board Revision 
; const char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
; 							NULL_CONSTRAINT, 0};
; 
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; // SIGNAL STATUS
; const char Parameter24_Message[] = {0x00, 0x02, 0x04, 79, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 57, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x01, 14, chA, chE, chS, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							};
; 
; // SDI FORMAT
; const char Parameter21A_Message[] = {0x00, 0x02, 0x01, 135, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 4, chS, chD, chI, NULL,
; 							ALARM_TABLE, 122, 9, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 7, chS, chD, DASH, NO5, NO2, NO5, NULL, 
; 							0x02, 0x00, 7, chS, chD, DASH, NO6, NO2, NO5, NULL, 
; 							0x03, 0x00, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO0, NULL,
; 							0x04, 0x00, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO6, NO0, NULL,
; 							0x05, 0x00, 15, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
; 							0x06, 0x00, 14, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
; 							0x07, 0x00, 11, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO6, NO0, NULL,
; 							0x08, 0x00, 7, chL, cho, chc, chk, che, chd, NULL,
; 							};
; 
; // SDI FORMAT
; const char Parameter21B_Message[] = {0x00, 0x02, 0x01, 135, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 4, chS, chD, chI, NULL,
; 							CHOICE_CONSTRAINT, 122, 9, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 7, chS, chD, DASH, NO5, NO2, NO5, NULL, 
; 							0x00, 0x02, 7, chS, chD, DASH, NO6, NO2, NO5, NULL, 
; 							0x00, 0x03, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO0, NULL,
; 							0x00, 0x04, 12, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO6, NO0, NULL,
; 							0x00, 0x05, 15, chH, chD, DASH, NO1, NO0, NO8, NO0, chi, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
; 							0x00, 0x06, 14, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO5, NO9, DOT, NO9, NO4, NULL,
; 							0x00, 0x07, 11, chH, chD, DASH, NO7, NO2, NO0, chp, F_SLASH, NO6, NO0, NULL,
; 							0x00, 0x08, 7, chL, cho, chc, chk, che, chd, NULL,
; 							};
; unsigned char sdi_alarm = YES;
; 						
; // AES1
; const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 93, 0x00, ALARM_PARAM_TYPE, ALARM_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							ALARM_TABLE, 65, 4, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x02, 0x00, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x03, 0x00, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; unsigned char aes1_alarm = NO, paes1_alarm;
; 
; // AES2 
; const char Parameter23A_Message[] = {0x00, 0x02, 0x03, 93, 0x00, ALARM_PARAM_TYPE, ALARM_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							ALARM_TABLE, 65, 4, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x02, 0x00, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x03, 0x00, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; const char Parameter23B_Message[] = {0x00, 0x02, 0x03, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; unsigned char aes2_alarm = NO, paes2_alarm;
; 						
; // VANC DETECTED
; char Parameter2D_Message[] = {0x00, 0x02, 0x0D, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chV, chA, chN, chC, NULL, 
; 							ALARM_TABLE, 29, 2, 
; 							0x00, 0x02, 13, chN, cho, cht, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							0x01, 0x00, 9, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							};
; 
; // VANC LINE NUMBER
; unsigned char line_number_MSB = 0, line_number_LSB = 0, pline_number_MSB, pline_number_LSB;
; 
; const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x07, 0xff, 0,1};
; 							
; // EMBEDDED INPUT
; const char Parameter2F_Message[] = {0x00, 0x02, 0x0F, 24, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXT_DISPLAY, 15, 
; 							chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL, NULL_CONSTRAINT, 0};
; 
; // EMBEDDED INPUT
; char Response2F_Message[] = {0x00, 0x02, 0x0F, 23, 
; 							chE, chE, chP, chP, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, SPACE, SPACE, DASH, DASH, DASH, DASH, NULL};
; 
; // Dolby Configuration
; const char Parameter210_Message[] = {0x00, 0x02, 0x10, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chC, cho, chn, chf, chi, chg, chu, chr, cha, cht, chi, cho, chn, NULL, 
; 							CHOICE_CONSTRAINT, 15, 2, 
; 							0x00, 0x01, 4, NO2, F_SLASH, NO0, NULL, 
; 							0x00, 0x00, 4, NO5, DOT, NO1, NULL, 
; 							};
; // Dolby Configuration
; const char Parameter214_Message[] = {0x00, 0x02, 0x14, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, chF, chr, cha, chm, che, SPACE, chR, cha, cht, che, NULL, 
; 							CHOICE_CONSTRAINT, 16, 2, 
; 							0x00, 0x00, 6, NO2, NO9, DOT, NO9, NO7, NULL, 
; 							0x00, 0x01, 3, NO3, NO0, NULL, 
; 							};
; 
; // Dolby Configuration
; const char Parameter215_Message[] = {0x00, 0x02, 0x15, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chR, che, chv, chi, chs, chi, cho, chn, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x00, 15, 0,1 
; 							};
; 
; // Dolby Configuration
; const char Parameter216_Message[] = {0x00, 0x02, 0x16, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chO, chr, chi, chg, chi, chn, cha, cht, cho, chr, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x00, 255, 0,1 
; 							};
; 							
; 							
; 							
; // DIALNORM
; const char Parameter61_Message[] = {0x00, 0x06, 0x01, 26, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, chP, chr, cho, chg, chr, cha, chm, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; // DIALNORM
; const char Parameter62_Message[] = {0x00, 0x06, 0x02, 24, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, cha, cht, cha, chr, cha, cht, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; 
; // DIALNORM
; const char Parameter63_Message[] = {0x00, 0x06, 0x03, 26, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, cha, chc, NO3, UNDERSCORE, cha, chc, chm, cho, chd, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; // DIALNORM
; const char Parameter64_Message[] = {0x00, 0x06, 0x04, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, cha, chc, NO3, UNDERSCORE, chd, chs, chu, chr, chm, cho, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; // DIALNORM
; const char Parameter65_Message[] = {0x00, 0x06, 0x05, 25, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, cha, chc, NO3, UNDERSCORE, chl, chf, che, cho, chn, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; // DIALNORM
; const char Parameter66_Message[] = {0x00, 0x06, 0x06, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chm, chi, chx, chl, che, chv, che, chl, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; // DIALNORM
; const char Parameter67_Message[] = {0x00, 0x06, 0x07, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chr, cho, cho, chm, cht, chy, chp, che, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 							
; // DIALNORM
; const char Parameter611_Message[] = {0x00, 0x06, 0x11, 24, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
; const char Parameter612_Message[] = {0x00, 0x06, 0x12, 41, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Surround Downmix
; const char Parameter613_Message[] = {0x00, 0x06, 0x13, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // DIALNORM
; const char Parameter711_Message[] = {0x00, 0x07, 0x11, 24, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
; const char Parameter712_Message[] = {0x00, 0x07, 0x12, 41, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Surround Downmix
; const char Parameter713_Message[] = {0x00, 0x07, 0x13, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; /*// DIALNORM
; const char Parameter811_Message[] = {0x00, 0x08, 0x11, 24, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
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
; 	*/		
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
; const char Parameter41_Message[] = {0x00, 0x04, 0x01, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 11, chR, cha, chw, SPACE, chD, cha, cht, cha, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; 
; const char Parameter42_Message[] = {0x00, 0x04, 0x02, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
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
; char Response47_Message[128];
; 
; // Product ID 
; const char Parameter51_Message[] = {0x00, 0x05, 0x1, 18, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response51_Message[] = {0x00, 0x05, 0x01, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};
; 
; // Product ID 
; const char Parameter52_Message[] = {0x00, 0x05, 0x2, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO3, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response52_Message[] = {0x00, 0x05, 0x02, 6, chP, chG, chM, SPACE, NO3, NULL,};
; 
; // Product ID 
; const char Parameter53_Message[] = {0x00, 0x05, 0x3, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response53_Message[] = {0x00, 0x05, 0x03, 8, chD, cho, chl, chb, chy, SPACE, chE, NULL};
; 
; // Product ID 
; const char Parameter54_Message[] = {0x00, 0x05, 0x4, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO1, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response54_Message[] = {0x00, 0x05, 0x04, 6, chP, chG, chM, SPACE, NO1, NULL};
; 
; // Product ID 
; const char Parameter55_Message[] = {0x00, 0x05, 0x5, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response55_Message[] = {0x00, 0x05, 0x05, 6, chP, chG, chM, SPACE, NO2, NULL};
; 
; // Product ID 
; const char Parameter56_Message[] = {0x00, 0x05, 0x6, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response56_Message[] = {0x00, 0x05, 0x06, 6, chP, chG, chM, SPACE, NO2, NULL};
; 
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};
;   							
; MultiFrameMessage Parameter28, Parameter24, Parameter22A, Parameter23A, Parameter22B, Parameter23B, Parameter2E;
; MultiFrameMessage Parameter21A, Parameter21B, Parameter25, Parameter26, Parameter27, Parameter29, Parameter2A, Parameter2D;
; MultiFrameMessage Parameter2B, Parameter2C, Parameter2F, Response2F, Parameter210, Parameter214, Parameter215, Parameter216;
; MultiFrameMessage Parameter61, Parameter62, Parameter63, Parameter64, Parameter65, Parameter66, Parameter67, Parameter611, Parameter612, Parameter613;
; MultiFrameMessage Parameter711, Parameter712, Parameter713;
; /*MultiFrameMessage Parameter811, Parameter812, Parameter813;
; MultiFrameMessage Parameter911, Parameter912, Parameter913;
; */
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
; MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuName4;
; MultiFrameMessage ParameterProduct, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
; MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
; #ifdef RAW_DATA
; MultiFrameMessage MenuName5, Menu6OID, Parameter41, Parameter42, Parameter43, Parameter44, Response41, Response42, Response43, Response44, Parameter56, Response56, Parameter57, Response57;
; MultiFrameMessage Parameter45, Parameter46, Parameter47, Response45, Response46, Response47, Parameter51, Response51, Parameter52, Response52, Parameter53, Response53, Parameter54, Response54, Parameter55, Response55;
; #endif
; 
; unsigned char group_sel1 = 0, group_sel2 = 0;
; unsigned char cascade=0, aes1_output=1, aes2_output=2, aes3_output=3, aes4_output=4;
; unsigned char aes5_output=5, aes6_output=6, aes7_output=7, aes8_output=8;
; 
; unsigned char parameter_change = NO;
; unsigned char parameter_tx_complete = YES;
; unsigned char parameter_refresh = PARAMETER_MIN;
; unsigned char aes1_lock=DOLBY_E, aes2_lock=COMPRESSED, aes3_lock=0, aes4_lock=0;
; unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
; unsigned char aes_lock1=COMPRESSED, aes_lock2=DOLBY_AC3;
; unsigned char aes1_output_trimH = 0, aes2_output_trimH = 0;
; unsigned char aes3_output_trimH = 0, aes4_output_trimH = 0;
; unsigned char aes5_output_trimH = 0, aes6_output_trimH = 0;
; unsigned char aes7_output_trimH = 0, aes8_output_trimH = 0;
; unsigned char aes1_output_trimL = 0, aes2_output_trimL = 0;
; unsigned char aes3_output_trimL = 0, aes4_output_trimL = 0;
; unsigned char aes5_output_trimL = 0, aes6_output_trimL = 0;
; unsigned char aes7_output_trimL = 0, aes8_output_trimL = 0;
; unsigned char agc_or_leveler;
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
; unsigned char pgroup_sel1 = 0xFF;
; unsigned char pgroup_sel2 = 0xFF;
; unsigned char audio1 = 0, audio2 = 0;
; unsigned char save_settings_output = NO;
; unsigned char save_settings_input = NO;
; unsigned char save_settings_audio = NO;
; unsigned char signal_status_change = NO;
; 
; unsigned char aes1_output_agc_enabled = 0;
; unsigned char aes2_output_agc_enabled = 0;
; unsigned char aes3_output_agc_enabled = 0;
; unsigned char aes4_output_agc_enabled = 0;
; unsigned char aes5_output_agc_enabled = 0;
; unsigned char aes6_output_agc_enabled = 0;
; unsigned char aes7_output_agc_enabled = 0;
; unsigned char aes8_output_agc_enabled = 0;
; 
; unsigned char target1 = 0xFF, target2 = 0xE3;
; unsigned char ratio1 = 0, ratio2 = 4;
; unsigned char range1 = 0, range2 = 12;
; unsigned char peak1 = 0xFF, peak2 = 0;
; unsigned char threshold = 0;
; 
; unsigned char OID_check1 = 0;
; unsigned char OID_check0 = 0;
; unsigned char frame_tx = NO;
; 
; unsigned char vanc_detected, pvanc_detected, metadata_removal;
; unsigned char psd, phd, pframe_rate_50, pframe_rate_60, plock1080, plock720, plock60_5994;
; 
; 		
; 							
; /******************************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 579
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X16
	xjmp L5
X16:
X0:
	.dbline 579
	.dbline 580
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L7
X1:
	.dbline 580
	.dbline 581
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 582
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 583
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 585
; 	   //signal_status_change = YES;
; 	   }
	xjmp L8
L7:
	.dbline 586
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L9
X2:
	.dbline 586
	.dbline 587
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 588
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 589
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 591
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 592
;     else if ((psd != sd) || (phd != hd) || (pframe_rate_50 != frame_rate_50) || (pframe_rate_60 != frame_rate_60) || (plock1080 != lock1080) || (plock720 != lock720) || (plock60_5994 != lock60_5994)){
	lds R2,_sd
	lds R3,_psd
	cp R3,R2
	brne L18
X3:
	lds R2,_hd
	lds R3,_phd
	cp R3,R2
	brne L18
X4:
	lds R2,_frame_rate_50
	lds R3,_pframe_rate_50
	cp R3,R2
	brne L18
X5:
	lds R2,_frame_rate_60
	lds R3,_pframe_rate_60
	cp R3,R2
	brne L18
X6:
	lds R2,_lock1080
	lds R3,_plock1080
	cp R3,R2
	brne L18
X7:
	lds R2,_lock720
	lds R3,_plock720
	cp R3,R2
	brne L18
X8:
	lds R2,_lock60_5994
	lds R3,_plock60_5994
	cp R3,R2
	breq L11
X9:
L18:
	.dbline 592
	.dbline 593
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 594
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 595
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 596
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 597
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 598
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 599
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 600
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 601
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 602
; 	   } 
	xjmp L12
L11:
	.dbline 603
; 	else if ((pline_number_LSB != line_number_LSB) || (pline_number_MSB != line_number_MSB)){
	lds R2,_line_number_LSB
	lds R3,_pline_number_LSB
	cp R3,R2
	brne L21
X10:
	lds R2,_line_number_MSB
	lds R3,_pline_number_MSB
	cp R3,R2
	breq L19
X11:
L21:
	.dbline 603
	.dbline 604
; 	   parameter_refresh = LINE_NUMBER;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 605
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 606
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 607
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 608
; 	   } 
	xjmp L20
L19:
	.dbline 609
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L22
X12:
	.dbline 609
	.dbline 610
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 611
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 612
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 613
; 	   }
	xjmp L23
L22:
	.dbline 676
; /*	else if (paes1_alarm != aes1_alarm){
; 	   parameter_refresh = AES1_LOCK_PARAM;
; 	   parameter_change = YES;
; 	   paes1_alarm = aes1_alarm;
; 	   }
; 	else if (paes2_alarm != aes2_alarm){
; 	   parameter_refresh = AES2_LOCK_PARAM;
; 	   parameter_change = YES;
; 	   paes2_alarm = aes2_alarm;
; 	   }
; 	else if (aes_lock1 != paes_lock1){
;  	   parameter_refresh = AES_LOCK1;
; 	   parameter_change = YES;
; 	   paes_lock1 = aes_lock1;
; 	   }
;  	else if (aes_lock2 != paes_lock2){
;  	   parameter_refresh = AES_LOCK2;
; 	   parameter_change = YES;
; 	   paes_lock2 = aes_lock2;
; 	   }
;  	else if (aes3_lock != paes3_lock){
;  	   parameter_refresh = AES3_LOCK;
; 	   parameter_change = YES;
; 	   paes3_lock = aes3_lock;
; 	   signal_status_change = YES;
; 	   }
;  	else if (aes4_lock != paes4_lock){
;  	   parameter_refresh = AES4_LOCK;
; 	   parameter_change = YES;
; 	   paes4_lock = aes4_lock;
; 	   signal_status_change = YES;
; 	   }
;     else if (aes5_lock != paes5_lock){
;  	   parameter_refresh = AES5_LOCK;
; 	   parameter_change = YES;
; 	   paes5_lock = aes5_lock;
; 	   signal_status_change = YES;
; 	   }
;  	else if (aes6_lock != paes6_lock){
;  	   parameter_refresh = AES6_LOCK;
; 	   parameter_change = YES;
; 	   paes6_lock = aes6_lock;
; 	   signal_status_change = YES;
; 	   }
;     else if (aes7_lock != paes7_lock){
;  	   parameter_refresh = AES7_LOCK;
; 	   parameter_change = YES;
; 	   paes7_lock = aes7_lock;
; 	   signal_status_change = YES;
; 	   }
;  	else if (aes8_lock != paes8_lock){
;  	   parameter_refresh = AES8_LOCK;
; 	   parameter_change = YES;
; 	   paes8_lock = aes8_lock;
; 	   signal_status_change = YES;
; 	   }
;     else if (signal_status_change == YES){
; 	   parameter_refresh = SIGNAL_STATUS;
; 	   parameter_change = YES;
; 	   signal_status_change = NO;
; 	   }*/
; 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L24
X13:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L24
X14:
	.dbline 676
	.dbline 677
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brlo L26
X15:
	.dbline 678
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L27
L26:
	.dbline 680
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L27:
	.dbline 681
; 	   }
L24:
L23:
L20:
L12:
L10:
L8:
	.dbline 682
;  	}
L5:
	.dbline -2
L4:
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
	.dbline 689
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 692
;    unsigned char temp;
;    
;    *(Response41_Message + 0) = 0x00;
	clr R2
	sts _Response41_Message,R2
	.dbline 693
;    *(Response41_Message + 1) = 0x04;
	ldi R24,4
	sts _Response41_Message+1,R24
	.dbline 694
;    *(Response41_Message + 2) = 0x01;
	ldi R24,1
	sts _Response41_Message+2,R24
	.dbline 695
;    *(Response41_Message + 3) = 124;
	ldi R24,124
	sts _Response41_Message+3,R24
	.dbline 697
;    
;    *(Response42_Message + 0) = 0x00;
	sts _Response42_Message,R2
	.dbline 698
;    *(Response42_Message + 1) = 0x04;
	ldi R24,4
	sts _Response42_Message+1,R24
	.dbline 699
;    *(Response42_Message + 2) = 0x02;
	ldi R24,2
	sts _Response42_Message+2,R24
	.dbline 700
;    *(Response42_Message + 3) = 124;
	ldi R24,124
	sts _Response42_Message+3,R24
	.dbline 702
;    
;    *(Response43_Message + 0) = 0x00;
	sts _Response43_Message,R2
	.dbline 703
;    *(Response43_Message + 1) = 0x04;
	ldi R24,4
	sts _Response43_Message+1,R24
	.dbline 704
;    *(Response43_Message + 2) = 0x03;
	ldi R24,3
	sts _Response43_Message+2,R24
	.dbline 705
;    *(Response43_Message + 3) = 124;
	ldi R24,124
	sts _Response43_Message+3,R24
	.dbline 707
;    
;    *(Response44_Message + 0) = 0x00;
	sts _Response44_Message,R2
	.dbline 708
;    *(Response44_Message + 1) = 0x04;
	ldi R24,4
	sts _Response44_Message+1,R24
	.dbline 709
;    *(Response44_Message + 2) = 0x04;
	sts _Response44_Message+2,R24
	.dbline 710
;    *(Response44_Message + 3) = 124;
	ldi R24,124
	sts _Response44_Message+3,R24
	.dbline 712
;   
;    *(Response45_Message + 0) = 0x00;
	sts _Response45_Message,R2
	.dbline 713
;    *(Response45_Message + 1) = 0x04;
	ldi R24,4
	sts _Response45_Message+1,R24
	.dbline 714
;    *(Response45_Message + 2) = 0x05;
	ldi R24,5
	sts _Response45_Message+2,R24
	.dbline 715
;    *(Response45_Message + 3) = 124;
	ldi R24,124
	sts _Response45_Message+3,R24
	.dbline 717
;    
;    *(Response46_Message + 0) = 0x00;
	sts _Response46_Message,R2
	.dbline 718
;    *(Response46_Message + 1) = 0x04;
	ldi R24,4
	sts _Response46_Message+1,R24
	.dbline 719
;    *(Response46_Message + 2) = 0x06;
	ldi R24,6
	sts _Response46_Message+2,R24
	.dbline 720
;    *(Response46_Message + 3) = 124;
	ldi R24,124
	sts _Response46_Message+3,R24
	.dbline 722
;    
;    *(Response47_Message + 0) = 0x00;
	sts _Response47_Message,R2
	.dbline 723
;    *(Response47_Message + 1) = 0x04;
	ldi R24,4
	sts _Response47_Message+1,R24
	.dbline 724
;    *(Response47_Message + 2) = 0x07;
	ldi R24,7
	sts _Response47_Message+2,R24
	.dbline 725
;    *(Response47_Message + 3) = 124;
	ldi R24,124
	sts _Response47_Message+3,R24
	.dbline 729
;   
;    //*(ParamBoardRev_Message+8) = board_revision;
;       
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 730
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 731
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
	.dbline 733
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 734
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 735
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
	.dbline 737
; 
;    temp = sizeof(MenuName0_Message);
	ldi R20,18
	.dbline 738
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 739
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
	.dbline 741
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,13
	.dbline 742
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 743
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
	.dbline 761
;    
;    
; #ifndef RAW_DATA
;   
;    temp = sizeof(MenuName2_Message);
;    MenuName2.length = temp;
;    MenuName2.CRC = getMessageCrc(MenuName2_Message, MenuName2.length, 0);
;    
;    temp = sizeof(MenuName3_Message);
;    MenuName3.length = temp;
;    MenuName3.CRC = getMessageCrc(MenuName3_Message, MenuName3.length, 0);
;    
;    temp = sizeof(MenuName4_Message);
;    MenuName4.length = temp;
;    MenuName4.CRC = getMessageCrc(MenuName4_Message, MenuName4.length, 0);
; #endif
; #ifdef RAW_DATA
;    temp = sizeof(MenuName5_Message);
	.dbline 762
;    MenuName5.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName5+1,R3
	sts _MenuName5,R2
	.dbline 763
;    MenuName5.CRC = getMessageCrc(MenuName5_Message, MenuName5.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuName5
	lds R19,_MenuName5+1
	ldi R16,<_MenuName5_Message
	ldi R17,>_MenuName5_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuName5+2+1,R11
	sts _MenuName5+2,R10
	.dbline 766
; #endif
;   
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 767
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 768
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
	.dbline 770
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 771
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 772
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
	.dbline 774
; 
;    WDR();
	wdr
	.dbline 776
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 777
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 778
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
	.dbline 780
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,52
	.dbline 781
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 782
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
	.dbline 799
; 
;    
; #ifndef RAW_DATA   
;    temp = sizeof(Menu3OID_Message);
;    Menu3OID.length = temp;
;    Menu3OID.CRC = getMessageCrc(Menu3OID_Message, Menu3OID.length, 0);
; 
;    temp = sizeof(Menu4OID_Message);
;    Menu4OID.length = temp;
;    Menu4OID.CRC = getMessageCrc(Menu4OID_Message, Menu4OID.length, 0);
; 
;    temp = sizeof(Menu5OID_Message);
;    Menu5OID.length = temp;
;    Menu5OID.CRC = getMessageCrc(Menu5OID_Message, Menu5OID.length, 0);
; #endif
; #ifdef RAW_DATA
;    temp = sizeof(Menu6OID_Message);
	ldi R20,18
	.dbline 800
;    Menu6OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu6OID+1,R3
	sts _Menu6OID,R2
	.dbline 801
;    Menu6OID.CRC = getMessageCrc(Menu6OID_Message, Menu6OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Menu6OID
	lds R19,_Menu6OID+1
	ldi R16,<_Menu6OID_Message
	ldi R17,>_Menu6OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Menu6OID+2+1,R11
	sts _Menu6OID+2,R10
	.dbline 804
; #endif   
;    
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,121
	.dbline 805
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 806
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
	.dbline 808
;    
;    temp = sizeof(Parameter21A_Message);
	ldi R20,139
	.dbline 809
;    Parameter21A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21A+1,R3
	sts _Parameter21A,R2
	.dbline 810
;    Parameter21A.CRC = getMessageCrc(Parameter21A_Message, Parameter21A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter21A
	lds R19,_Parameter21A+1
	ldi R16,<_Parameter21A_Message
	ldi R17,>_Parameter21A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter21A+2+1,R11
	sts _Parameter21A+2,R10
	.dbline 812
;    
;    temp = sizeof(Parameter21B_Message);
	.dbline 813
;    Parameter21B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21B+1,R3
	sts _Parameter21B,R2
	.dbline 814
;    Parameter21B.CRC = getMessageCrc(Parameter21B_Message, Parameter21B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter21B
	lds R19,_Parameter21B+1
	ldi R16,<_Parameter21B_Message
	ldi R17,>_Parameter21B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter21B+2+1,R11
	sts _Parameter21B+2,R10
	.dbline 816
;   
;    temp = sizeof(Parameter22A_Message);
	ldi R20,99
	.dbline 817
;    Parameter22A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22A+1,R3
	sts _Parameter22A,R2
	.dbline 818
;    Parameter22A.CRC = getMessageCrc(Parameter22A_Message, Parameter22A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter22A
	lds R19,_Parameter22A+1
	ldi R16,<_Parameter22A_Message
	ldi R17,>_Parameter22A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter22A+2+1,R11
	sts _Parameter22A+2,R10
	.dbline 820
;    
;    temp = sizeof(Parameter23A_Message);
	.dbline 821
;    Parameter23A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23A+1,R3
	sts _Parameter23A,R2
	.dbline 822
;    Parameter23A.CRC = getMessageCrc(Parameter23A_Message, Parameter23A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter23A
	lds R19,_Parameter23A+1
	ldi R16,<_Parameter23A_Message
	ldi R17,>_Parameter23A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter23A+2+1,R11
	sts _Parameter23A+2,R10
	.dbline 824
;    
;    temp = sizeof(Parameter22B_Message);
	.dbline 825
;    Parameter22B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22B+1,R3
	sts _Parameter22B,R2
	.dbline 826
;    Parameter22B.CRC = getMessageCrc(Parameter22B_Message, Parameter22B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter22B
	lds R19,_Parameter22B+1
	ldi R16,<_Parameter22B_Message
	ldi R17,>_Parameter22B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter22B+2+1,R11
	sts _Parameter22B+2,R10
	.dbline 828
;    
;    temp = sizeof(Parameter23B_Message);
	.dbline 829
;    Parameter23B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23B+1,R3
	sts _Parameter23B,R2
	.dbline 830
;    Parameter23B.CRC = getMessageCrc(Parameter23B_Message, Parameter23B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter23B
	lds R19,_Parameter23B+1
	ldi R16,<_Parameter23B_Message
	ldi R17,>_Parameter23B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter23B+2+1,R11
	sts _Parameter23B+2,R10
	.dbline 832
;    
;    temp = sizeof(Parameter24_Message);
	ldi R20,84
	.dbline 833
;    Parameter24.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24+1,R3
	sts _Parameter24,R2
	.dbline 834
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
	.dbline 836
;    
;    temp = sizeof(Parameter2D_Message);
	ldi R20,47
	.dbline 837
;    Parameter2D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2D+1,R3
	sts _Parameter2D,R2
	.dbline 838
;    Parameter2D.CRC = getMessageCrc1(Parameter2D_Message, Parameter2D.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2D
	lds R19,_Parameter2D+1
	ldi R16,<_Parameter2D_Message
	ldi R17,>_Parameter2D_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Parameter2D+2+1,R11
	sts _Parameter2D+2,R10
	.dbline 840
;    
;    WDR();
	wdr
	.dbline 842
;    
;    temp = sizeof(Parameter2E_Message);
	ldi R20,36
	.dbline 843
;    Parameter2E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2E+1,R3
	sts _Parameter2E,R2
	.dbline 844
;    Parameter2E.CRC = getMessageCrc(Parameter2E_Message, Parameter2E.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2E
	lds R19,_Parameter2E+1
	ldi R16,<_Parameter2E_Message
	ldi R17,>_Parameter2E_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2E+2+1,R11
	sts _Parameter2E+2,R10
	.dbline 887
; 
; /*   
;    temp = sizeof(Parameter25_Message);
;    Parameter25.length = temp;
;    Parameter25.CRC = getMessageCrc(Parameter25_Message, Parameter25.length, 0);
;    
;    temp = sizeof(Parameter26_Message);
;    Parameter26.length = temp;
;    Parameter26.CRC = getMessageCrc(Parameter26_Message, Parameter26.length, 0);
;    
;    temp = sizeof(Parameter27_Message);
;    Parameter27.length = temp;
;    Parameter27.CRC = getMessageCrc(Parameter27_Message, Parameter27.length, 0);
;    
;    temp = sizeof(Parameter28_Message);
;    Parameter28.length = temp;
;    Parameter28.CRC = getMessageCrc(Parameter28_Message, Parameter28.length, 0);
;   
;    temp = sizeof(Parameter29_Message);
;    Parameter29.length = temp;
;    Parameter29.CRC = getMessageCrc(Parameter29_Message, Parameter29.length, 0);
;   
;    temp = sizeof(Parameter2A_Message);
;    Parameter2A.length = temp;
;    Parameter2A.CRC = getMessageCrc(Parameter2A_Message, Parameter2A.length, 0);
;    
;    WDR();
;    
;    temp = sizeof(Parameter2B_Message);
;    Parameter2B.length = temp;
;    Parameter2B.CRC = getMessageCrc(Parameter2B_Message, Parameter2B.length, 0);
; 
;    temp = sizeof(Parameter2C_Message);
;    Parameter2C.length = temp;
;    Parameter2C.CRC = getMessageCrc(Parameter2C_Message, Parameter2C.length, 0);
; */
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;    
;    WDR();
	wdr
	.dbline 893
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 927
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
;    /*  
;    temp = sizeof(Response2E_Message);
;    Response2E.length = temp;
;    Response2E.CRC = getMessageCrc1(Response2E_Message, Response2E.length, 0);
; */  
; #endif  
;    temp = sizeof(Parameter2F_Message);
	ldi R20,28
	.dbline 928
;    Parameter2F.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2F+1,R3
	sts _Parameter2F,R2
	.dbline 929
;    Parameter2F.CRC = getMessageCrc(Parameter2F_Message, Parameter2F.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2F
	lds R19,_Parameter2F+1
	ldi R16,<_Parameter2F_Message
	ldi R17,>_Parameter2F_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2F+2+1,R11
	sts _Parameter2F+2,R10
	.dbline 931
;   
;    temp = sizeof(Response2F_Message);
	ldi R20,27
	.dbline 932
;    Response2F.length = temp;
	mov R2,R20
	clr R3
	sts _Response2F+1,R3
	sts _Response2F,R2
	.dbline 933
;    Response2F.CRC = getMessageCrc1(Response2F_Message, Response2F.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response2F
	lds R19,_Response2F+1
	ldi R16,<_Response2F_Message
	ldi R17,>_Response2F_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response2F+2+1,R11
	sts _Response2F+2,R10
	.dbline 935
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 936
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 937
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
	.dbline 939
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 940
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 941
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
	.dbline 943
;    
;    WDR();
	wdr
	.dbline 945
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 946
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 947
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
	.dbline 949
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 950
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 951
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
	.dbline 953
;    
;    WDR();
	wdr
	.dbline 955
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,54
	.dbline 956
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 957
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
	.dbline 963
;    
; /*   temp = sizeof(ParameterBoard_Message);
;    ParameterBoard.length = temp;
;    ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
;    */
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 964
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 965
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
	.dbline 967
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 968
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 969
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
	.dbline 971
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,12
	.dbline 972
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 973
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
	.dbline 975
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 976
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 977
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
	.dbline 983
;    
; /*   temp = sizeof(ParamBoardRev_Message);
;    ParamBoardRev.length = temp;
;    ParamBoardRev.CRC = getMessageCrc1(ParamBoardRev_Message, ParamBoardRev.length, 0);
;   	*/
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 984
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 985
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
	.dbline 987
;    
;    temp = sizeof(Parameter210_Message);
	ldi R20,42
	.dbline 988
;    Parameter210.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter210+1,R3
	sts _Parameter210,R2
	.dbline 989
;    Parameter210.CRC = getMessageCrc(Parameter210_Message, Parameter210.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter210
	lds R19,_Parameter210+1
	ldi R16,<_Parameter210_Message
	ldi R17,>_Parameter210_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter210+2+1,R11
	sts _Parameter210+2,R10
	.dbline 991
; 
;    temp = sizeof(Parameter214_Message);
	ldi R20,40
	.dbline 992
;    Parameter214.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter214+1,R3
	sts _Parameter214,R2
	.dbline 993
;    Parameter214.CRC = getMessageCrc(Parameter214_Message, Parameter214.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter214
	lds R19,_Parameter214+1
	ldi R16,<_Parameter214_Message
	ldi R17,>_Parameter214_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter214+2+1,R11
	sts _Parameter214+2,R10
	.dbline 995
; 
;    temp = sizeof(Parameter215_Message);
	ldi R20,31
	.dbline 996
;    Parameter215.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter215+1,R3
	sts _Parameter215,R2
	.dbline 997
;    Parameter215.CRC = getMessageCrc(Parameter215_Message, Parameter215.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter215
	lds R19,_Parameter215+1
	ldi R16,<_Parameter215_Message
	ldi R17,>_Parameter215_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter215+2+1,R11
	sts _Parameter215+2,R10
	.dbline 999
;    
;    temp = sizeof(Parameter216_Message);
	ldi R20,33
	.dbline 1000
;    Parameter216.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter216+1,R3
	sts _Parameter216,R2
	.dbline 1001
;    Parameter216.CRC = getMessageCrc(Parameter216_Message, Parameter216.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter216
	lds R19,_Parameter216+1
	ldi R16,<_Parameter216_Message
	ldi R17,>_Parameter216_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter216+2+1,R11
	sts _Parameter216+2,R10
	.dbline 1003
; ///6
;    temp = sizeof(Parameter61_Message);
	ldi R20,30
	.dbline 1004
;    Parameter61.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter61+1,R3
	sts _Parameter61,R2
	.dbline 1005
;    Parameter61.CRC = getMessageCrc(Parameter61_Message, Parameter61.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter61
	lds R19,_Parameter61+1
	ldi R16,<_Parameter61_Message
	ldi R17,>_Parameter61_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter61+2+1,R11
	sts _Parameter61+2,R10
	.dbline 1007
; 
;    temp = sizeof(Parameter62_Message);
	ldi R20,28
	.dbline 1008
;    Parameter62.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter62+1,R3
	sts _Parameter62,R2
	.dbline 1009
;    Parameter62.CRC = getMessageCrc(Parameter62_Message, Parameter62.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter62
	lds R19,_Parameter62+1
	ldi R16,<_Parameter62_Message
	ldi R17,>_Parameter62_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter62+2+1,R11
	sts _Parameter62+2,R10
	.dbline 1011
; 
;    temp = sizeof(Parameter63_Message);
	ldi R20,30
	.dbline 1012
;    Parameter63.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter63+1,R3
	sts _Parameter63,R2
	.dbline 1013
;    Parameter63.CRC = getMessageCrc(Parameter63_Message, Parameter63.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter63
	lds R19,_Parameter63+1
	ldi R16,<_Parameter63_Message
	ldi R17,>_Parameter63_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter63+2+1,R11
	sts _Parameter63+2,R10
	.dbline 1015
; 
;    temp = sizeof(Parameter64_Message);
	ldi R20,31
	.dbline 1016
;    Parameter64.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter64+1,R3
	sts _Parameter64,R2
	.dbline 1017
;    Parameter64.CRC = getMessageCrc(Parameter64_Message, Parameter64.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter64
	lds R19,_Parameter64+1
	ldi R16,<_Parameter64_Message
	ldi R17,>_Parameter64_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter64+2+1,R11
	sts _Parameter64+2,R10
	.dbline 1019
; 
;    temp = sizeof(Parameter65_Message);
	ldi R20,29
	.dbline 1020
;    Parameter65.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter65+1,R3
	sts _Parameter65,R2
	.dbline 1021
;    Parameter65.CRC = getMessageCrc(Parameter65_Message, Parameter65.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter65
	lds R19,_Parameter65+1
	ldi R16,<_Parameter65_Message
	ldi R17,>_Parameter65_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter65+2+1,R11
	sts _Parameter65+2,R10
	.dbline 1023
; 
;    temp = sizeof(Parameter66_Message);
	ldi R20,32
	.dbline 1024
;    Parameter66.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter66+1,R3
	sts _Parameter66,R2
	.dbline 1025
;    Parameter66.CRC = getMessageCrc(Parameter66_Message, Parameter66.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter66
	lds R19,_Parameter66+1
	ldi R16,<_Parameter66_Message
	ldi R17,>_Parameter66_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter66+2+1,R11
	sts _Parameter66+2,R10
	.dbline 1027
; 
;    temp = sizeof(Parameter67_Message);
	.dbline 1028
;    Parameter67.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter67+1,R3
	sts _Parameter67,R2
	.dbline 1029
;    Parameter67.CRC = getMessageCrc(Parameter67_Message, Parameter67.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter67
	lds R19,_Parameter67+1
	ldi R16,<_Parameter67_Message
	ldi R17,>_Parameter67_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter67+2+1,R11
	sts _Parameter67+2,R10
	.dbline 1031
; 
;    temp = sizeof(Parameter611_Message);
	ldi R20,28
	.dbline 1032
;    Parameter611.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter611+1,R3
	sts _Parameter611,R2
	.dbline 1033
;    Parameter611.CRC = getMessageCrc(Parameter611_Message, Parameter611.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter611
	lds R19,_Parameter611+1
	ldi R16,<_Parameter611_Message
	ldi R17,>_Parameter611_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter611+2+1,R11
	sts _Parameter611+2,R10
	.dbline 1035
; 
;    temp = sizeof(Parameter612_Message);
	ldi R20,45
	.dbline 1036
;    Parameter612.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter612+1,R3
	sts _Parameter612,R2
	.dbline 1037
;    Parameter612.CRC = getMessageCrc(Parameter612_Message, Parameter612.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter612
	lds R19,_Parameter612+1
	ldi R16,<_Parameter612_Message
	ldi R17,>_Parameter612_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter612+2+1,R11
	sts _Parameter612+2,R10
	.dbline 1039
;    
;    temp = sizeof(Parameter613_Message);
	ldi R20,47
	.dbline 1040
;    Parameter613.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter613+1,R3
	sts _Parameter613,R2
	.dbline 1041
;    Parameter613.CRC = getMessageCrc(Parameter613_Message, Parameter613.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter613
	lds R19,_Parameter613+1
	ldi R16,<_Parameter613_Message
	ldi R17,>_Parameter613_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter613+2+1,R11
	sts _Parameter613+2,R10
	.dbline 1043
; ///7
;    temp = sizeof(Parameter711_Message);
	ldi R20,28
	.dbline 1044
;    Parameter711.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter711+1,R3
	sts _Parameter711,R2
	.dbline 1045
;    Parameter711.CRC = getMessageCrc(Parameter711_Message, Parameter711.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter711
	lds R19,_Parameter711+1
	ldi R16,<_Parameter711_Message
	ldi R17,>_Parameter711_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter711+2+1,R11
	sts _Parameter711+2,R10
	.dbline 1047
; 
;    temp = sizeof(Parameter712_Message);
	ldi R20,45
	.dbline 1048
;    Parameter712.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter712+1,R3
	sts _Parameter712,R2
	.dbline 1049
;    Parameter712.CRC = getMessageCrc(Parameter712_Message, Parameter712.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter712
	lds R19,_Parameter712+1
	ldi R16,<_Parameter712_Message
	ldi R17,>_Parameter712_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter712+2+1,R11
	sts _Parameter712+2,R10
	.dbline 1051
;    
;    temp = sizeof(Parameter713_Message);
	ldi R20,47
	.dbline 1052
;    Parameter713.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter713+1,R3
	sts _Parameter713,R2
	.dbline 1053
;    Parameter713.CRC = getMessageCrc(Parameter713_Message, Parameter713.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter713
	lds R19,_Parameter713+1
	ldi R16,<_Parameter713_Message
	ldi R17,>_Parameter713_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter713+2+1,R11
	sts _Parameter713+2,R10
	.dbline 1109
; /*///8   
;    temp = sizeof(Parameter811_Message);
;    Parameter811.length = temp;
;    Parameter811.CRC = getMessageCrc(Parameter811_Message, Parameter811.length, 0);
; 
;    temp = sizeof(Parameter812_Message);
;    Parameter812.length = temp;
;    Parameter812.CRC = getMessageCrc(Parameter812_Message, Parameter812.length, 0);
;    
;    temp = sizeof(Parameter813_Message);
;    Parameter813.length = temp;
;    Parameter813.CRC = getMessageCrc(Parameter813_Message, Parameter813.length, 0);
; ///9
;    temp = sizeof(Parameter911_Message);
;    Parameter911.length = temp;
;    Parameter911.CRC = getMessageCrc(Parameter911_Message, Parameter911.length, 0);
; 
;    temp = sizeof(Parameter912_Message);
;    Parameter912.length = temp;
;    Parameter912.CRC = getMessageCrc(Parameter912_Message, Parameter912.length, 0);
;    
;    temp = sizeof(Parameter913_Message);
;    Parameter913.length = temp;
;    Parameter913.CRC = getMessageCrc(Parameter913_Message, Parameter913.length, 0);
; */
; #ifndef RAW_DATA  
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
;    temp = sizeof(Parameter41_Message);
	ldi R20,24
	.dbline 1110
;    Parameter41.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter41+1,R3
	sts _Parameter41,R2
	.dbline 1111
;    Parameter41.CRC = getMessageCrc(Parameter41_Message, Parameter41.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter41
	lds R19,_Parameter41+1
	ldi R16,<_Parameter41_Message
	ldi R17,>_Parameter41_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter41+2+1,R11
	sts _Parameter41+2,R10
	.dbline 1113
; 
;    temp = sizeof(Parameter42_Message);
	.dbline 1114
;    Parameter42.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter42+1,R3
	sts _Parameter42,R2
	.dbline 1115
;    Parameter42.CRC = getMessageCrc(Parameter42_Message, Parameter42.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter42
	lds R19,_Parameter42+1
	ldi R16,<_Parameter42_Message
	ldi R17,>_Parameter42_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter42+2+1,R11
	sts _Parameter42+2,R10
	.dbline 1117
; 
;    temp = sizeof(Parameter43_Message);
	.dbline 1118
;    Parameter43.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter43+1,R3
	sts _Parameter43,R2
	.dbline 1119
;    Parameter43.CRC = getMessageCrc(Parameter43_Message, Parameter43.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter43
	lds R19,_Parameter43+1
	ldi R16,<_Parameter43_Message
	ldi R17,>_Parameter43_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter43+2+1,R11
	sts _Parameter43+2,R10
	.dbline 1121
; 
;    temp = sizeof(Parameter44_Message);
	.dbline 1122
;    Parameter44.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter44+1,R3
	sts _Parameter44,R2
	.dbline 1123
;    Parameter44.CRC = getMessageCrc(Parameter44_Message, Parameter44.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter44
	lds R19,_Parameter44+1
	ldi R16,<_Parameter44_Message
	ldi R17,>_Parameter44_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter44+2+1,R11
	sts _Parameter44+2,R10
	.dbline 1125
; 
;    temp = sizeof(Parameter45_Message);
	.dbline 1126
;    Parameter45.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter45+1,R3
	sts _Parameter45,R2
	.dbline 1127
;    Parameter45.CRC = getMessageCrc(Parameter45_Message, Parameter45.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter45
	lds R19,_Parameter45+1
	ldi R16,<_Parameter45_Message
	ldi R17,>_Parameter45_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter45+2+1,R11
	sts _Parameter45+2,R10
	.dbline 1129
; 
;    temp = sizeof(Parameter46_Message);
	.dbline 1130
;    Parameter46.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter46+1,R3
	sts _Parameter46,R2
	.dbline 1131
;    Parameter46.CRC = getMessageCrc(Parameter46_Message, Parameter46.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter46
	lds R19,_Parameter46+1
	ldi R16,<_Parameter46_Message
	ldi R17,>_Parameter46_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter46+2+1,R11
	sts _Parameter46+2,R10
	.dbline 1133
; 
;    temp = sizeof(Parameter47_Message);
	.dbline 1134
;    Parameter47.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter47+1,R3
	sts _Parameter47,R2
	.dbline 1135
;    Parameter47.CRC = getMessageCrc(Parameter47_Message, Parameter47.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter47
	lds R19,_Parameter47+1
	ldi R16,<_Parameter47_Message
	ldi R17,>_Parameter47_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter47+2+1,R11
	sts _Parameter47+2,R10
	.dbline 1137
; 
;    temp = sizeof(Response41_Message);
	ldi R20,128
	.dbline 1138
;    Response41.length = temp;
	mov R2,R20
	clr R3
	sts _Response41+1,R3
	sts _Response41,R2
	.dbline 1139
;    Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response41
	lds R19,_Response41+1
	ldi R16,<_Response41_Message
	ldi R17,>_Response41_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response41+2+1,R11
	sts _Response41+2,R10
	.dbline 1141
; 
;    temp = sizeof(Response42_Message);
	.dbline 1142
;    Response42.length = temp;
	mov R2,R20
	clr R3
	sts _Response42+1,R3
	sts _Response42,R2
	.dbline 1143
;    Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response42
	lds R19,_Response42+1
	ldi R16,<_Response42_Message
	ldi R17,>_Response42_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response42+2+1,R11
	sts _Response42+2,R10
	.dbline 1145
; 
;    temp = sizeof(Response43_Message);
	.dbline 1146
;    Response43.length = temp;
	mov R2,R20
	clr R3
	sts _Response43+1,R3
	sts _Response43,R2
	.dbline 1147
;    Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response43
	lds R19,_Response43+1
	ldi R16,<_Response43_Message
	ldi R17,>_Response43_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response43+2+1,R11
	sts _Response43+2,R10
	.dbline 1149
;    
;    temp = sizeof(Response44_Message);
	.dbline 1150
;    Response44.length = temp;
	mov R2,R20
	clr R3
	sts _Response44+1,R3
	sts _Response44,R2
	.dbline 1151
;    Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response44
	lds R19,_Response44+1
	ldi R16,<_Response44_Message
	ldi R17,>_Response44_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response44+2+1,R11
	sts _Response44+2,R10
	.dbline 1153
; 
;    temp = sizeof(Response45_Message);
	.dbline 1154
;    Response45.length = temp;
	mov R2,R20
	clr R3
	sts _Response45+1,R3
	sts _Response45,R2
	.dbline 1155
;    Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response45
	lds R19,_Response45+1
	ldi R16,<_Response45_Message
	ldi R17,>_Response45_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response45+2+1,R11
	sts _Response45+2,R10
	.dbline 1157
; 
;    temp = sizeof(Response46_Message);
	.dbline 1158
;    Response46.length = temp;
	mov R2,R20
	clr R3
	sts _Response46+1,R3
	sts _Response46,R2
	.dbline 1159
;    Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response46
	lds R19,_Response46+1
	ldi R16,<_Response46_Message
	ldi R17,>_Response46_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response46+2+1,R11
	sts _Response46+2,R10
	.dbline 1161
;    
;    temp = sizeof(Response47_Message);
	.dbline 1162
;    Response47.length = temp;
	mov R2,R20
	clr R3
	sts _Response47+1,R3
	sts _Response47,R2
	.dbline 1163
;    Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response47
	lds R19,_Response47+1
	ldi R16,<_Response47_Message
	ldi R17,>_Response47_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response47+2+1,R11
	sts _Response47+2,R10
	.dbline 1167
;    
; #endif
; 
;    temp = sizeof(Parameter51_Message);
	ldi R20,22
	.dbline 1168
;    Parameter51.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter51+1,R3
	sts _Parameter51,R2
	.dbline 1169
;    Parameter51.CRC = getMessageCrc(Parameter51_Message, Parameter51.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter51
	lds R19,_Parameter51+1
	ldi R16,<_Parameter51_Message
	ldi R17,>_Parameter51_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter51+2+1,R11
	sts _Parameter51+2,R10
	.dbline 1171
; 
;    temp = sizeof(Response51_Message);
	ldi R20,13
	.dbline 1172
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 1173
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
	.dbline 1175
; 
;    temp = sizeof(Parameter52_Message);
	ldi R20,19
	.dbline 1176
;    Parameter52.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter52+1,R3
	sts _Parameter52,R2
	.dbline 1177
;    Parameter52.CRC = getMessageCrc(Parameter52_Message, Parameter52.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter52
	lds R19,_Parameter52+1
	ldi R16,<_Parameter52_Message
	ldi R17,>_Parameter52_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter52+2+1,R11
	sts _Parameter52+2,R10
	.dbline 1179
; 
;    temp = sizeof(Response52_Message);
	ldi R20,10
	.dbline 1180
;    Response52.length = temp;
	mov R2,R20
	clr R3
	sts _Response52+1,R3
	sts _Response52,R2
	.dbline 1181
;    Response52.CRC = getMessageCrc(Response52_Message, Response52.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response52
	lds R19,_Response52+1
	ldi R16,<_Response52_Message
	ldi R17,>_Response52_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response52+2+1,R11
	sts _Response52+2,R10
	.dbline 1183
; 
;    temp = sizeof(Parameter53_Message);
	ldi R20,21
	.dbline 1184
;    Parameter53.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter53+1,R3
	sts _Parameter53,R2
	.dbline 1185
;    Parameter53.CRC = getMessageCrc(Parameter53_Message, Parameter53.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter53
	lds R19,_Parameter53+1
	ldi R16,<_Parameter53_Message
	ldi R17,>_Parameter53_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter53+2+1,R11
	sts _Parameter53+2,R10
	.dbline 1187
; 
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 1188
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 1189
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
	.dbline 1191
; 
;    temp = sizeof(Parameter54_Message);
	ldi R20,19
	.dbline 1192
;    Parameter54.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter54+1,R3
	sts _Parameter54,R2
	.dbline 1193
;    Parameter54.CRC = getMessageCrc(Parameter54_Message, Parameter54.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter54
	lds R19,_Parameter54+1
	ldi R16,<_Parameter54_Message
	ldi R17,>_Parameter54_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter54+2+1,R11
	sts _Parameter54+2,R10
	.dbline 1195
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 1196
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 1197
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
	.dbline 1199
; 
;    temp = sizeof(Parameter55_Message);
	ldi R20,19
	.dbline 1200
;    Parameter55.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter55+1,R3
	sts _Parameter55,R2
	.dbline 1201
;    Parameter55.CRC = getMessageCrc(Parameter55_Message, Parameter55.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter55
	lds R19,_Parameter55+1
	ldi R16,<_Parameter55_Message
	ldi R17,>_Parameter55_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter55+2+1,R11
	sts _Parameter55+2,R10
	.dbline 1203
; 
;    temp = sizeof(Response55_Message);
	ldi R20,10
	.dbline 1204
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 1205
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
	.dbline 1207
; 
;    temp = sizeof(Parameter56_Message);
	ldi R20,19
	.dbline 1208
;    Parameter56.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter56+1,R3
	sts _Parameter56,R2
	.dbline 1209
;    Parameter56.CRC = getMessageCrc(Parameter56_Message, Parameter56.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter56
	lds R19,_Parameter56+1
	ldi R16,<_Parameter56_Message
	ldi R17,>_Parameter56_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter56+2+1,R11
	sts _Parameter56+2,R10
	.dbline 1211
; 
;    temp = sizeof(Response56_Message);
	ldi R20,10
	.dbline 1212
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 1213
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
	.dbline 1215
; 
;    temp = sizeof(Parameter57_Message);
	ldi R20,19
	.dbline 1216
;    Parameter57.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter57+1,R3
	sts _Parameter57,R2
	.dbline 1217
;    Parameter57.CRC = getMessageCrc(Parameter57_Message, Parameter57.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter57
	lds R19,_Parameter57+1
	ldi R16,<_Parameter57_Message
	ldi R17,>_Parameter57_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter57+2+1,R11
	sts _Parameter57+2,R10
	.dbline 1219
; 
;    temp = sizeof(Response57_Message);
	ldi R20,10
	.dbline 1220
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 1221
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
L28:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 1226
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 1227
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X62
	xjmp L128
X62:
X17:
	.dbline 1227
	.dbline 1228
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 1229
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L130
X18:
	lds R2,_start_parameter_dump
	tst R2
	brne L130
X19:
	.dbline 1229
	.dbline 1231
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 1232
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1234
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 1235
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1236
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
	.dbline 1238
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
	.dbline 1241
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1242
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1243
; 	   	  }
	xjmp L129
L130:
	.dbline 1244
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X63
	xjmp L133
X63:
X20:
	.dbline 1244
	.dbline 1245
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 1246
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 1248
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1249
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X64
	xjmp L135
X64:
X21:
	.dbline 1249
	.dbline 1250
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1252
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1253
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
	.dbline 1255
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
	.dbline 1256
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
	.dbline 1258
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
	.dbline 1260
; 		 	   // value
; 		 	   if (aes1_alarm == YES){
	lds R24,_aes1_alarm
	cpi R24,1
	breq X65
	xjmp L144
X65:
X22:
	.dbline 1260
	.dbline 1261
; 			   	  if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L146
X23:
	.dbline 1261
	.dbline 1262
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
	.dbline 1263
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY E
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
	.dbline 1264
; 			   	  	 }
	xjmp L136
L146:
	.dbline 1265
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L152
X24:
	.dbline 1265
	.dbline 1266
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
	.dbline 1267
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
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
	.dbline 1268
; 			   	  	   }
	xjmp L136
L152:
	.dbline 1269
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L158
X25:
	.dbline 1269
	.dbline 1270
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
	.dbline 1271
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 1272
; 			   	  	   }
	xjmp L136
L158:
	.dbline 1273
; 			   	  else{
	.dbline 1274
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
	.dbline 1275
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 1276
; 			   	  	   }
	.dbline 1277
; 				  }
	xjmp L136
L144:
	.dbline 1278
; 			   else{
	.dbline 1279
; 			   	  if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L168
X26:
	.dbline 1279
	.dbline 1280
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
	.dbline 1281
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
	.dbline 1282
; 			   	  	 }
	xjmp L136
L168:
	.dbline 1283
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L174
X27:
	.dbline 1283
	.dbline 1284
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
	.dbline 1285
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
	.dbline 1286
; 			   	  	   }
	xjmp L136
L174:
	.dbline 1287
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L180
X28:
	.dbline 1287
	.dbline 1288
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
	.dbline 1289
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
	.dbline 1290
; 			   	  	   }
	xjmp L136
L180:
	.dbline 1291
; 			   	  else{
	.dbline 1292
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
	.dbline 1293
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
	.dbline 1294
; 			   	  	   }
	.dbline 1295
; 			   	  }
	.dbline 1296
; 			   }
	xjmp L136
L135:
	.dbline 1298
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X66
	xjmp L190
X66:
X29:
	.dbline 1298
	.dbline 1299
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1300
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1301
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
	.dbline 1303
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
	.dbline 1304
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
	.dbline 1306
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
	.dbline 1308
; 		 	   // value
; 		 	   if (aes2_alarm == YES){
	lds R24,_aes2_alarm
	cpi R24,1
	breq X67
	xjmp L199
X67:
X30:
	.dbline 1308
	.dbline 1309
; 			   	  if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L201
X31:
	.dbline 1309
	.dbline 1310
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
	.dbline 1311
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY E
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
	.dbline 1312
; 			   	  	 }
	xjmp L191
L201:
	.dbline 1313
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L207
X32:
	.dbline 1313
	.dbline 1314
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
	.dbline 1315
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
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
	.dbline 1316
; 			   	  	   }
	xjmp L191
L207:
	.dbline 1317
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L213
X33:
	.dbline 1317
	.dbline 1318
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
	.dbline 1319
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 1320
; 			   	  	   }
	xjmp L191
L213:
	.dbline 1321
; 			   	  else{
	.dbline 1322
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
	.dbline 1323
; 			   	  	   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 1324
; 			   	  	   }
	.dbline 1325
; 				  }
	xjmp L191
L199:
	.dbline 1326
; 			   else{
	.dbline 1327
; 			   	  if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L223
X34:
	.dbline 1327
	.dbline 1328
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
	.dbline 1329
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
	.dbline 1330
; 			   	  	 }
	xjmp L191
L223:
	.dbline 1331
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L229
X35:
	.dbline 1331
	.dbline 1332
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
	.dbline 1333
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
	.dbline 1334
; 			   	  	   }
	xjmp L191
L229:
	.dbline 1335
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L235
X36:
	.dbline 1335
	.dbline 1336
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
	.dbline 1337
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
	.dbline 1338
; 			   	  	   }
	xjmp L191
L235:
	.dbline 1339
; 			   	  else{
	.dbline 1340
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
	.dbline 1341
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
	.dbline 1342
; 			   	  	   }
	.dbline 1343
; 				  }
	.dbline 1344
; 			   }
	xjmp L191
L190:
	.dbline 1534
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
	breq X68
	xjmp L245
X68:
X37:
	.dbline 1534
	.dbline 1535
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1536
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1537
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
	.dbline 1539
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
	.dbline 1540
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
	.dbline 1542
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
	.dbline 1544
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
	.dbline 1545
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
	.dbline 1546
; 			   }
	xjmp L246
L245:
	.dbline 1547
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X69
	xjmp L258
X69:
X38:
	.dbline 1547
	.dbline 1548
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1549
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1550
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
	.dbline 1552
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
	.dbline 1553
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
	.dbline 1555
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
	.dbline 1557
; 		 	   // value
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L267
X39:
	.dbline 1557
	.dbline 1558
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
	.dbline 1559
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY E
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
	.dbline 1560
; 			   	  }
	xjmp L259
L267:
	.dbline 1561
; 			   else{ 
	.dbline 1562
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
	.dbline 1563
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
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
	.dbline 1564
; 			   	  }
	.dbline 1565
; 			   }
	xjmp L259
L258:
	.dbline 1567
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X70
	xjmp L277
X70:
X40:
	.dbline 1567
	.dbline 1568
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1569
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1570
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
	.dbline 1572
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
	.dbline 1573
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
	.dbline 1575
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
	.dbline 1577
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	breq X71
	xjmp L286
X71:
X41:
	.dbline 1577
	.dbline 1578
; 			   	  if (sdi_alarm == YES){
	lds R24,_sdi_alarm
	cpi R24,1
	brne L288
X42:
	.dbline 1578
	.dbline 1579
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
	.dbline 1580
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
	.dbline 1581
; 				  	 }
	xjmp L278
L288:
	.dbline 1582
; 				  else{
	.dbline 1583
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
	.dbline 1584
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
	.dbline 1585
; 				  	 }
	.dbline 1586
; 			   	  }
	xjmp L278
L286:
	.dbline 1587
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X72
	xjmp L298
X72:
X43:
	.dbline 1587
	.dbline 1588
; 			   	  if (sdi_alarm == NO){
	lds R2,_sdi_alarm
	tst R2
	brne L300
X44:
	.dbline 1588
	.dbline 1589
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
	.dbline 1590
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
	.dbline 1591
; 				  	 }
	xjmp L278
L300:
	.dbline 1592
; 				  else{
	.dbline 1593
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X73
	xjmp L306
X73:
X45:
	.dbline 1593
	.dbline 1594
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L308
X46:
	.dbline 1594
	.dbline 1595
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
	.dbline 1596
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
	.dbline 1597
; 				  	 	}
	xjmp L278
L308:
	.dbline 1598
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L314
X47:
	lds R2,_lock60_5994
	tst R2
	brne L314
X48:
	.dbline 1598
	.dbline 1599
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
	.dbline 1600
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
	.dbline 1601
; 				  	 	  }
	xjmp L278
L314:
	.dbline 1602
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X74
	xjmp L278
X74:
X49:
	lds R24,_lock60_5994
	cpi R24,1
	breq X75
	xjmp L278
X75:
X50:
	.dbline 1602
	.dbline 1603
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
	.dbline 1604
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
	.dbline 1605
; 				  	 	  }
	.dbline 1606
; 			   	  	 }
	xjmp L278
L306:
	.dbline 1607
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X76
	xjmp L326
X76:
X51:
	.dbline 1607
	.dbline 1608
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L328
X52:
	lds R2,_lock60_5994
	tst R2
	brne L328
X53:
	.dbline 1608
	.dbline 1609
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
	.dbline 1610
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
	.dbline 1611
; 				  	 	}
	xjmp L278
L328:
	.dbline 1612
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X77
	xjmp L278
X77:
X54:
	lds R24,_lock60_5994
	cpi R24,1
	breq X78
	xjmp L278
X78:
X55:
	.dbline 1612
	.dbline 1613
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
	.dbline 1614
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
	.dbline 1615
; 				  	 	}
	.dbline 1616
; 			   	  	 }
	xjmp L278
L326:
	.dbline 1617
; 				  else{
	.dbline 1618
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
	.dbline 1619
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
	.dbline 1620
; 				  	 }	
	.dbline 1621
; 				  }
	.dbline 1622
; 				  }
	xjmp L278
L298:
	.dbline 1623
; 			   else{
	.dbline 1624
; 			      if (sdi_alarm == YES){
	lds R24,_sdi_alarm
	cpi R24,1
	brne L344
X56:
	.dbline 1624
	.dbline 1625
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
	.dbline 1626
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
	.dbline 1627
; 				  	 }
	xjmp L278
L344:
	.dbline 1628
; 				  else{
	.dbline 1629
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
	.dbline 1630
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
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
	.dbline 1631
; 				  	 }
	.dbline 1632
; 				  }
	.dbline 1633
; 			   }
	xjmp L278
L277:
	.dbline 1634
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X79
	xjmp L354
X79:
X57:
	.dbline 1634
	.dbline 1635
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1636
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1637
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1638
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
	.dbline 1640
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
	.dbline 1641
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
	.dbline 1643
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
	.dbline 1645
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L363
X58:
	.dbline 1645
	.dbline 1646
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
	.dbline 1647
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
	.dbline 1648
; 			   	 	}
	xjmp L364
L363:
	.dbline 1649
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L369
X59:
	.dbline 1649
	.dbline 1650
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
	.dbline 1651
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
	.dbline 1652
; 			   	 	}
	xjmp L370
L369:
	.dbline 1653
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L375
X60:
	.dbline 1653
	.dbline 1654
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
	.dbline 1655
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
	.dbline 1656
; 			   	 	}
	xjmp L376
L375:
	.dbline 1657
; 				 else{
	.dbline 1658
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
	.dbline 1659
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
	.dbline 1660
; 			   	 	}
L376:
L370:
L364:
	.dbline 1661
; 			     }
L354:
L278:
L259:
L246:
L191:
L136:
	.dbline 1663
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1664
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1666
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
	.dbline 1668
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1669
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1672
; 	   
; 	   		
; 			}
	xjmp L129
L133:
	.dbline 1673
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L129
X61:
	.dbline 1673
	.dbline 1674
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1676
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1677
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1679
; 	   
; 			}
	.dbline 1681
; 	   
; 	}
	xjmp L129
L128:
	.dbline 1682
;  else{
	.dbline 1683
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1684
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1685
; 	 }
L129:
	.dbline -2
L127:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L2717:
	.word `L2708
	.word `L388
	.word `L391
	.word `L398
	.word `L406
	.word `L388
	.word `L672
	.word `L2217
	.word `L388
	.word `L388
	.word `L388
	.word `L388
	.word `L388
	.word `L2622
	.word `L2632
	.word `L2656
	.word `L2682
	.word `L388
	.word `L388
	.word `L2710
	.word `L2712
	.word `L2714
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> R20,R21
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,10
	.dbline -1
	.dbline 1689
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1693
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1694
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X427
	xjmp L388
X427:
X80:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X428
	xjmp L388
X428:
X81:
	ldi R24,<L2717
	ldi R25,>L2717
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
X82:
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbline 1694
L391:
	.dbline 1696
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1697
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1698
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1699
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1702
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
	.dbline 1704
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
	.dbline 1705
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
	.dbline 1708
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L389
L398:
	.dbline 1710
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1712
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
	brne L399
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L399
X84:
	.dbline 1712
	.dbline 1713
; 		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDS_Message
	ldi R19,>_ParamOIDS_Message
	ldi R24,<_ParamOIDS
	ldi R25,>_ParamOIDS
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	sts _frame_count,R16
	.dbline 1714
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1715
; 			}
	xjmp L389
L399:
	.dbline 1716
; 		 else{
	.dbline 1718
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1719
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1721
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
	.dbline 1722
; 		 	 }
	.dbline 1723
; 		 break;
	xjmp L389
L406:
	.dbline 1725
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1726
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
	breq X429
	xjmp L407
X429:
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X430
	xjmp L407
X430:
X86:
	.dbline 1726
	.dbline 1727
; 		 	if (aes1_alarm == YES)
	lds R24,_aes1_alarm
	cpi R24,1
	brne L413
X87:
	.dbline 1728
; 			   frame_count = MultiFrameMessageTransmission(Parameter22A, Parameter22A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22A_Message
	ldi R19,>_Parameter22A_Message
	ldi R24,<_Parameter22A
	ldi R25,>_Parameter22A
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	xjmp L414
L413:
	.dbline 1730
; 		 	else
; 			   frame_count = MultiFrameMessageTransmission(Parameter22B, Parameter22B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22B_Message
	ldi R19,>_Parameter22B_Message
	ldi R24,<_Parameter22B
	ldi R25,>_Parameter22B
	movw R30,R28
	adiw R30,6
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,250  ; offset = 6
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
L414:
	.dbline 1731
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1732
; 		 	}
	xjmp L389
L407:
	.dbline 1733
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
	breq X431
	xjmp L415
X431:
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X432
	xjmp L415
X432:
X89:
	.dbline 1733
	.dbline 1734
; 		 	if (aes2_alarm == YES)
	lds R24,_aes2_alarm
	cpi R24,1
	brne L421
X90:
	.dbline 1735
; 			   frame_count = MultiFrameMessageTransmission(Parameter23A, Parameter23A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23A_Message
	ldi R19,>_Parameter23A_Message
	ldi R24,<_Parameter23A
	ldi R25,>_Parameter23A
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	xjmp L422
L421:
	.dbline 1737
; 		 	else
; 				frame_count = MultiFrameMessageTransmission(Parameter23B, Parameter23B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23B_Message
	ldi R19,>_Parameter23B_Message
	ldi R24,<_Parameter23B
	ldi R25,>_Parameter23B
	movw R30,R28
	adiw R30,6
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,250  ; offset = 6
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
L422:
	.dbline 1738
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1739
; 		 	}
	xjmp L389
L415:
	.dbline 1740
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
	breq X433
	xjmp L423
X433:
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X434
	xjmp L423
X434:
X92:
	.dbline 1740
	.dbline 1741
; 		 	if (sdi_alarm == YES){
	lds R24,_sdi_alarm
	cpi R24,1
	brne L429
X93:
	.dbline 1741
	.dbline 1742
; 			   frame_count = MultiFrameMessageTransmission(Parameter21A, Parameter21A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter21A_Message
	ldi R19,>_Parameter21A_Message
	ldi R24,<_Parameter21A
	ldi R25,>_Parameter21A
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1743
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1744
; 			   }
	xjmp L389
L429:
	.dbline 1745
; 			else{
	.dbline 1746
; 			   frame_count = MultiFrameMessageTransmission(Parameter21B, Parameter21B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter21B_Message
	ldi R19,>_Parameter21B_Message
	ldi R24,<_Parameter21B
	ldi R25,>_Parameter21B
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1747
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1748
; 			   }
	.dbline 1749
; 		 	}
	xjmp L389
L423:
	.dbline 1750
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
	brne L431
X94:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L431
X95:
	.dbline 1750
	.dbline 1751
; 		 	frame_count = MultiFrameMessageTransmission(Parameter24, Parameter24_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter24_Message
	ldi R19,>_Parameter24_Message
	ldi R24,<_Parameter24
	ldi R25,>_Parameter24
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1752
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1753
; 		 	}
	xjmp L389
L431:
	.dbline 1786
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter25, Parameter25_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter26, Parameter26_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter27, Parameter27_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter28, Parameter28_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter29, Parameter29_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2A, Parameter2A_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2B, Parameter2B_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2C, Parameter2C_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}*/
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
	brne L437
X96:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	brne L437
X97:
	.dbline 1786
	.dbline 1787
; 		 	frame_count = MultiFrameMessageTransmission(Parameter210, Parameter210_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter210_Message
	ldi R19,>_Parameter210_Message
	ldi R24,<_Parameter210
	ldi R25,>_Parameter210
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1788
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1789
; 		 	}
	xjmp L389
L437:
	.dbline 1790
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
	brne L443
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L443
X99:
	.dbline 1790
	.dbline 1791
; 		 	frame_count = MultiFrameMessageTransmission(Parameter214, Parameter214_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter214_Message
	ldi R19,>_Parameter214_Message
	ldi R24,<_Parameter214
	ldi R25,>_Parameter214
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1792
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1793
; 		 	}
	xjmp L389
L443:
	.dbline 1795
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
	brne L449
X100:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L449
X101:
	.dbline 1795
	.dbline 1796
; 		 	frame_count = MultiFrameMessageTransmission(Parameter215, Parameter215_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter215_Message
	ldi R19,>_Parameter215_Message
	ldi R24,<_Parameter215
	ldi R25,>_Parameter215
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1797
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1798
; 		 	}
	xjmp L389
L449:
	.dbline 1799
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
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
	brne L455
X102:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L455
X103:
	.dbline 1799
	.dbline 1800
; 		 	frame_count = MultiFrameMessageTransmission(Parameter216, Parameter216_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter216_Message
	ldi R19,>_Parameter216_Message
	ldi R24,<_Parameter216
	ldi R25,>_Parameter216
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1801
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1802
; 		 	}
	xjmp L389
L455:
	.dbline 1804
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
	brne L461
X104:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L461
X105:
	.dbline 1804
	.dbline 1805
; 		 	frame_count = MultiFrameMessageTransmission(Parameter61, Parameter61_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter61_Message
	ldi R19,>_Parameter61_Message
	ldi R24,<_Parameter61
	ldi R25,>_Parameter61
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1806
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1807
; 		 	}
	xjmp L389
L461:
	.dbline 1808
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
	brne L467
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L467
X107:
	.dbline 1808
	.dbline 1809
; 		 	frame_count = MultiFrameMessageTransmission(Parameter62, Parameter62_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter62_Message
	ldi R19,>_Parameter62_Message
	ldi R24,<_Parameter62
	ldi R25,>_Parameter62
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1810
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1811
; 		 	}
	xjmp L389
L467:
	.dbline 1812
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
	brne L473
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L473
X109:
	.dbline 1812
	.dbline 1813
; 		 	frame_count = MultiFrameMessageTransmission(Parameter63, Parameter63_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter63_Message
	ldi R19,>_Parameter63_Message
	ldi R24,<_Parameter63
	ldi R25,>_Parameter63
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1814
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1815
; 		 	}
	xjmp L389
L473:
	.dbline 1816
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
	brne L479
X110:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L479
X111:
	.dbline 1816
	.dbline 1817
; 		 	frame_count = MultiFrameMessageTransmission(Parameter64, Parameter64_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter64_Message
	ldi R19,>_Parameter64_Message
	ldi R24,<_Parameter64
	ldi R25,>_Parameter64
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1818
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1819
; 		 	}
	xjmp L389
L479:
	.dbline 1820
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
	brne L485
X112:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L485
X113:
	.dbline 1820
	.dbline 1821
; 		 	frame_count = MultiFrameMessageTransmission(Parameter65, Parameter65_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter65_Message
	ldi R19,>_Parameter65_Message
	ldi R24,<_Parameter65
	ldi R25,>_Parameter65
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1822
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1823
; 		 	}
	xjmp L389
L485:
	.dbline 1824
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
	brne L491
X114:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L491
X115:
	.dbline 1824
	.dbline 1825
; 		 	frame_count = MultiFrameMessageTransmission(Parameter66, Parameter66_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter66_Message
	ldi R19,>_Parameter66_Message
	ldi R24,<_Parameter66
	ldi R25,>_Parameter66
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1826
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1827
; 		 	}
	xjmp L389
L491:
	.dbline 1828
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
	brne L497
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L497
X117:
	.dbline 1828
	.dbline 1829
; 		 	frame_count = MultiFrameMessageTransmission(Parameter67, Parameter67_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter67_Message
	ldi R19,>_Parameter67_Message
	ldi R24,<_Parameter67
	ldi R25,>_Parameter67
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1830
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1831
; 		 	}
	xjmp L389
L497:
	.dbline 1832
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
	brne L503
X118:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L503
X119:
	.dbline 1832
	.dbline 1833
; 		 	frame_count = MultiFrameMessageTransmission(Parameter611, Parameter611_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter611_Message
	ldi R19,>_Parameter611_Message
	ldi R24,<_Parameter611
	ldi R25,>_Parameter611
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1834
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1835
; 		 	}
	xjmp L389
L503:
	.dbline 1836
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
	brne L509
X120:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L509
X121:
	.dbline 1836
	.dbline 1837
; 		 	frame_count = MultiFrameMessageTransmission(Parameter612, Parameter612_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter612_Message
	ldi R19,>_Parameter612_Message
	ldi R24,<_Parameter612
	ldi R25,>_Parameter612
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1838
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1839
; 		 	}
	xjmp L389
L509:
	.dbline 1840
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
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
	brne L515
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L515
X123:
	.dbline 1840
	.dbline 1841
; 		 	frame_count = MultiFrameMessageTransmission(Parameter613, Parameter613_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter613_Message
	ldi R19,>_Parameter613_Message
	ldi R24,<_Parameter613
	ldi R25,>_Parameter613
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1842
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1843
; 		 	}
	xjmp L389
L515:
	.dbline 1845
; ///7			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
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
	brne L521
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L521
X125:
	.dbline 1845
	.dbline 1846
; 		 	frame_count = MultiFrameMessageTransmission(Parameter711, Parameter711_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter711_Message
	ldi R19,>_Parameter711_Message
	ldi R24,<_Parameter711
	ldi R25,>_Parameter711
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1847
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1848
; 		 	}
	xjmp L389
L521:
	.dbline 1849
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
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
	brne L527
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L527
X127:
	.dbline 1849
	.dbline 1850
; 		 	frame_count = MultiFrameMessageTransmission(Parameter712, Parameter712_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter712_Message
	ldi R19,>_Parameter712_Message
	ldi R24,<_Parameter712
	ldi R25,>_Parameter712
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1851
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1852
; 		 	}
	xjmp L389
L527:
	.dbline 1853
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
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
	brne L533
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L533
X129:
	.dbline 1853
	.dbline 1854
; 		 	frame_count = MultiFrameMessageTransmission(Parameter713, Parameter713_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter713_Message
	ldi R19,>_Parameter713_Message
	ldi R24,<_Parameter713
	ldi R25,>_Parameter713
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1855
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1856
; 		 	}
	xjmp L389
L533:
	.dbline 1883
; /*///8			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter811, Parameter811_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter812, Parameter812_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter813, Parameter813_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; ///9			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter911, Parameter911_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter912, Parameter912_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter913, Parameter913_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}*/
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
	brne L539
X130:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L539
X131:
	.dbline 1883
	.dbline 1884
; 		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterProduct_Message
	ldi R19,>_ParameterProduct_Message
	ldi R24,<_ParameterProduct
	ldi R25,>_ParameterProduct
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1885
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1886
; 		 	}
	xjmp L389
L539:
	.dbline 1887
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
	brne L545
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L545
X133:
	.dbline 1887
	.dbline 1888
; 		 	frame_count = MultiFrameMessageTransmission(ParameterName, ParameterName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterName_Message
	ldi R19,>_ParameterName_Message
	ldi R24,<_ParameterName
	ldi R25,>_ParameterName
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1889
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1890
; 		 	}
	xjmp L389
L545:
	.dbline 1891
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
	brne L551
X134:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L551
X135:
	.dbline 1891
	.dbline 1892
; 		 	frame_count = MultiFrameMessageTransmission(ParameterManu, ParameterManu_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterManu_Message
	ldi R19,>_ParameterManu_Message
	ldi R24,<_ParameterManu
	ldi R25,>_ParameterManu
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1893
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1894
; 		 	}
	xjmp L389
L551:
	.dbline 1895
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
	brne L557
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L557
X137:
	.dbline 1895
	.dbline 1896
; 		 	frame_count = MultiFrameMessageTransmission(ParameterWebsite, ParameterWebsite_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterWebsite_Message
	ldi R19,>_ParameterWebsite_Message
	ldi R24,<_ParameterWebsite
	ldi R25,>_ParameterWebsite
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1897
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1898
; 		 	}
	xjmp L389
L557:
	.dbline 1903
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
	brne L563
X138:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L563
X139:
	.dbline 1903
	.dbline 1904
; 		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterSoftware_Message
	ldi R19,>_ParameterSoftware_Message
	ldi R24,<_ParameterSoftware
	ldi R25,>_ParameterSoftware
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1905
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1906
; 		 	}
	xjmp L389
L563:
	.dbline 1907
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
	brne L569
X140:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L569
X141:
	.dbline 1907
	.dbline 1908
; 		 	frame_count = MultiFrameMessageTransmission1(Parameter2D, Parameter2D_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2D_Message
	ldi R19,>_Parameter2D_Message
	ldi R24,<_Parameter2D
	ldi R25,>_Parameter2D
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1909
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1910
; 		 	}
	xjmp L389
L569:
	.dbline 1911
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
	brne L575
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L575
X143:
	.dbline 1911
	.dbline 1912
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2E, Parameter2E_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2E_Message
	ldi R19,>_Parameter2E_Message
	ldi R24,<_Parameter2E
	ldi R25,>_Parameter2E
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1913
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1914
; 		 	}
	xjmp L389
L575:
	.dbline 1962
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
	brne L581
X144:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L581
X145:
	.dbline 1962
	.dbline 1963
; 		 	frame_count = MultiFrameMessageTransmission(Parameter41, Parameter41_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter41_Message
	ldi R19,>_Parameter41_Message
	ldi R24,<_Parameter41
	ldi R25,>_Parameter41
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1964
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1965
; 		 	}
	xjmp L389
L581:
	.dbline 1966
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
	brne L587
X146:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L587
X147:
	.dbline 1966
	.dbline 1967
; 		 	frame_count = MultiFrameMessageTransmission(Parameter42, Parameter42_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter42_Message
	ldi R19,>_Parameter42_Message
	ldi R24,<_Parameter42
	ldi R25,>_Parameter42
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1968
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1969
; 		 	}
	xjmp L389
L587:
	.dbline 1970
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
	brne L593
X148:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L593
X149:
	.dbline 1970
	.dbline 1971
; 		 	frame_count = MultiFrameMessageTransmission(Parameter43, Parameter43_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter43_Message
	ldi R19,>_Parameter43_Message
	ldi R24,<_Parameter43
	ldi R25,>_Parameter43
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1972
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1973
; 		 	}
	xjmp L389
L593:
	.dbline 1974
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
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
	brne L599
X150:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L599
X151:
	.dbline 1974
	.dbline 1975
; 		 	frame_count = MultiFrameMessageTransmission(Parameter44, Parameter44_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter44_Message
	ldi R19,>_Parameter44_Message
	ldi R24,<_Parameter44
	ldi R25,>_Parameter44
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1976
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1977
; 		 	}
	xjmp L389
L599:
	.dbline 1978
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	brne L605
X152:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L605
X153:
	.dbline 1978
	.dbline 1979
; 		 	frame_count = MultiFrameMessageTransmission(Parameter45, Parameter45_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter45_Message
	ldi R19,>_Parameter45_Message
	ldi R24,<_Parameter45
	ldi R25,>_Parameter45
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1980
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1981
; 		 	}
	xjmp L389
L605:
	.dbline 1982
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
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
	brne L611
X154:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L611
X155:
	.dbline 1982
	.dbline 1983
; 		 	frame_count = MultiFrameMessageTransmission(Parameter46, Parameter46_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter46_Message
	ldi R19,>_Parameter46_Message
	ldi R24,<_Parameter46
	ldi R25,>_Parameter46
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1984
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1985
; 		 	}
	xjmp L389
L611:
	.dbline 1986
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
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
	brne L617
X156:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L617
X157:
	.dbline 1986
	.dbline 1987
; 		 	frame_count = MultiFrameMessageTransmission(Parameter47, Parameter47_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter47_Message
	ldi R19,>_Parameter47_Message
	ldi R24,<_Parameter47
	ldi R25,>_Parameter47
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1988
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1989
; 		 	}
	xjmp L389
L617:
	.dbline 1992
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
	brne L623
X158:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L623
X159:
	.dbline 1992
	.dbline 1993
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2F, Parameter2F_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2F_Message
	ldi R19,>_Parameter2F_Message
	ldi R24,<_Parameter2F
	ldi R25,>_Parameter2F
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1994
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1995
; 		 	}
	xjmp L389
L623:
	.dbline 1996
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
	brne L629
X160:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L629
X161:
	.dbline 1996
	.dbline 1997
; 		 	frame_count = MultiFrameMessageTransmission(Parameter51, Parameter51_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter51_Message
	ldi R19,>_Parameter51_Message
	ldi R24,<_Parameter51
	ldi R25,>_Parameter51
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1998
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1999
; 		 	}
	xjmp L389
L629:
	.dbline 2000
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
	brne L635
X162:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L635
X163:
	.dbline 2000
	.dbline 2001
; 		 	frame_count = MultiFrameMessageTransmission(Parameter52, Parameter52_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter52_Message
	ldi R19,>_Parameter52_Message
	ldi R24,<_Parameter52
	ldi R25,>_Parameter52
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2002
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2003
; 		 	}
	xjmp L389
L635:
	.dbline 2004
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
	brne L641
X164:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L641
X165:
	.dbline 2004
	.dbline 2005
; 		 	frame_count = MultiFrameMessageTransmission(Parameter53, Parameter53_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter53_Message
	ldi R19,>_Parameter53_Message
	ldi R24,<_Parameter53
	ldi R25,>_Parameter53
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2006
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2007
; 		 	}
	xjmp L389
L641:
	.dbline 2008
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
	brne L647
X166:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L647
X167:
	.dbline 2008
	.dbline 2009
; 		 	frame_count = MultiFrameMessageTransmission(Parameter54, Parameter54_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter54_Message
	ldi R19,>_Parameter54_Message
	ldi R24,<_Parameter54
	ldi R25,>_Parameter54
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2010
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2011
; 		 	}
	xjmp L389
L647:
	.dbline 2012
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
	brne L653
X168:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L653
X169:
	.dbline 2012
	.dbline 2013
; 		 	frame_count = MultiFrameMessageTransmission(Parameter55, Parameter55_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter55_Message
	ldi R19,>_Parameter55_Message
	ldi R24,<_Parameter55
	ldi R25,>_Parameter55
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2014
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2015
; 		 	}
	xjmp L389
L653:
	.dbline 2016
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
	brne L659
X170:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L659
X171:
	.dbline 2016
	.dbline 2017
; 		 	frame_count = MultiFrameMessageTransmission(Parameter56, Parameter56_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter56_Message
	ldi R19,>_Parameter56_Message
	ldi R24,<_Parameter56
	ldi R25,>_Parameter56
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2018
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2019
; 		 	}
	xjmp L389
L659:
	.dbline 2020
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
	brne L665
X172:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L665
X173:
	.dbline 2020
	.dbline 2021
; 		 	frame_count = MultiFrameMessageTransmission(Parameter57, Parameter57_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter57_Message
	ldi R19,>_Parameter57_Message
	ldi R24,<_Parameter57
	ldi R25,>_Parameter57
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2022
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2023
; 		 	}
	xjmp L389
L665:
	.dbline 2025
;   
; 		 else{
	.dbline 2027
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2028
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2030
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
	.dbline 2031
; 		 	 }
	.dbline 2032
; 		 break;
	xjmp L389
L672:
	.dbline 2034
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2035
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
	breq X435
	xjmp L673
X435:
X174:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X436
	xjmp L673
X436:
X175:
	.dbline 2035
	.dbline 2036
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2037
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2038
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
	.dbline 2040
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
	.dbline 2041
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
	.dbline 2043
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
	.dbline 2045
; 		 	// value
; 		 	if (aes1_alarm == YES){
	lds R24,_aes1_alarm
	cpi R24,1
	breq X437
	xjmp L690
X437:
X176:
	.dbline 2045
	.dbline 2046
; 			   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L692
X177:
	.dbline 2046
	.dbline 2047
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
	.dbline 2048
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY E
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
	.dbline 2049
; 			   	  }
	xjmp L389
L692:
	.dbline 2050
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L698
X178:
	.dbline 2050
	.dbline 2051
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
	.dbline 2052
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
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
	.dbline 2053
; 			   		}
	xjmp L389
L698:
	.dbline 2054
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L704
X179:
	.dbline 2054
	.dbline 2055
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
	.dbline 2056
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 2057
; 			   		}
	xjmp L389
L704:
	.dbline 2058
; 			   else{
	.dbline 2059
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
	.dbline 2060
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 2061
; 			   		}
	.dbline 2062
; 			   }
	xjmp L389
L690:
	.dbline 2063
; 			else{
	.dbline 2064
; 			   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L714
X180:
	.dbline 2064
	.dbline 2065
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
	.dbline 2066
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
	.dbline 2067
; 			   	  }
	xjmp L389
L714:
	.dbline 2068
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L720
X181:
	.dbline 2068
	.dbline 2069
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
	.dbline 2070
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
	.dbline 2071
; 			   		}
	xjmp L389
L720:
	.dbline 2072
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L726
X182:
	.dbline 2072
	.dbline 2073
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
	.dbline 2074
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
	.dbline 2075
; 			   		}
	xjmp L389
L726:
	.dbline 2076
; 			   else{
	.dbline 2077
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
	.dbline 2078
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
	.dbline 2079
; 			   		}
	.dbline 2080
; 			   }
	.dbline 2081
; 			}
	xjmp L389
L673:
	.dbline 2082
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
	breq X438
	xjmp L736
X438:
X183:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X439
	xjmp L736
X439:
X184:
	.dbline 2082
	.dbline 2083
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2084
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2085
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
	.dbline 2087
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
	.dbline 2088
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
	.dbline 2090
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
	.dbline 2092
; 		 	// value
; 		 	if (aes2_alarm == YES){
	lds R24,_aes2_alarm
	cpi R24,1
	breq X440
	xjmp L753
X440:
X185:
	.dbline 2092
	.dbline 2093
; 			   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L755
X186:
	.dbline 2093
	.dbline 2094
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
	.dbline 2095
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // DOLBY E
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
	.dbline 2096
; 			   	  }
	xjmp L389
L755:
	.dbline 2097
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L761
X187:
	.dbline 2097
	.dbline 2098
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
	.dbline 2099
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // DOLBY AC3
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
	.dbline 2100
; 			   		}
	xjmp L389
L761:
	.dbline 2101
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L767
X188:
	.dbline 2101
	.dbline 2102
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
	.dbline 2103
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // LOCKED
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
	.dbline 2104
; 			   		}
	xjmp L389
L767:
	.dbline 2105
; 			   else{
	.dbline 2106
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
	.dbline 2107
; 			   		MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // NO LOCK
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
	.dbline 2108
; 			   		}
	.dbline 2109
; 			   }
	xjmp L389
L753:
	.dbline 2110
; 			else{
	.dbline 2111
; 			   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L777
X189:
	.dbline 2111
	.dbline 2112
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
	.dbline 2113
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
	.dbline 2114
; 			   	  }
	xjmp L389
L777:
	.dbline 2115
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L783
X190:
	.dbline 2115
	.dbline 2116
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
	.dbline 2117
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
	.dbline 2118
; 			   		}
	xjmp L389
L783:
	.dbline 2119
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L789
X191:
	.dbline 2119
	.dbline 2120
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
	.dbline 2121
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
	.dbline 2122
; 			   		}
	xjmp L389
L789:
	.dbline 2123
; 			   else{
	.dbline 2124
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
	.dbline 2125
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
	.dbline 2126
; 			   		}
	.dbline 2127
; 			   }
	.dbline 2128
; 			}
	xjmp L389
L736:
	.dbline 2129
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
	breq X441
	xjmp L799
X441:
X192:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X442
	xjmp L799
X442:
X193:
	.dbline 2129
	.dbline 2130
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2131
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2132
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
	.dbline 2134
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
	.dbline 2135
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
	.dbline 2137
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
	.dbline 2139
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L816
X194:
	.dbline 2139
	.dbline 2140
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
	.dbline 2141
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
	.dbline 2142
; 			   }
	xjmp L389
L816:
	.dbline 2143
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L822
X195:
	.dbline 2143
	.dbline 2144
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
	.dbline 2145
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
	.dbline 2146
; 			   }
	xjmp L389
L822:
	.dbline 2147
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L828
X196:
	.dbline 2147
	.dbline 2148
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
	.dbline 2149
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
	.dbline 2150
; 			   }
	xjmp L389
L828:
	.dbline 2151
; 			else{
	.dbline 2152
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
	.dbline 2153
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
	.dbline 2154
; 			   }
	.dbline 2159
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L389
L799:
	.dbline 2160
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
	breq X443
	xjmp L838
X443:
X197:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X444
	xjmp L838
X444:
X198:
	.dbline 2160
	.dbline 2161
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2162
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2163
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
	.dbline 2165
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
	.dbline 2166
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
	.dbline 2168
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
	.dbline 2170
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L855
X199:
	.dbline 2170
	.dbline 2171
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
	.dbline 2172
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
	.dbline 2173
; 			   }
	xjmp L389
L855:
	.dbline 2174
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L861
X200:
	.dbline 2174
	.dbline 2175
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
	.dbline 2176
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
	.dbline 2177
; 			   }
	xjmp L389
L861:
	.dbline 2178
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L867
X201:
	.dbline 2178
	.dbline 2179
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
	.dbline 2180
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
	.dbline 2181
; 			   }
	xjmp L389
L867:
	.dbline 2182
; 			else{
	.dbline 2183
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
	.dbline 2184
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
	.dbline 2185
; 			   }
	.dbline 2186
; 			}
	xjmp L389
L838:
	.dbline 2188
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
	breq X445
	xjmp L877
X445:
X202:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X446
	xjmp L877
X446:
X203:
	.dbline 2188
	.dbline 2189
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2190
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2191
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
	.dbline 2193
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
	.dbline 2194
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
	.dbline 2196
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
	.dbline 2198
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	breq X447
	xjmp L894
X447:
X204:
	.dbline 2198
	.dbline 2199
; 			   	  if (sdi_alarm == YES){
	lds R24,_sdi_alarm
	cpi R24,1
	brne L896
X205:
	.dbline 2199
	.dbline 2200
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
	.dbline 2201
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
	.dbline 2202
; 				  	 }
	xjmp L389
L896:
	.dbline 2203
; 				  else{
	.dbline 2204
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
	.dbline 2205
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
	.dbline 2206
; 				  	 }
	.dbline 2207
; 			   	  }
	xjmp L389
L894:
	.dbline 2208
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X448
	xjmp L906
X448:
X206:
	.dbline 2208
	.dbline 2209
; 			   	  if (sdi_alarm == NO){
	lds R2,_sdi_alarm
	tst R2
	brne L908
X207:
	.dbline 2209
	.dbline 2210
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
	.dbline 2211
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
	.dbline 2212
; 				  	 }
	xjmp L389
L908:
	.dbline 2213
; 				  else{
	.dbline 2214
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X449
	xjmp L914
X449:
X208:
	.dbline 2214
	.dbline 2215
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L916
X209:
	.dbline 2215
	.dbline 2216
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
	.dbline 2217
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
	.dbline 2218
; 				  	 	}
	xjmp L389
L916:
	.dbline 2219
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L922
X210:
	lds R2,_lock60_5994
	tst R2
	brne L922
X211:
	.dbline 2219
	.dbline 2220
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
	.dbline 2221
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
	.dbline 2222
; 				  	 	  }
	xjmp L389
L922:
	.dbline 2223
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X450
	xjmp L389
X450:
X212:
	lds R24,_lock60_5994
	cpi R24,1
	breq X451
	xjmp L389
X451:
X213:
	.dbline 2223
	.dbline 2224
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
	.dbline 2225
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
	.dbline 2226
; 				  	 	  }
	.dbline 2227
; 			   	  	 }
	xjmp L389
L914:
	.dbline 2228
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X452
	xjmp L934
X452:
X214:
	.dbline 2228
	.dbline 2229
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L936
X215:
	lds R2,_lock60_5994
	tst R2
	brne L936
X216:
	.dbline 2229
	.dbline 2230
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
	.dbline 2231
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
	.dbline 2232
; 				  	 	}
	xjmp L389
L936:
	.dbline 2233
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X453
	xjmp L389
X453:
X217:
	lds R24,_lock60_5994
	cpi R24,1
	breq X454
	xjmp L389
X454:
X218:
	.dbline 2233
	.dbline 2234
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
	.dbline 2235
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
	.dbline 2236
; 				  	 	}
	.dbline 2237
; 			   	  	 }
	xjmp L389
L934:
	.dbline 2238
; 				  else{
	.dbline 2239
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
	.dbline 2240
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
	.dbline 2241
; 				  	 }	
	.dbline 2242
; 				  }
	.dbline 2243
; 				  }
	xjmp L389
L906:
	.dbline 2244
; 			   else{
	.dbline 2245
; 			      if (sdi_alarm == YES){
	lds R24,_sdi_alarm
	cpi R24,1
	brne L952
X219:
	.dbline 2245
	.dbline 2246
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
	.dbline 2247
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
	.dbline 2248
; 				  	 }
	xjmp L389
L952:
	.dbline 2249
; 				  else{
	.dbline 2250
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
	.dbline 2251
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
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
	.dbline 2252
; 				  	 }
	.dbline 2253
; 				  }
	.dbline 2254
; 			   }
	xjmp L389
L877:
	.dbline 2256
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
	breq X455
	xjmp L962
X455:
X220:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X456
	xjmp L962
X456:
X221:
	.dbline 2256
	.dbline 2257
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2258
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2259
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
	.dbline 2261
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
	.dbline 2262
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
	.dbline 2264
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
	.dbline 2266
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L979
X222:
	.dbline 2266
	.dbline 2267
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
	.dbline 2268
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
	.dbline 2269
; 			   }
	xjmp L389
L979:
	.dbline 2270
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L985
X223:
	.dbline 2270
	.dbline 2271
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
	.dbline 2272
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
	.dbline 2273
; 			   }
	xjmp L389
L985:
	.dbline 2274
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L991
X224:
	.dbline 2274
	.dbline 2275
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
	.dbline 2276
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
	.dbline 2277
; 			   }
	xjmp L389
L991:
	.dbline 2278
; 			else{
	.dbline 2279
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
	.dbline 2280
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
	.dbline 2281
; 			   }
	.dbline 2282
; 			}
	xjmp L389
L962:
	.dbline 2284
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
	breq X457
	xjmp L1001
X457:
X225:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X458
	xjmp L1001
X458:
X226:
	.dbline 2284
	.dbline 2285
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2286
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2287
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
	.dbline 2289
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
	.dbline 2290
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
	.dbline 2292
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
	.dbline 2294
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L1018
X227:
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
	.dbline 2297
; 			   }
	xjmp L389
L1018:
	.dbline 2298
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L1024
X228:
	.dbline 2298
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
	.dbline 2301
; 			   }
	xjmp L389
L1024:
	.dbline 2302
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L1030
X229:
	.dbline 2302
	.dbline 2303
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
	.dbline 2304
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
	.dbline 2305
; 			   }
	xjmp L389
L1030:
	.dbline 2306
; 			else{
	.dbline 2307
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
	.dbline 2308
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
	.dbline 2309
; 			   }
	.dbline 2310
; 			}
	xjmp L389
L1001:
	.dbline 2311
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
	breq X459
	xjmp L1040
X459:
X230:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X460
	xjmp L1040
X460:
X231:
	.dbline 2311
	.dbline 2312
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2313
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2314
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
	.dbline 2316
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
	.dbline 2317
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
	.dbline 2319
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
	.dbline 2321
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L1057
X232:
	.dbline 2321
	.dbline 2322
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
	.dbline 2323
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
	.dbline 2324
; 			   }
	xjmp L389
L1057:
	.dbline 2325
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L1063
X233:
	.dbline 2325
	.dbline 2326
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
	.dbline 2327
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
	.dbline 2328
; 			   }
	xjmp L389
L1063:
	.dbline 2329
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L1069
X234:
	.dbline 2329
	.dbline 2330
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
	.dbline 2331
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
	.dbline 2332
; 			   }
	xjmp L389
L1069:
	.dbline 2333
; 			else{
	.dbline 2334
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
	.dbline 2335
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
	.dbline 2336
; 			   }
	.dbline 2337
; 			}
	xjmp L389
L1040:
	.dbline 2338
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
	breq X461
	xjmp L1079
X461:
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X462
	xjmp L1079
X462:
X236:
	.dbline 2338
	.dbline 2339
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2340
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2341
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
	.dbline 2343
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
	.dbline 2344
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
	.dbline 2346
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
	.dbline 2348
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L1096
X237:
	.dbline 2348
	.dbline 2349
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
	.dbline 2350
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
	.dbline 2351
; 			   }
	xjmp L389
L1096:
	.dbline 2352
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L1102
X238:
	.dbline 2352
	.dbline 2353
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
	.dbline 2354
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
	.dbline 2355
; 			   }
	xjmp L389
L1102:
	.dbline 2356
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L1108
X239:
	.dbline 2356
	.dbline 2357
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
	.dbline 2358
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
	.dbline 2359
; 			   }
	xjmp L389
L1108:
	.dbline 2360
; 			else{
	.dbline 2361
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
	.dbline 2362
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
	.dbline 2363
; 			   }
	.dbline 2364
; 			}
	xjmp L389
L1079:
	.dbline 2366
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
	breq X463
	xjmp L1118
X463:
X240:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X464
	xjmp L1118
X464:
X241:
	.dbline 2366
	.dbline 2367
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2368
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2369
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
	.dbline 2371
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
	.dbline 2372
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
	.dbline 2374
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
	.dbline 2376
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L1135
X242:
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
	.dbline 2379
; 			   }
	xjmp L389
L1135:
	.dbline 2380
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L1141
X243:
	.dbline 2380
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
	.dbline 2383
; 			   }
	xjmp L389
L1141:
	.dbline 2384
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L1147
X244:
	.dbline 2384
	.dbline 2385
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
	.dbline 2386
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
	.dbline 2387
; 			   }
	xjmp L389
L1147:
	.dbline 2388
; 			else{
	.dbline 2389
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
	.dbline 2390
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
	.dbline 2391
; 			   }
	.dbline 2392
; 			}
	xjmp L389
L1118:
	.dbline 2393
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
	breq X465
	xjmp L1157
X465:
X245:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X466
	xjmp L1157
X466:
X246:
	.dbline 2393
	.dbline 2394
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2395
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2396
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
	.dbline 2398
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
	.dbline 2399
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
	.dbline 2401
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
	.dbline 2403
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1174
X247:
	.dbline 2403
	.dbline 2404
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
	.dbline 2405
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
	.dbline 2406
; 			   }
	xjmp L389
L1174:
	.dbline 2407
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1180
X248:
	.dbline 2407
	.dbline 2408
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
	.dbline 2409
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
	.dbline 2410
; 			   }
	xjmp L389
L1180:
	.dbline 2411
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1186
X249:
	.dbline 2411
	.dbline 2412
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
	.dbline 2413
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
	.dbline 2414
; 			   }
	xjmp L389
L1186:
	.dbline 2415
; 			else{
	.dbline 2416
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
	.dbline 2417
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
	.dbline 2418
; 			   }
	.dbline 2419
; 			}
	xjmp L389
L1157:
	.dbline 2421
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
	breq X467
	xjmp L1196
X467:
X250:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X468
	xjmp L1196
X468:
X251:
	.dbline 2421
	.dbline 2422
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2423
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2424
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
	.dbline 2426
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
	.dbline 2427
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
	.dbline 2429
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
	.dbline 2431
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1213
X252:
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
	.dbline 2434
; 			   }
	xjmp L389
L1213:
	.dbline 2435
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1219
X253:
	.dbline 2435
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
	.dbline 2438
; 			   }
	xjmp L389
L1219:
	.dbline 2439
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1225
X254:
	.dbline 2439
	.dbline 2440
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
	.dbline 2441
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
	.dbline 2442
; 			   }
	xjmp L389
L1225:
	.dbline 2443
; 			else{
	.dbline 2444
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
	.dbline 2445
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
	.dbline 2446
; 			   }
	.dbline 2447
; 			}
	xjmp L389
L1196:
	.dbline 2448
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
	breq X469
	xjmp L1235
X469:
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X470
	xjmp L1235
X470:
X256:
	.dbline 2448
	.dbline 2449
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2450
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2451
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
	.dbline 2453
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
	.dbline 2454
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
	.dbline 2456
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
	.dbline 2458
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1252
X257:
	.dbline 2458
	.dbline 2459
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
	.dbline 2460
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // DOLBY E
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
	.dbline 2461
; 			   }
	xjmp L389
L1252:
	.dbline 2462
; 			else{ 
	.dbline 2463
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
	.dbline 2464
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // DOLBY AC3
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
	.dbline 2465
; 			   }
	.dbline 2466
; 			}
	xjmp L389
L1235:
	.dbline 2468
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
	breq X471
	xjmp L1262
X471:
X258:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X472
	xjmp L1262
X472:
X259:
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
	.dbline 2479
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
	.dbline 2480
; 			}
	xjmp L389
L1262:
	.dbline 2481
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
	brne L1283
X260:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1283
X261:
	.dbline 2481
	.dbline 2482
; 		 	frame_count = MultiFrameMessageTransmission1(Response2F, Response2F_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response2F_Message
	ldi R19,>_Response2F_Message
	ldi R24,<_Response2F
	ldi R25,>_Response2F
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2483
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2484
; 			}
	xjmp L389
L1283:
	.dbline 2486
; #ifdef RAW_DATA	 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X473
	xjmp L1289
X473:
X262:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1289
X263:
	.dbline 2486
	.dbline 2487
; 		 	raw_data_tx = YES;
	ldi R24,1
	sts _raw_data_tx,R24
	.dbline 2489
; 			//if (frame_count == 0){
; 			   temp = sizeof(Response41_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2490
;    			   Response41.length = temp;
	sts _Response41+1,R21
	sts _Response41,R20
	.dbline 2491
;    			   Response41.CRC = getMessageCrc1(Response41_Message, Response41.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response41_Message
	ldi R17,>_Response41_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response41+2+1,R13
	sts _Response41+2,R12
	.dbline 2494
; 			   //}
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response41, Response41_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response41_Message
	ldi R19,>_Response41_Message
	ldi R24,<_Response41
	ldi R25,>_Response41
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2495
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2496
; 			}
	xjmp L389
L1289:
	.dbline 2497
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
	breq X474
	xjmp L1296
X474:
X264:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1296
X265:
	.dbline 2497
	.dbline 2499
; 		 	//if (frame_count == 0){
; 			   temp = sizeof(Response42_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2500
;    			   Response42.length = temp;
	sts _Response42+1,R21
	sts _Response42,R20
	.dbline 2501
;    			   Response42.CRC = getMessageCrc1(Response42_Message, Response42.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response42_Message
	ldi R17,>_Response42_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response42+2+1,R13
	sts _Response42+2,R12
	.dbline 2504
; 			  // }
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response42, Response42_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response42_Message
	ldi R19,>_Response42_Message
	ldi R24,<_Response42
	ldi R25,>_Response42
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2505
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2506
; 			}
	xjmp L389
L1296:
	.dbline 2507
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
	breq X475
	xjmp L1303
X475:
X266:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1303
X267:
	.dbline 2507
	.dbline 2509
; 		 	//if (frame_count == 0){
; 			   temp = sizeof(Response43_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2510
;    			   Response43.length = temp;
	sts _Response43+1,R21
	sts _Response43,R20
	.dbline 2511
;    			   Response43.CRC = getMessageCrc1(Response43_Message, Response43.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response43_Message
	ldi R17,>_Response43_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response43+2+1,R13
	sts _Response43+2,R12
	.dbline 2513
; 			  // }
; 			frame_count = MultiFrameMessageTransmission1(Response43, Response43_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response43_Message
	ldi R19,>_Response43_Message
	ldi R24,<_Response43
	ldi R25,>_Response43
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2514
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2515
; 			}
	xjmp L389
L1303:
	.dbline 2516
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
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
	breq X476
	xjmp L1310
X476:
X268:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1310
X269:
	.dbline 2516
	.dbline 2517
; 		 	temp = sizeof(Response44_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2518
;    			Response44.length = temp;
	sts _Response44+1,R21
	sts _Response44,R20
	.dbline 2519
;    			Response44.CRC = getMessageCrc1(Response44_Message, Response44.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response44_Message
	ldi R17,>_Response44_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response44+2+1,R13
	sts _Response44+2,R12
	.dbline 2521
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response44, Response44_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response44_Message
	ldi R19,>_Response44_Message
	ldi R24,<_Response44
	ldi R25,>_Response44
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2522
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2523
; 			}
	xjmp L389
L1310:
	.dbline 2524
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
	breq X477
	xjmp L1317
X477:
X270:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1317
X271:
	.dbline 2524
	.dbline 2525
; 		 	temp = sizeof(Response45_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2526
;    			Response45.length = temp;
	sts _Response45+1,R21
	sts _Response45,R20
	.dbline 2527
;    			Response45.CRC = getMessageCrc1(Response45_Message, Response45.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response45_Message
	ldi R17,>_Response45_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response45+2+1,R13
	sts _Response45+2,R12
	.dbline 2529
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response45, Response45_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response45_Message
	ldi R19,>_Response45_Message
	ldi R24,<_Response45
	ldi R25,>_Response45
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2530
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2531
; 			}
	xjmp L389
L1317:
	.dbline 2532
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){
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
	breq X478
	xjmp L1324
X478:
X272:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1324
X273:
	.dbline 2532
	.dbline 2533
; 		 	temp = sizeof(Response46_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2534
;    			Response46.length = temp;
	sts _Response46+1,R21
	sts _Response46,R20
	.dbline 2535
;    			Response46.CRC = getMessageCrc1(Response46_Message, Response46.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response46_Message
	ldi R17,>_Response46_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response46+2+1,R13
	sts _Response46+2,R12
	.dbline 2537
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response46, Response46_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response46_Message
	ldi R19,>_Response46_Message
	ldi R24,<_Response46
	ldi R25,>_Response46
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2538
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2539
; 			}
	xjmp L389
L1324:
	.dbline 2540
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){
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
	breq X479
	xjmp L1331
X479:
X274:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X480
	xjmp L1331
X480:
X275:
	.dbline 2540
	.dbline 2541
; 		 	temp = sizeof(Response47_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2542
;    			Response47.length = temp;
	sts _Response47+1,R21
	sts _Response47,R20
	.dbline 2543
;    			Response47.CRC = getMessageCrc1(Response47_Message, Response47.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	movw R18,R20
	ldi R16,<_Response47_Message
	ldi R17,>_Response47_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response47+2+1,R13
	sts _Response47+2,R12
	.dbline 2545
; 			
; 			frame_count = MultiFrameMessageTransmission1(Response47, Response47_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response47_Message
	ldi R19,>_Response47_Message
	ldi R24,<_Response47
	ldi R25,>_Response47
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2546
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2548
; 			
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X481
	xjmp L389
X481:
X276:
	.dbline 2549
; 			   raw_data_tx = NO;
	clr R2
	sts _raw_data_tx,R2
	.dbline 2550
; 			}
	xjmp L389
L1331:
	.dbline 2553
; 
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
	brne L1340
X277:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1340
X278:
	.dbline 2553
	.dbline 2554
; 			frame_count = MultiFrameMessageTransmission(Response51, Response51_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response51_Message
	ldi R19,>_Response51_Message
	ldi R24,<_Response51
	ldi R25,>_Response51
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2555
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2556
; 			}
	xjmp L389
L1340:
	.dbline 2557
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
	brne L1346
X279:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1346
X280:
	.dbline 2557
	.dbline 2558
; 			frame_count = MultiFrameMessageTransmission(Response52, Response52_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response52_Message
	ldi R19,>_Response52_Message
	ldi R24,<_Response52
	ldi R25,>_Response52
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2559
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2560
; 			}
	xjmp L389
L1346:
	.dbline 2561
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
	brne L1352
X281:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1352
X282:
	.dbline 2561
	.dbline 2562
; 			frame_count = MultiFrameMessageTransmission(Response53, Response53_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response53_Message
	ldi R19,>_Response53_Message
	ldi R24,<_Response53
	ldi R25,>_Response53
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2563
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2564
; 			}
	xjmp L389
L1352:
	.dbline 2565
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
	brne L1358
X283:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1358
X284:
	.dbline 2565
	.dbline 2566
; 			frame_count = MultiFrameMessageTransmission(Response54, Response54_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response54_Message
	ldi R19,>_Response54_Message
	ldi R24,<_Response54
	ldi R25,>_Response54
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2567
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2568
; 			}
	xjmp L389
L1358:
	.dbline 2569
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
	brne L1364
X285:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1364
X286:
	.dbline 2569
	.dbline 2570
; 			frame_count = MultiFrameMessageTransmission(Response55, Response55_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response55_Message
	ldi R19,>_Response55_Message
	ldi R24,<_Response55
	ldi R25,>_Response55
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2571
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2572
; 			}
	xjmp L389
L1364:
	.dbline 2573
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
	brne L1370
X287:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1370
X288:
	.dbline 2573
	.dbline 2574
; 			frame_count = MultiFrameMessageTransmission(Response56, Response56_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response56_Message
	ldi R19,>_Response56_Message
	ldi R24,<_Response56
	ldi R25,>_Response56
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2575
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2576
; 			}
	xjmp L389
L1370:
	.dbline 2577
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
	brne L1376
X289:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1376
X290:
	.dbline 2577
	.dbline 2578
; 			frame_count = MultiFrameMessageTransmission(Response57, Response57_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response57_Message
	ldi R19,>_Response57_Message
	ldi R24,<_Response57
	ldi R25,>_Response57
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2579
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2580
; 			}
	xjmp L389
L1376:
	.dbline 2582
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
	breq X482
	xjmp L1382
X482:
X291:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X483
	xjmp L1382
X483:
X292:
	.dbline 2582
	.dbline 2583
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2584
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2585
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
	.dbline 2587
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
	.dbline 2588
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
	.dbline 2590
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
	.dbline 2592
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
	.dbline 2593
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 2594
; 			}
	xjmp L389
L1382:
	.dbline 2595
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
	breq X484
	xjmp L1403
X484:
X293:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X485
	xjmp L1403
X485:
X294:
	.dbline 2595
	.dbline 2596
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2597
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2598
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
	.dbline 2600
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
	.dbline 2601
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
	.dbline 2603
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
	.dbline 2605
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
	.dbline 2606
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 2607
; 			}
	xjmp L389
L1403:
	.dbline 2609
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
	breq X486
	xjmp L1424
X486:
X295:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X487
	xjmp L1424
X487:
X296:
	.dbline 2609
	.dbline 2610
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2611
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2612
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
	.dbline 2614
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
	.dbline 2615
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
	.dbline 2617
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
	.dbline 2619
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
	.dbline 2620
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 2621
; 			}
	xjmp L389
L1424:
	.dbline 2622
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
	breq X488
	xjmp L1445
X488:
X297:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X489
	xjmp L1445
X489:
X298:
	.dbline 2622
	.dbline 2623
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2624
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2625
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
	.dbline 2627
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
	.dbline 2628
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
	.dbline 2630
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
	.dbline 2632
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
	.dbline 2633
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 2634
; 			}
	xjmp L389
L1445:
	.dbline 2636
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
	breq X490
	xjmp L1466
X490:
X299:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X491
	xjmp L1466
X491:
X300:
	.dbline 2636
	.dbline 2637
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2638
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2639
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
	.dbline 2641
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
	.dbline 2642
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
	.dbline 2644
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
	.dbline 2646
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
	.dbline 2647
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2648
; 			}
	xjmp L389
L1466:
	.dbline 2649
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
	breq X492
	xjmp L1487
X492:
X301:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X493
	xjmp L1487
X493:
X302:
	.dbline 2649
	.dbline 2650
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2651
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2652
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
	.dbline 2654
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
	.dbline 2655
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
	.dbline 2657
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
	.dbline 2659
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
	.dbline 2660
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2661
; 			}
	xjmp L389
L1487:
	.dbline 2662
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
	breq X494
	xjmp L1508
X494:
X303:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X495
	xjmp L1508
X495:
X304:
	.dbline 2662
	.dbline 2663
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2664
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2665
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
	.dbline 2667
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
	.dbline 2668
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
	.dbline 2670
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
	.dbline 2672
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
	.dbline 2673
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2674
; 			}
	xjmp L389
L1508:
	.dbline 2675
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
	breq X496
	xjmp L1529
X496:
X305:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X497
	xjmp L1529
X497:
X306:
	.dbline 2675
	.dbline 2676
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2677
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2678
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
	.dbline 2680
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
	.dbline 2681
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
	.dbline 2683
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
	.dbline 2685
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
	.dbline 2686
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2687
; 			}
	xjmp L389
L1529:
	.dbline 2688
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
	breq X498
	xjmp L1550
X498:
X307:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X499
	xjmp L1550
X499:
X308:
	.dbline 2688
	.dbline 2689
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2690
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2691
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
	.dbline 2693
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
	.dbline 2694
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
	.dbline 2696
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
	.dbline 2698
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
	.dbline 2699
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2700
; 			}
	xjmp L389
L1550:
	.dbline 2701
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
	breq X500
	xjmp L1571
X500:
X309:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X501
	xjmp L1571
X501:
X310:
	.dbline 2701
	.dbline 2702
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2703
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2704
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
	.dbline 2706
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
	.dbline 2707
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
	.dbline 2709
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
	.dbline 2711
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
	.dbline 2712
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2713
; 			}
	xjmp L389
L1571:
	.dbline 2714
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
	breq X502
	xjmp L1592
X502:
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X503
	xjmp L1592
X503:
X312:
	.dbline 2714
	.dbline 2715
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2716
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2717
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
	.dbline 2719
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
	.dbline 2720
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
	.dbline 2722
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
	.dbline 2724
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
	.dbline 2725
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 1;  // NO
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
	.dbline 2726
; 			}
	xjmp L389
L1592:
	.dbline 2727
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
	breq X504
	xjmp L1613
X504:
X313:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X505
	xjmp L1613
X505:
X314:
	.dbline 2727
	.dbline 2728
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2729
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2730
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
	.dbline 2732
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
	.dbline 2733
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
	.dbline 2735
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
	.dbline 2737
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
	.dbline 2738
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 2739
; 			}
	xjmp L389
L1613:
	.dbline 2740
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
	breq X506
	xjmp L1634
X506:
X315:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X507
	xjmp L1634
X507:
X316:
	.dbline 2740
	.dbline 2741
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2742
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2743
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
	.dbline 2745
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
	.dbline 2746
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
	.dbline 2748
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
	.dbline 2750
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
	.dbline 2751
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2752
; 			}
	xjmp L389
L1634:
	.dbline 2753
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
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
	breq X508
	xjmp L1655
X508:
X317:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X509
	xjmp L1655
X509:
X318:
	.dbline 2753
	.dbline 2754
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2755
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2756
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
	.dbline 2758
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
	.dbline 2759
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
	.dbline 2761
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
	.dbline 2763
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
	.dbline 2764
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2765
; 			}
	xjmp L389
L1655:
	.dbline 2766
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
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
	breq X510
	xjmp L1676
X510:
X319:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X511
	xjmp L1676
X511:
X320:
	.dbline 2766
	.dbline 2767
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2768
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2769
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
	.dbline 2771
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
	.dbline 2772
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
	.dbline 2774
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
	.dbline 2776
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
	.dbline 2777
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 2778
; 			}
	xjmp L389
L1676:
	.dbline 2779
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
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
	breq X512
	xjmp L1697
X512:
X321:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X513
	xjmp L1697
X513:
X322:
	.dbline 2779
	.dbline 2780
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2781
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2782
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
	.dbline 2784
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
	.dbline 2785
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
	.dbline 2787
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
	.dbline 2789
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
	.dbline 2790
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2791
; 			}
	xjmp L389
L1697:
	.dbline 2792
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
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
	breq X514
	xjmp L1718
X514:
X323:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X515
	xjmp L1718
X515:
X324:
	.dbline 2792
	.dbline 2793
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2794
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2795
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
	.dbline 2797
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
	.dbline 2798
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
	.dbline 2800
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
	.dbline 2802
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
	.dbline 2803
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2804
; 			}
	xjmp L389
L1718:
	.dbline 2806
; 
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X516
	xjmp L1739
X516:
X325:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X517
	xjmp L1739
X517:
X326:
	.dbline 2806
	.dbline 2807
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2808
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2809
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
	.dbline 2811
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
	.dbline 2812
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
	.dbline 2814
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
	.dbline 2816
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
	.dbline 2817
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 2818
; 			}
	xjmp L389
L1739:
	.dbline 2819
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X518
	xjmp L1760
X518:
X327:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X519
	xjmp L1760
X519:
X328:
	.dbline 2819
	.dbline 2820
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2821
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2822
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
	.dbline 2824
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
	.dbline 2825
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
	.dbline 2827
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
	.dbline 2829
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
	.dbline 2830
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2831
; 			}
	xjmp L389
L1760:
	.dbline 2832
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x08) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X520
	xjmp L1781
X520:
X329:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X521
	xjmp L1781
X521:
X330:
	.dbline 2832
	.dbline 2833
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2834
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2835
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
	.dbline 2837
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
	.dbline 2838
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
	.dbline 2840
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
	.dbline 2842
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
	.dbline 2843
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2844
; 			}
	xjmp L389
L1781:
	.dbline 2845
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X522
	xjmp L1802
X522:
X331:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X523
	xjmp L1802
X523:
X332:
	.dbline 2845
	.dbline 2846
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2847
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2848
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
	.dbline 2850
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
	.dbline 2851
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
	.dbline 2853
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
	.dbline 2855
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
	.dbline 2856
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 27;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,27
	std z+0,R24
	.dbline 2857
; 			}
	xjmp L389
L1802:
	.dbline 2858
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X524
	xjmp L1823
X524:
X333:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X525
	xjmp L1823
X525:
X334:
	.dbline 2858
	.dbline 2859
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2860
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2861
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
	.dbline 2863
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
	.dbline 2864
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
	.dbline 2866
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
	.dbline 2868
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
	.dbline 2869
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2870
; 			}
	xjmp L389
L1823:
	.dbline 2871
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x09) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X526
	xjmp L1844
X526:
X335:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X527
	xjmp L1844
X527:
X336:
	.dbline 2871
	.dbline 2872
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2873
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2874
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
	.dbline 2876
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
	.dbline 2877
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
	.dbline 2879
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
	.dbline 2881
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
	.dbline 2882
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0;  // NO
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
	.dbline 2883
; 			}
	xjmp L389
L1844:
	.dbline 2891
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
	breq X528
	xjmp L1865
X528:
X337:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X529
	xjmp L1865
X529:
X338:
	.dbline 2891
	.dbline 2892
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2893
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2894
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
	.dbline 2896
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
	.dbline 2897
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
	.dbline 2899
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
	.dbline 2901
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
	.dbline 2902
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
	.dbline 2903
; 			}
	xjmp L389
L1865:
	.dbline 2905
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
	breq X530
	xjmp L1886
X530:
X339:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X531
	xjmp L1886
X531:
X340:
	.dbline 2905
	.dbline 2906
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2907
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2908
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
	.dbline 2910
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
	.dbline 2911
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
	.dbline 2913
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
	.dbline 2915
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
	.dbline 2916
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
	.dbline 2917
; 			}
	xjmp L389
L1886:
	.dbline 2919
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
	breq X532
	xjmp L1907
X532:
X341:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X533
	xjmp L1907
X533:
X342:
	.dbline 2919
	.dbline 2920
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2921
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2922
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
	.dbline 2924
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
	.dbline 2925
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
	.dbline 2927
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
	.dbline 2929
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
	.dbline 2930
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
; 			}
	xjmp L389
L1907:
	.dbline 2932
; 		  else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
	breq X534
	xjmp L1928
X534:
X343:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X535
	xjmp L1928
X535:
X344:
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
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = target1;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_target1
	std z+0,R2
	.dbline 2943
; 			MOb_buffer[MOB_buffer_free].buffer[5] = target2;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_target2
	std z+0,R2
	.dbline 2944
; 			}
	xjmp L389
L1928:
	.dbline 2945
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1C)){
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
	breq X536
	xjmp L1949
X536:
X345:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	breq X537
	xjmp L1949
X537:
X346:
	.dbline 2945
	.dbline 2946
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2947
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2948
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
	.dbline 2950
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
	.dbline 2951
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
	.dbline 2953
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
	.dbline 2955
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = ratio1;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_ratio1
	std z+0,R2
	.dbline 2956
; 			MOb_buffer[MOB_buffer_free].buffer[5] = ratio2;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_ratio2
	std z+0,R2
	.dbline 2957
; 			}
	xjmp L389
L1949:
	.dbline 2958
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1D)){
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
	breq X538
	xjmp L1970
X538:
X347:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	breq X539
	xjmp L1970
X539:
X348:
	.dbline 2958
	.dbline 2959
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2960
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2961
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
	.dbline 2963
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
	.dbline 2964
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
	.dbline 2966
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
	.dbline 2968
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = range1;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_range1
	std z+0,R2
	.dbline 2969
; 			MOb_buffer[MOB_buffer_free].buffer[5] = range2;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_range2
	std z+0,R2
	.dbline 2970
; 			}
	xjmp L389
L1970:
	.dbline 2971
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1E)){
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
	breq X540
	xjmp L1991
X540:
X349:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	breq X541
	xjmp L1991
X541:
X350:
	.dbline 2971
	.dbline 2972
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2973
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2974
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
	.dbline 2976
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
	.dbline 2977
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
	.dbline 2979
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
	.dbline 2981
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
	.dbline 2982
; 			MOb_buffer[MOB_buffer_free].buffer[5] = threshold;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_threshold
	std z+0,R2
	.dbline 2983
; 			}
	xjmp L389
L1991:
	.dbline 2984
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1F)){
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
	breq X542
	xjmp L2012
X542:
X351:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	breq X543
	xjmp L2012
X543:
X352:
	.dbline 2984
	.dbline 2985
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2986
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2987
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
	.dbline 2989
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
	.dbline 2990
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
	.dbline 2992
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
	.dbline 2994
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = peak1;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	lds R2,_peak1
	std z+0,R2
	.dbline 2995
; 			MOb_buffer[MOB_buffer_free].buffer[5] = peak2;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_peak2
	std z+0,R2
	.dbline 2996
; 			}
	xjmp L389
L2012:
	.dbline 2998
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x23)){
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
	breq X544
	xjmp L2033
X544:
X353:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	breq X545
	xjmp L2033
X545:
X354:
	.dbline 2998
	.dbline 2999
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3000
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3001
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
	.dbline 3003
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
	.dbline 3004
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
	.dbline 3006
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
	.dbline 3008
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
	.dbline 3009
; 			MOb_buffer[MOB_buffer_free].buffer[5] = agc_or_leveler;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_agc_or_leveler
	std z+0,R2
	.dbline 3010
; 			}
	xjmp L389
L2033:
	.dbline 3012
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
	breq X546
	xjmp L2054
X546:
X355:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X547
	xjmp L2054
X547:
X356:
	.dbline 3012
	.dbline 3013
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3014
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3015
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
	.dbline 3017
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
	.dbline 3018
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
	.dbline 3020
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
	.dbline 3022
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
	.dbline 3023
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
	.dbline 3024
; 			}
	xjmp L389
L2054:
	.dbline 3026
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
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
	breq X548
	xjmp L2075
X548:
X357:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,49
	breq X549
	xjmp L2075
X549:
X358:
	.dbline 3026
	.dbline 3027
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3028
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3029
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
	.dbline 3031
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
	.dbline 3032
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
	.dbline 3034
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
	.dbline 3036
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
	.dbline 3037
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes1_alarm;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_aes1_alarm
	std z+0,R2
	.dbline 3038
; 			}
	xjmp L389
L2075:
	.dbline 3040
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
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
	breq X550
	xjmp L2096
X550:
X359:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,50
	breq X551
	xjmp L2096
X551:
X360:
	.dbline 3040
	.dbline 3041
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3042
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3043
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
	.dbline 3045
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
	.dbline 3046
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
	.dbline 3048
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
	.dbline 3050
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
	.dbline 3051
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes2_alarm;  
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	lds R2,_aes2_alarm
	std z+0,R2
	.dbline 3052
; 			}
	xjmp L389
L2096:
	.dbline 3053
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
	breq X552
	xjmp L2117
X552:
X361:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X553
	xjmp L2117
X553:
X362:
	.dbline 3053
	.dbline 3054
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3055
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3056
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
	.dbline 3058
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
	.dbline 3059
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
	.dbline 3061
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
	.dbline 3063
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
	.dbline 3064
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
	.dbline 3066
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L389
L2117:
	.dbline 3067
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
	breq X554
	xjmp L2140
X554:
X363:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X555
	xjmp L2140
X555:
X364:
	.dbline 3067
	.dbline 3068
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3069
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3070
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
	.dbline 3072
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
	.dbline 3073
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
	.dbline 3075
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
	.dbline 3077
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
	.dbline 3078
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
	.dbline 3080
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L389
L2140:
	.dbline 3081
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
	breq X556
	xjmp L2163
X556:
X365:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X557
	xjmp L2163
X557:
X366:
	.dbline 3081
	.dbline 3082
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3083
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3084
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
	.dbline 3086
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
	.dbline 3087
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
	.dbline 3089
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
	.dbline 3091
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
	.dbline 3092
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
	.dbline 3094
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L389
L2163:
	.dbline 3096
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
	brne L2186
X367:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L2186
X368:
	.dbline 3096
	.dbline 3097
; 		 	  frame_count = MultiFrameMessageTransmission(ParamProductName, ParamProductName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamProductName_Message
	ldi R19,>_ParamProductName_Message
	ldi R24,<_ParamProductName
	ldi R25,>_ParamProductName
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3098
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3099
; 		 	  }
	xjmp L389
L2186:
	.dbline 3101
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
	brne L2192
X369:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L2192
X370:
	.dbline 3101
	.dbline 3102
; 		 	  frame_count = MultiFrameMessageTransmission(ParamName, ParamName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamName_Message
	ldi R19,>_ParamName_Message
	ldi R24,<_ParamName
	ldi R25,>_ParamName
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3103
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3104
; 		 	  }
	xjmp L389
L2192:
	.dbline 3106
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
	brne L2198
X371:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2198
X372:
	.dbline 3106
	.dbline 3107
; 		 	  frame_count = MultiFrameMessageTransmission(ParamManuName, ParamManuName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamManuName_Message
	ldi R19,>_ParamManuName_Message
	ldi R24,<_ParamManuName
	ldi R25,>_ParamManuName
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3108
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3109
; 		 	  }
	xjmp L389
L2198:
	.dbline 3111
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
	brne L2204
X373:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L2204
X374:
	.dbline 3111
	.dbline 3112
; 		 	  frame_count = MultiFrameMessageTransmission(ParamWebsite, ParamWebsite_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamWebsite_Message
	ldi R19,>_ParamWebsite_Message
	ldi R24,<_ParamWebsite
	ldi R25,>_ParamWebsite
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3113
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3114
; 		 	  }
	xjmp L389
L2204:
	.dbline 3121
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
	brne L2210
X375:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L2210
X376:
	.dbline 3121
	.dbline 3122
; 		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamSoftwareRev_Message
	ldi R19,>_ParamSoftwareRev_Message
	ldi R24,<_ParamSoftwareRev
	ldi R25,>_ParamSoftwareRev
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 3123
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3124
; 		 	  }
	xjmp L389
L2210:
	.dbline 3135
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
	.dbline 3137
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3138
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3140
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
	.dbline 3141
; 		 	 }
	.dbline 3142
; 		 break;
	xjmp L389
L2217:
	.dbline 3144
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3145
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
	breq X558
	xjmp L2218
X558:
X377:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X559
	xjmp L2218
X559:
X378:
	.dbline 3145
	.dbline 3346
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
	.dbline 3347
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3348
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
	.dbline 3350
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
	.dbline 3351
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
	.dbline 3353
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
	.dbline 3355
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
	.dbline 3356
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
	.dbline 3357
; 			}
	xjmp L389
L2218:
	.dbline 3372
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
	breq X560
	xjmp L2243
X560:
X379:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X561
	xjmp L2243
X561:
X380:
	.dbline 3372
	.dbline 3373
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3374
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3375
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
	.dbline 3377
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
	.dbline 3378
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
	.dbline 3380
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
	.dbline 3382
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
	.dbline 3383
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
	.dbline 3384
; 			aes2_output = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes2_output,R2
	.dbline 3385
; 			}
	xjmp L389
L2243:
	.dbline 3430
; #ifdef SAVE_SETTINGS_ENABLED
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
; 			save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){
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
; 			save_settings_input = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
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
; 			save_settings_audio = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
; #endif		 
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
	breq X562
	xjmp L2270
X562:
X381:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X563
	xjmp L2270
X563:
X382:
	.dbline 3430
	.dbline 3431
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3432
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3433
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
	.dbline 3435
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
	.dbline 3436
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
	.dbline 3438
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
	.dbline 3440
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
	.dbline 3441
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
	.dbline 3443
; 			//aes3_output = MOb_buffer[MOB_index].buffer[5];
; 			}
	xjmp L389
L2270:
	.dbline 3445
; 	 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
	breq X564
	xjmp L2295
X564:
X383:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X565
	xjmp L2295
X565:
X384:
	.dbline 3445
	.dbline 3446
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3447
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3448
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
	.dbline 3450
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
	.dbline 3451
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
	.dbline 3453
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
	.dbline 3455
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
	.dbline 3456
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
	.dbline 3457
; 			target1 = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _target1,R2
	.dbline 3458
; 			target2 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _target2,R2
	.dbline 3459
; 			}
	xjmp L389
L2295:
	.dbline 3460
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1C)){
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
	breq X566
	xjmp L2324
X566:
X385:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	breq X567
	xjmp L2324
X567:
X386:
	.dbline 3460
	.dbline 3461
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3462
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3463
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
	.dbline 3465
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
	.dbline 3466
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
	.dbline 3468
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
	.dbline 3470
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
	.dbline 3471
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
	.dbline 3472
; 			ratio1 = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _ratio1,R2
	.dbline 3473
; 			ratio2 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _ratio2,R2
	.dbline 3474
; 			}
	xjmp L389
L2324:
	.dbline 3475
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1D)){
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
	breq X568
	xjmp L2353
X568:
X387:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	breq X569
	xjmp L2353
X569:
X388:
	.dbline 3475
	.dbline 3476
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3477
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3478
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
	.dbline 3480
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
	.dbline 3481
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
	.dbline 3483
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
	.dbline 3485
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
	.dbline 3486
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
	.dbline 3487
; 			range1 = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _range1,R2
	.dbline 3488
; 			range2 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _range2,R2
	.dbline 3489
; 			}
	xjmp L389
L2353:
	.dbline 3490
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1E)){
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
	breq X570
	xjmp L2382
X570:
X389:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	breq X571
	xjmp L2382
X571:
X390:
	.dbline 3490
	.dbline 3491
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3492
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3493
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
	.dbline 3495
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
	.dbline 3496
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
	.dbline 3498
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
	.dbline 3500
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
	.dbline 3501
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
	.dbline 3502
; 			threshold = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _threshold,R2
	.dbline 3503
; 			}
	xjmp L389
L2382:
	.dbline 3504
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1F)){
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
	breq X572
	xjmp L2409
X572:
X391:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	breq X573
	xjmp L2409
X573:
X392:
	.dbline 3504
	.dbline 3505
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3506
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3507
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
	.dbline 3509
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
	.dbline 3510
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
	.dbline 3512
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
	.dbline 3514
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
	.dbline 3515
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
	.dbline 3516
; 			peak1 = MOb_buffer[MOB_index].buffer[4];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _peak1,R2
	.dbline 3517
; 			peak2 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _peak2,R2
	.dbline 3518
; 			}
	xjmp L389
L2409:
	.dbline 3519
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x23)){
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
	breq X574
	xjmp L2438
X574:
X393:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	breq X575
	xjmp L2438
X575:
X394:
	.dbline 3519
	.dbline 3520
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3521
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3522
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
	.dbline 3524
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
	.dbline 3525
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
	.dbline 3527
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
	.dbline 3529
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
	.dbline 3530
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
	.dbline 3531
; 			agc_or_leveler = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _agc_or_leveler,R2
	.dbline 3532
; 			}
	xjmp L389
L2438:
	.dbline 3534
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
	breq X576
	xjmp L2465
X576:
X395:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X577
	xjmp L2465
X577:
X396:
	.dbline 3534
	.dbline 3535
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3536
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3537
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
	.dbline 3539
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
	.dbline 3540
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
	.dbline 3542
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
	.dbline 3544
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
	.dbline 3545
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
	.dbline 3546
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
	.dbline 3547
; 			}
	xjmp L389
L2465:
	.dbline 3548
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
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
	breq X578
	xjmp L2492
X578:
X397:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,49
	breq X579
	xjmp L2492
X579:
X398:
	.dbline 3548
	.dbline 3549
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3550
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3551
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
	.dbline 3553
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
	.dbline 3554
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
	.dbline 3556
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
	.dbline 3558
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
	.dbline 3559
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
	.dbline 3560
; 			aes1_alarm = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes1_alarm,R2
	.dbline 3561
; 			}
	xjmp L389
L2492:
	.dbline 3562
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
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
	breq X580
	xjmp L2519
X580:
X399:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,50
	breq X581
	xjmp L2519
X581:
X400:
	.dbline 3562
	.dbline 3563
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3564
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3565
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
	.dbline 3567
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
	.dbline 3568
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
	.dbline 3570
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
	.dbline 3572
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
	.dbline 3573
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
	.dbline 3574
; 			aes2_alarm = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _aes2_alarm,R2
	.dbline 3575
; 			}
	xjmp L389
L2519:
	.dbline 3577
; 		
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
	breq X582
	xjmp L2546
X582:
X401:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X583
	xjmp L2546
X583:
X402:
	.dbline 3577
	.dbline 3578
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3579
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3580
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
	.dbline 3582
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
	.dbline 3583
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
	.dbline 3585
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
	.dbline 3587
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
	.dbline 3588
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
	.dbline 3590
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L389
L2546:
	.dbline 3591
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
	breq X584
	xjmp L2571
X584:
X403:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X585
	xjmp L2571
X585:
X404:
	.dbline 3591
	.dbline 3592
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3593
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3594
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
	.dbline 3596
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
	.dbline 3597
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
	.dbline 3599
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
	.dbline 3601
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
	.dbline 3602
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
	.dbline 3604
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L389
L2571:
	.dbline 3605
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
	breq X586
	xjmp L2596
X586:
X405:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X587
	xjmp L2596
X587:
X406:
	.dbline 3605
	.dbline 3606
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3607
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3608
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
	.dbline 3610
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
	.dbline 3611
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
	.dbline 3613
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
	.dbline 3615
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
	.dbline 3616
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
	.dbline 3618
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L389
L2596:
	.dbline 3620
; 		
; 		 else{
	.dbline 3622
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3623
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3625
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
	.dbline 3626
; 		 	 }
	.dbline 3627
; 		 break;
	xjmp L389
L2622:
	.dbline 3630
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3631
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
	brne L2623
X407:
	.dbline 3631
	.dbline 3632
; 		 	frame_count = MultiFrameMessageTransmission(MenuSet, MenuSet_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuSet_Message
	ldi R19,>_MenuSet_Message
	ldi R24,<_MenuSet
	ldi R25,>_MenuSet
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3633
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3634
; 		 	}
	xjmp L389
L2623:
	.dbline 3635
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
	brne L2627
X408:
	.dbline 3635
	.dbline 3636
; 		 	frame_count = MultiFrameMessageTransmission(MenuSet1, MenuSet1_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuSet1_Message
	ldi R19,>_MenuSet1_Message
	ldi R24,<_MenuSet1
	ldi R25,>_MenuSet1
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3637
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3638
; 		 	}
	xjmp L389
L2627:
	.dbline 3640
; 		 
; 		 else{
	.dbline 3642
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3643
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3645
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
	.dbline 3646
; 			  }
	.dbline 3647
; 		 break;
	xjmp L389
L2632:
	.dbline 3649
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3650
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 3651
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3653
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
	brne L2633
X409:
	.dbline 3653
	.dbline 3655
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
	.dbline 3657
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
	.dbline 3663
; 			// submenu count
; #ifndef RAW_DATA
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
; #endif
; #ifdef RAW_DATA
; 	   		MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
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
	.dbline 3666
; #endif
; 
; 			}
	xjmp L389
L2633:
	.dbline 3667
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
	brne L2644
X410:
	.dbline 3667
	.dbline 3669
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
	.dbline 3671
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
	.dbline 3677
; 			// submenu count
; #ifndef RAW_DATA
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x05;
; #endif
; #ifdef RAW_DATA
; 	   		MOb_buffer[MOB_buffer_free].buffer[2] = 0x00;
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
	.dbline 3679
; #endif
; 	  		}
	xjmp L389
L2644:
	.dbline 3681
; 		 
; 		 else {
	.dbline 3683
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3684
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3686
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
	.dbline 3688
; 		 	 
; 			  }
	.dbline 3689
; 		 break;
	xjmp L389
L2656:
	.dbline 3691
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3692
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
	brne L2657
X411:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2657
X412:
	.dbline 3692
	.dbline 3693
; 		 	frame_count = MultiFrameMessageTransmission(MenuName, MenuName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName_Message
	ldi R19,>_MenuName_Message
	ldi R24,<_MenuName
	ldi R25,>_MenuName
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3694
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3695
; 		 	}
	xjmp L389
L2657:
	.dbline 3696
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
	brne L2663
X413:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2663
X414:
	.dbline 3696
	.dbline 3697
; 		 	frame_count = MultiFrameMessageTransmission(MenuName0, MenuName0_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName0_Message
	ldi R19,>_MenuName0_Message
	ldi R24,<_MenuName0
	ldi R25,>_MenuName0
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3698
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3699
; 		 	}
	xjmp L389
L2663:
	.dbline 3700
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	brne L2669
X415:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2669
X416:
	.dbline 3700
	.dbline 3701
; 		 	frame_count = MultiFrameMessageTransmission(MenuName1, MenuName1_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName1_Message
	ldi R19,>_MenuName1_Message
	ldi R24,<_MenuName1
	ldi R25,>_MenuName1
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3702
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3703
; 		 	}
	xjmp L389
L2669:
	.dbline 3720
; 		 
; #ifndef RAW_DATA
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName2, MenuName2_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName3, MenuName3_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName4, MenuName4_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif
; #ifdef RAW_DATA
; 	    else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	brne L2675
X417:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L2675
X418:
	.dbline 3720
	.dbline 3721
; 		 	frame_count = MultiFrameMessageTransmission(MenuName5, MenuName5_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName5_Message
	ldi R19,>_MenuName5_Message
	ldi R24,<_MenuName5
	ldi R25,>_MenuName5
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3722
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3723
; 		 	}
	xjmp L389
L2675:
	.dbline 3725
; #endif			
; 		 else{
	.dbline 3727
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3728
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3730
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
	.dbline 3732
; 		 	 
; 			  }
	.dbline 3733
; 		 break;
	xjmp L389
L2682:
	.dbline 3735
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3736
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
	brne L2683
X419:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2683
X420:
	.dbline 3736
	.dbline 3737
; 		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu0OID_Message
	ldi R19,>_Menu0OID_Message
	ldi R24,<_Menu0OID
	ldi R25,>_Menu0OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3738
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3739
; 		 	}
	xjmp L389
L2683:
	.dbline 3740
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	brne L2689
X421:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2689
X422:
	.dbline 3740
	.dbline 3741
; 		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu1OID_Message
	ldi R19,>_Menu1OID_Message
	ldi R24,<_Menu1OID
	ldi R25,>_Menu1OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3742
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3743
; 		 	}
	xjmp L389
L2689:
	.dbline 3744
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	brne L2695
X423:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2695
X424:
	.dbline 3744
	.dbline 3745
; 		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3746
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3747
; 		 	}
	xjmp L389
L2695:
	.dbline 3763
; #ifndef RAW_DATA
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu5OID, Menu5OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif
; #ifdef RAW_DATA
; 	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	brne L2701
X425:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L2701
X426:
	.dbline 3763
	.dbline 3764
; 		 	frame_count = MultiFrameMessageTransmission(Menu6OID, Menu6OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu6OID_Message
	ldi R19,>_Menu6OID_Message
	ldi R24,<_Menu6OID
	ldi R25,>_Menu6OID
	movw R30,R28
	adiw R30,2
	ldi R16,4
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,254  ; offset = 2
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 3765
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3766
; 		 	}
	xjmp L389
L2701:
	.dbline 3768
; #endif			
; 		 else {
	.dbline 3770
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3771
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3773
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
	.dbline 3775
; 		 	 
; 			  } 
	.dbline 3776
; 		 break;
	xjmp L389
L2708:
	.dbline 3778
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3779
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3780
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3782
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
	.dbline 3783
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 3784
; 		 break;
	xjmp L389
L2710:
	.dbline 3786
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3788
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3789
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3791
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
	.dbline 3792
; 		 break;
	xjmp L389
L2712:
	.dbline 3794
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3796
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3797
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3799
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
	.dbline 3800
; 		 break;
	xjmp L389
L2714:
	.dbline 3802
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3804
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3805
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3807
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
	.dbline 3808
; 		 break;
	xjmp L389
L388:
	.dbline 3811
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3813
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3814
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3816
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
	.dbline 3817
; 		}
L389:
	.dbline -2
L387:
	.dbline 0 ; func end
	adiw R28,10
	xjmp pop_xgset303C
	.dbsym l i 3 i
	.dbsym r temp 20 i
	.dbsym r MOB_index 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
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
_agc_or_leveler::
	.blkb 1
	.dbsym e agc_or_leveler _agc_or_leveler c
_Response55::
	.blkb 4
	.dbstruct 0 4 .2
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
	.dbsym e Response55 _Response55 S[.2]
_Parameter55::
	.blkb 4
	.dbsym e Parameter55 _Parameter55 S[.2]
_Response54::
	.blkb 4
	.dbsym e Response54 _Response54 S[.2]
_Parameter54::
	.blkb 4
	.dbsym e Parameter54 _Parameter54 S[.2]
_Response53::
	.blkb 4
	.dbsym e Response53 _Response53 S[.2]
_Parameter53::
	.blkb 4
	.dbsym e Parameter53 _Parameter53 S[.2]
_Response52::
	.blkb 4
	.dbsym e Response52 _Response52 S[.2]
_Parameter52::
	.blkb 4
	.dbsym e Parameter52 _Parameter52 S[.2]
_Response51::
	.blkb 4
	.dbsym e Response51 _Response51 S[.2]
_Parameter51::
	.blkb 4
	.dbsym e Parameter51 _Parameter51 S[.2]
_Response47::
	.blkb 4
	.dbsym e Response47 _Response47 S[.2]
_Response46::
	.blkb 4
	.dbsym e Response46 _Response46 S[.2]
_Response45::
	.blkb 4
	.dbsym e Response45 _Response45 S[.2]
_Parameter47::
	.blkb 4
	.dbsym e Parameter47 _Parameter47 S[.2]
_Parameter46::
	.blkb 4
	.dbsym e Parameter46 _Parameter46 S[.2]
_Parameter45::
	.blkb 4
	.dbsym e Parameter45 _Parameter45 S[.2]
_Response57::
	.blkb 4
	.dbsym e Response57 _Response57 S[.2]
_Parameter57::
	.blkb 4
	.dbsym e Parameter57 _Parameter57 S[.2]
_Response56::
	.blkb 4
	.dbsym e Response56 _Response56 S[.2]
_Parameter56::
	.blkb 4
	.dbsym e Parameter56 _Parameter56 S[.2]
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
_Parameter44::
	.blkb 4
	.dbsym e Parameter44 _Parameter44 S[.2]
_Parameter43::
	.blkb 4
	.dbsym e Parameter43 _Parameter43 S[.2]
_Parameter42::
	.blkb 4
	.dbsym e Parameter42 _Parameter42 S[.2]
_Parameter41::
	.blkb 4
	.dbsym e Parameter41 _Parameter41 S[.2]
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
_ParameterWebsite::
	.blkb 4
	.dbsym e ParameterWebsite _ParameterWebsite S[.2]
_ParamWebsite::
	.blkb 4
	.dbsym e ParamWebsite _ParamWebsite S[.2]
_ParameterName::
	.blkb 4
	.dbsym e ParameterName _ParameterName S[.2]
_ParamName::
	.blkb 4
	.dbsym e ParamName _ParamName S[.2]
_ParamManuName::
	.blkb 4
	.dbsym e ParamManuName _ParamManuName S[.2]
_ParamSoftwareRev::
	.blkb 4
	.dbsym e ParamSoftwareRev _ParamSoftwareRev S[.2]
_ParamProductName::
	.blkb 4
	.dbsym e ParamProductName _ParamProductName S[.2]
_ParameterManu::
	.blkb 4
	.dbsym e ParameterManu _ParameterManu S[.2]
_ParameterSoftware::
	.blkb 4
	.dbsym e ParameterSoftware _ParameterSoftware S[.2]
_ParameterProduct::
	.blkb 4
	.dbsym e ParameterProduct _ParameterProduct S[.2]
_MenuName4::
	.blkb 4
	.dbsym e MenuName4 _MenuName4 S[.2]
_MenuName3::
	.blkb 4
	.dbsym e MenuName3 _MenuName3 S[.2]
_MenuName2::
	.blkb 4
	.dbsym e MenuName2 _MenuName2 S[.2]
_MenuName1::
	.blkb 4
	.dbsym e MenuName1 _MenuName1 S[.2]
_MenuName0::
	.blkb 4
	.dbsym e MenuName0 _MenuName0 S[.2]
_MenuName::
	.blkb 4
	.dbsym e MenuName _MenuName S[.2]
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
_Parameter713::
	.blkb 4
	.dbsym e Parameter713 _Parameter713 S[.2]
_Parameter712::
	.blkb 4
	.dbsym e Parameter712 _Parameter712 S[.2]
_Parameter711::
	.blkb 4
	.dbsym e Parameter711 _Parameter711 S[.2]
_Parameter613::
	.blkb 4
	.dbsym e Parameter613 _Parameter613 S[.2]
_Parameter612::
	.blkb 4
	.dbsym e Parameter612 _Parameter612 S[.2]
_Parameter611::
	.blkb 4
	.dbsym e Parameter611 _Parameter611 S[.2]
_Parameter67::
	.blkb 4
	.dbsym e Parameter67 _Parameter67 S[.2]
_Parameter66::
	.blkb 4
	.dbsym e Parameter66 _Parameter66 S[.2]
_Parameter65::
	.blkb 4
	.dbsym e Parameter65 _Parameter65 S[.2]
_Parameter64::
	.blkb 4
	.dbsym e Parameter64 _Parameter64 S[.2]
_Parameter63::
	.blkb 4
	.dbsym e Parameter63 _Parameter63 S[.2]
_Parameter62::
	.blkb 4
	.dbsym e Parameter62 _Parameter62 S[.2]
_Parameter61::
	.blkb 4
	.dbsym e Parameter61 _Parameter61 S[.2]
_Parameter216::
	.blkb 4
	.dbsym e Parameter216 _Parameter216 S[.2]
_Parameter215::
	.blkb 4
	.dbsym e Parameter215 _Parameter215 S[.2]
_Parameter214::
	.blkb 4
	.dbsym e Parameter214 _Parameter214 S[.2]
_Parameter210::
	.blkb 4
	.dbsym e Parameter210 _Parameter210 S[.2]
_Response2F::
	.blkb 4
	.dbsym e Response2F _Response2F S[.2]
_Parameter2F::
	.blkb 4
	.dbsym e Parameter2F _Parameter2F S[.2]
_Parameter2C::
	.blkb 4
	.dbsym e Parameter2C _Parameter2C S[.2]
_Parameter2B::
	.blkb 4
	.dbsym e Parameter2B _Parameter2B S[.2]
_Parameter2D::
	.blkb 4
	.dbsym e Parameter2D _Parameter2D S[.2]
_Parameter2A::
	.blkb 4
	.dbsym e Parameter2A _Parameter2A S[.2]
_Parameter29::
	.blkb 4
	.dbsym e Parameter29 _Parameter29 S[.2]
_Parameter27::
	.blkb 4
	.dbsym e Parameter27 _Parameter27 S[.2]
_Parameter26::
	.blkb 4
	.dbsym e Parameter26 _Parameter26 S[.2]
_Parameter25::
	.blkb 4
	.dbsym e Parameter25 _Parameter25 S[.2]
_Parameter21B::
	.blkb 4
	.dbsym e Parameter21B _Parameter21B S[.2]
_Parameter21A::
	.blkb 4
	.dbsym e Parameter21A _Parameter21A S[.2]
_Parameter2E::
	.blkb 4
	.dbsym e Parameter2E _Parameter2E S[.2]
_Parameter23B::
	.blkb 4
	.dbsym e Parameter23B _Parameter23B S[.2]
_Parameter22B::
	.blkb 4
	.dbsym e Parameter22B _Parameter22B S[.2]
_Parameter23A::
	.blkb 4
	.dbsym e Parameter23A _Parameter23A S[.2]
_Parameter22A::
	.blkb 4
	.dbsym e Parameter22A _Parameter22A S[.2]
_Parameter24::
	.blkb 4
	.dbsym e Parameter24 _Parameter24 S[.2]
_Parameter28::
	.blkb 4
	.dbsym e Parameter28 _Parameter28 S[.2]
_Response47_Message::
	.blkb 128
	.dbsym e Response47_Message _Response47_Message A[128:128]c
_Response46_Message::
	.blkb 128
	.dbsym e Response46_Message _Response46_Message A[128:128]c
_Response45_Message::
	.blkb 128
	.dbsym e Response45_Message _Response45_Message A[128:128]c
_Response44_Message::
	.blkb 128
	.dbsym e Response44_Message _Response44_Message A[128:128]c
_Response43_Message::
	.blkb 128
	.dbsym e Response43_Message _Response43_Message A[128:128]c
_Response42_Message::
	.blkb 128
	.dbsym e Response42_Message _Response42_Message A[128:128]c
_Response41_Message::
	.blkb 128
	.dbsym e Response41_Message _Response41_Message A[128:128]c
_pline_number_LSB::
	.blkb 1
	.dbsym e pline_number_LSB _pline_number_LSB c
_pline_number_MSB::
	.blkb 1
	.dbsym e pline_number_MSB _pline_number_MSB c
_paes2_alarm::
	.blkb 1
	.dbsym e paes2_alarm _paes2_alarm c
_paes1_alarm::
	.blkb 1
	.dbsym e paes1_alarm _paes1_alarm c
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
