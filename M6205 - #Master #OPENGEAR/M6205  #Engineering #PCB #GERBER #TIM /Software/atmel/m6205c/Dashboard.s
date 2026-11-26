	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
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
	.byte 0,1
	.byte 0,14
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 'S,'i
	.byte 'g,'n
	.byte 'a,'l
	.byte 's,0
	.dbsym e MenuName0_Message _MenuName0_Message A[18:18]kc
_MenuName1_Message::
	.byte 0,1
	.byte 2,5
	.byte 'V,'A
	.byte 'N,'C
	.byte 0
	.dbsym e MenuName1_Message _MenuName1_Message A[9:9]kc
_MenuName2_Message::
	.byte 0,1
	.byte 3,7
	.byte 'A,'l
	.byte 'a,'r
	.byte 'm,'s
	.byte 0
	.dbsym e MenuName2_Message _MenuName2_Message A[11:11]kc
_MenuName3_Message::
	.byte 0,1
	.byte 1,15
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 0
	.dbsym e MenuName3_Message _MenuName3_Message A[19:19]kc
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
	.byte 0,1
	.byte 0,4
	.byte 2,4
	.byte 2,1
	.byte 2,2
	.byte 2,3
	.dbsym e Menu1OID_Message _Menu1OID_Message A[12:12]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 2,3
	.byte 2,13
	.byte 2,14
	.byte 3,48
	.byte 3,4
	.byte 3,5
	.byte 3,1
	.byte 3,6
	.dbsym e Menu2OID_Message _Menu2OID_Message A[18:18]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 3,2
	.byte 3,49
	.byte 3,50
	.byte 3,18
	.byte 3,19
	.byte 3,20
	.byte 3,21
	.byte 3,22
	.byte 3,23
	.byte 3,24
	.byte 3,25
	.byte 3,16
	.byte 3,17
	.byte 3,13
	.dbsym e Menu3OID_Message _Menu3OID_Message A[30:30]kc
_Menu4OID_Message::
	.byte 0,1
	.byte 1,8
	.byte 2,5
	.byte 2,6
	.byte 2,7
	.byte 2,8
	.byte 2,9
	.byte 2,10
	.byte 2,11
	.byte 2,12
	.byte 3,1
	.byte 3,3
	.byte 3,4
	.byte 3,5
	.byte 3,2
	.dbsym e Menu4OID_Message _Menu4OID_Message A[30:30]kc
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
	.byte 0,21
	.byte 1,5
	.byte 1,2
	.byte 1,11
	.byte 1,6
	.byte 1,4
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
	.byte 2,12
	.byte 2,13
	.byte 3,48
	.byte 2,14
	.byte 3,49
	.byte 3,50
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[46:46]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,7
	.byte 'M,54
	.byte 50,48
	.byte 53,'C
	.byte 0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]kc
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 7,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'I,'s
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 's,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e ParamBoardRev_Message _ParamBoardRev_Message A[10:10]c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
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
_Parameter21_Message::
	.byte 0,2
	.byte 1,38
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 4,'S
	.byte 'D,'I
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
	.dbsym e Parameter21_Message _Parameter21_Message A[42:42]kc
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
_Parameter22A_Message::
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_aes1_alarm::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes1_alarm _aes1_alarm c
	.area lit(rom, con, rel)
_Parameter23A_Message::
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_aes2_alarm::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes2_alarm _aes2_alarm c
	.area lit(rom, con, rel)
_Parameter25_Message::
	.byte 0,2
	.byte 5,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter25_Message _Parameter25_Message A[95:95]kc
_Parameter26_Message::
	.byte 0,2
	.byte 6,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter26_Message _Parameter26_Message A[95:95]kc
_Parameter27_Message::
	.byte 0,2
	.byte 7,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 51,0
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter27_Message _Parameter27_Message A[95:95]kc
_Parameter28_Message::
	.byte 0,2
	.byte 8,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 52,0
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter28_Message _Parameter28_Message A[95:95]kc
_Parameter29_Message::
	.byte 0,2
	.byte 9,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 53,0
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter29_Message _Parameter29_Message A[95:95]kc
_Parameter2A_Message::
	.byte 0,2
	.byte 10,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 54,0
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter2A_Message _Parameter2A_Message A[95:95]kc
_Parameter2B_Message::
	.byte 0,2
	.byte 11,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 55,0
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter2B_Message _Parameter2B_Message A[95:95]kc
_Parameter2C_Message::
	.byte 0,2
	.byte 12,'Y
	.byte 0,2
	.byte 2,0
	.byte 2,1
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 56,0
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
	.byte 3,15
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'E
	.byte 0,0
	.byte 2,17
	.byte 'L,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 45,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'A
	.byte 'C,51
	.byte 0
	.dbsym e Parameter2C_Message _Parameter2C_Message A[95:95]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_Parameter2D_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 13,43
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 5,'V
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'A,'N
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'C,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 10,29
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 2,13
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'N,'o
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,32
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'D,'e
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,'e
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'c,'t
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,9
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'D,'e
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,'e
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'c,'t
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Parameter2D_Message _Parameter2D_Message A[47:47]c
_line_number_MSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e line_number_MSB _line_number_MSB c
_line_number_LSB::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e line_number_LSB _line_number_LSB c
	.area lit(rom, con, rel)
_Parameter2E_Message::
	.byte 0,2
	.byte 14,26
	.byte 0,7
	.byte 1,0
	.byte 2,1
	.byte 17,'V
	.byte 'A,'N
	.byte 'C,32
	.byte 'L,'i
	.byte 'n,'e
	.byte 32,'N
	.byte 'u,'m
	.byte 'b,'e
	.byte 'r,0
	.byte 0,0
	.dbsym e Parameter2E_Message _Parameter2E_Message A[30:30]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_Response2E_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 14,15
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'L,'i
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'n,'e
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 32,'N
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'u,'m
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'b,'e
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 'r,32
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Response2E_Message _Response2E_Message A[19:19]c
	.area lit(rom, con, rel)
_Response31_Message::
	.byte 0,3
	.byte 1,8
	.byte 0,0
	.byte 0,1
	.byte 0,2
	.byte 0,3
	.byte 0,4
	.byte 0,5
	.byte 0,6
	.byte 0,7
	.dbsym e Response31_Message _Response31_Message A[20:20]kc
_Parameter32_Message::
	.byte 0,3
	.byte 2,17
	.byte 2,7
	.byte 1,0
	.byte 2,10
	.byte 6,'T
	.byte 'i,'t
	.byte 'l,'e
	.byte 0,0
	.byte 0
	.dbsym e Parameter32_Message _Parameter32_Message A[19:19]kc
_Response32_Message::
	.byte 0,3
	.byte 2,59
	.byte 42,'T
	.byte 'h,'e
	.byte 32,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 32,'P
	.byte 'r,'o
	.byte 'c,'e
	.byte 's,'s
	.byte 'o,'r
	.byte 32,'i
	.byte 's,32
	.byte 'l,'i
	.byte 'm,'i
	.byte 't,'e
	.byte 'd,32
	.byte 't,'o
	.byte 32,'f
	.byte 'o,'u
	.byte 'r,32
	.byte 'i,'n
	.byte 'p,'u
	.byte 't,'s
	.byte 32,'a
	.byte 't,32
	.byte 'o,'n
	.byte 'e,32
	.byte 't,'i
	.byte 'm,'e
	.byte 0
	.dbsym e Response32_Message _Response32_Message A[63:63]kc
_Parameter33_Message::
	.byte 0,3
	.byte 3,237
	.byte 2,12
	.byte 16,1
	.byte 0,7
	.byte 7,'S
	.byte 'o,'u
	.byte 'r,'c
	.byte 'e,0
	.byte 2,223
	.byte 11,0
	.byte 0,9
	.byte 'N,'o
	.byte 32,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 0,0
	.byte 1,21
	.byte 'E,'x
	.byte 't,'e
	.byte 'r,'n
	.byte 'a,'l
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,49
	.byte 0,0
	.byte 2,21
	.byte 'E,'x
	.byte 't,'e
	.byte 'r,'n
	.byte 'a,'l
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,50
	.byte 0,0
	.byte 3,19
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,49
	.byte 32,32
	.byte 0,0
	.byte 4,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,50
	.byte 0,0
	.byte 5,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,51
	.byte 0,0
	.byte 6,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,52
	.byte 0,0
	.byte 7,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,53
	.byte 0,0
	.byte 8,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,54
	.byte 0,0
	.byte 9,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,55
	.byte 0,0
	.byte 10,17
	.byte 'E,'m
	.byte 'b,'e
	.byte 'd,'d
	.byte 'e,'d
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,56
	.byte 0
	.dbsym e Parameter33_Message _Parameter33_Message A[243:243]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_Response33_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 3,8
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Response33_Message _Response33_Message A[20:20]c
_Receive33_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 3,8
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Receive33_Message _Receive33_Message A[20:20]c
	.area lit(rom, con, rel)
_Parameter34_Message::
	.byte 0,3
	.byte 4,25
	.byte 2,12
	.byte 16,1
	.byte 0,5
	.byte 10,'G
	.byte 'a,'i
	.byte 'n,32
	.byte 40,'d
	.byte 'B,41
	.byte 0,1
	.byte 6,255
	.byte 241,0
	.byte 15,0
	.byte 1
	.dbsym e Parameter34_Message _Parameter34_Message A[29:29]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_Response34_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 4,8
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Response34_Message _Response34_Message A[20:20]c
_Receive34_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 4,8
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Receive34_Message _Receive34_Message A[20:20]c
	.area lit(rom, con, rel)
_Parameter35_Message::
	.byte 0,3
	.byte 5,43
	.byte 2,12
	.byte 16,1
	.byte 0,13
	.byte 16,'A
	.byte 'u,'d
	.byte 'i,'o
	.byte 32,'P
	.byte 'r,'o
	.byte 'c,'e
	.byte 's,'s
	.byte 'o,'r
	.byte 0,2
	.byte 14,2
	.byte 0,0
	.byte 4,'O
	.byte 'u,'t
	.byte 0,0
	.byte 1,3
	.byte 'I,'n
	.byte 0
	.dbsym e Parameter35_Message _Parameter35_Message A[43:43]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_Response35_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 5,16
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Response35_Message _Response35_Message A[20:20]c
_Receive35_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 5,16
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e Receive35_Message _Receive35_Message A[20:20]c
_agc_input_count::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e agc_input_count _agc_input_count c
	.area lit(rom, con, rel)
_Parameter31A_Message::
	.byte 0,3
	.byte 26,239
	.byte 2,2
	.byte 2,1
	.byte 0,7
	.byte 8,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,49
	.byte 0,2
	.byte 223,11
	.byte 0,0
	.byte 9,'N
	.byte 'o,'t
	.byte 32,'U
	.byte 's,'e
	.byte 'd,0
	.byte 0,1
	.byte 23,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,32
	.byte 32,0
	.byte 0,2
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
	.byte 0,3
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,0
	.byte 0,4
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,0
	.byte 0,5
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 51,0
	.byte 0,6
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 52,0
	.byte 0,7
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 53,0
	.byte 0,8
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 54,0
	.byte 0,9
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 55,0
	.byte 0,10
	.byte 17,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 56,0
	.dbsym e Parameter31A_Message _Parameter31A_Message A[244:244]kc
_Parameter31B_Message::
	.byte 0,3
	.byte 27,35
	.byte 2,2
	.byte 2,1
	.byte 0,3
	.byte 20,'T
	.byte 'a,'r
	.byte 'g,'e
	.byte 't,32
	.byte 'L,'e
	.byte 'v,'e
	.byte 'l,32
	.byte 40,'d
	.byte 'B,'F
	.byte 'S,41
	.byte 0,1
	.byte 6,255
	.byte 216,0
	.byte 0,0
	.byte 1
	.dbsym e Parameter31B_Message _Parameter31B_Message A[39:39]kc
_Parameter31C_Message::
	.byte 0,3
	.byte 28,27
	.byte 2,2
	.byte 2,1
	.byte 0,3
	.byte 12,'R
	.byte 'a,'t
	.byte 'i,'o
	.byte 32,40
	.byte 'x,58
	.byte 49,41
	.byte 0,1
	.byte 6,0
	.byte 1,0
	.byte 12,0
	.byte 1
	.dbsym e Parameter31C_Message _Parameter31C_Message A[31:31]kc
_Parameter31D_Message::
	.byte 0,3
	.byte 29,26
	.byte 2,2
	.byte 2,1
	.byte 0,3
	.byte 11,'R
	.byte 'a,'n
	.byte 'g,'e
	.byte 32,40
	.byte 'd,'B
	.byte 41,0
	.byte 1,6
	.byte 0,2
	.byte 0,24
	.byte 0,1
	.dbsym e Parameter31D_Message _Parameter31D_Message A[30:30]kc
_Parameter31E_Message::
	.byte 0,3
	.byte 30,'K
	.byte 2,2
	.byte 2,1
	.byte 0,10
	.byte 17,'T
	.byte 'h,'r
	.byte 'e,'s
	.byte 'h,'o
	.byte 'l,'d
	.byte 32,40
	.byte 'd,'B
	.byte 'F,'S
	.byte 41,0
	.byte 2,50
	.byte 7,0
	.byte 0,4
	.byte 45,52
	.byte 48,0
	.byte 0,1
	.byte 4,45
	.byte 52,53
	.byte 0,0
	.byte 2,4
	.byte 45,53
	.byte 48,0
	.byte 0,3
	.byte 4,45
	.byte 53,53
	.byte 0,0
	.byte 4,4
	.byte 45,54
	.byte 48,0
	.byte 0,5
	.byte 4,45
	.byte 54,53
	.byte 0,0
	.byte 6,4
	.byte 45,55
	.byte 48,0
	.dbsym e Parameter31E_Message _Parameter31E_Message A[80:80]kc
_Parameter31F_Message::
	.byte 0,3
	.byte 31,27
	.byte 2,2
	.byte 2,1
	.byte 0,3
	.byte 12,'P
	.byte 'e,'a
	.byte 'k,32
	.byte 40,'d
	.byte 'B,'F
	.byte 'S,41
	.byte 0,1
	.byte 6,255
	.byte 244,0
	.byte 0,0
	.byte 1
	.dbsym e Parameter31F_Message _Parameter31F_Message A[31:31]kc
_Parameter323_Message::
	.byte 0,3
	.byte 35,45
	.byte 2,2
	.byte 2,1
	.byte 0,7
	.byte 19,'T
	.byte 'y,'p
	.byte 'e,32
	.byte 'o,'f
	.byte 32,'P
	.byte 'r,'o
	.byte 'c,'e
	.byte 's,'s
	.byte 'i,'n
	.byte 'g,0
	.byte 2,19
	.byte 2,0
	.byte 0,4
	.byte 'A,'G
	.byte 'C,0
	.byte 0,1
	.byte 8,'L
	.byte 'e,'v
	.byte 'e,'l
	.byte 'e,'r
	.byte 0
	.dbsym e Parameter323_Message _Parameter323_Message A[51:51]kc
_Parameter330_Message::
	.byte 0,3
	.byte 48,40
	.byte 2,2
	.byte 2,1
	.byte 0,13
	.byte 17,'M
	.byte 'e,'t
	.byte 'a,'d
	.byte 'a,'t
	.byte 'a,32
	.byte 'R,'e
	.byte 'm,'o
	.byte 'v,'a
	.byte 'l,0
	.byte 2,14
	.byte 2,0
	.byte 1,4
	.byte 'Y,'e
	.byte 's,0
	.byte 0,0
	.byte 3,'N
	.byte 'o,0
	.dbsym e Parameter330_Message _Parameter330_Message A[44:44]kc
_Parameter331_Message::
	.byte 0,3
	.byte 49,48
	.byte 2,2
	.byte 2,1
	.byte 0,13
	.byte 15,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 49,0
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
	.dbsym e Parameter331_Message _Parameter331_Message A[52:52]kc
_Parameter332_Message::
	.byte 0,3
	.byte 50,48
	.byte 2,2
	.byte 2,1
	.byte 0,13
	.byte 15,'E
	.byte 'x,'t
	.byte 'e,'r
	.byte 'n,'a
	.byte 'l,32
	.byte 'A,'E
	.byte 'S,32
	.byte 50,0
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
	.dbsym e Parameter332_Message _Parameter332_Message A[52:52]kc
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_group_sel1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e group_sel1 _group_sel1 c
_group_sel2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e group_sel2 _group_sel2 c
_cascade::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e cascade _cascade c
_aes1_output::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes1_output _aes1_output c
_aes2_output::
	.blkb 1
	.area idata
	.byte 2
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes2_output _aes2_output c
_aes3_output::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes3_output _aes3_output c
_aes4_output::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes4_output _aes4_output c
_aes5_output::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes5_output _aes5_output c
_aes6_output::
	.blkb 1
	.area idata
	.byte 6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes6_output _aes6_output c
_aes7_output::
	.blkb 1
	.area idata
	.byte 7
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes7_output _aes7_output c
_aes8_output::
	.blkb 1
	.area idata
	.byte 8
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes8_output _aes8_output c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_aes1_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes1_lock _aes1_lock c
_aes2_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes2_lock _aes2_lock c
_aes3_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes3_lock _aes3_lock c
_aes4_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes4_lock _aes4_lock c
_aes5_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes5_lock _aes5_lock c
_aes6_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes6_lock _aes6_lock c
_aes7_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes7_lock _aes7_lock c
_aes8_lock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes8_lock _aes8_lock c
_aes_lock1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes_lock1 _aes_lock1 c
_aes_lock2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes_lock2 _aes_lock2 c
_aes1_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes1_output_trimH _aes1_output_trimH c
_aes2_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes2_output_trimH _aes2_output_trimH c
_aes3_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes3_output_trimH _aes3_output_trimH c
_aes4_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes4_output_trimH _aes4_output_trimH c
_aes5_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes5_output_trimH _aes5_output_trimH c
_aes6_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes6_output_trimH _aes6_output_trimH c
_aes7_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes7_output_trimH _aes7_output_trimH c
_aes8_output_trimH::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes8_output_trimH _aes8_output_trimH c
_aes1_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes1_output_trimL _aes1_output_trimL c
_aes2_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes2_output_trimL _aes2_output_trimL c
_aes3_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes3_output_trimL _aes3_output_trimL c
_aes4_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes4_output_trimL _aes4_output_trimL c
_aes5_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes5_output_trimL _aes5_output_trimL c
_aes6_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes6_output_trimL _aes6_output_trimL c
_aes7_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes7_output_trimL _aes7_output_trimL c
_aes8_output_trimL::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes8_output_trimL _aes8_output_trimL c
_paes1_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes1_lock _paes1_lock c
_paes2_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes2_lock _paes2_lock c
_paes3_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes3_lock _paes3_lock c
_paes4_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes4_lock _paes4_lock c
_paes5_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes5_lock _paes5_lock c
_paes6_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes6_lock _paes6_lock c
_paes7_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes7_lock _paes7_lock c
_paes8_lock::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes8_lock _paes8_lock c
_paes_lock1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes_lock1 _paes_lock1 c
_paes_lock2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e paes_lock2 _paes_lock2 c
_psdi_format::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e psdi_format _psdi_format c
_pgroup_sel1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e pgroup_sel1 _pgroup_sel1 c
_pgroup_sel2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e pgroup_sel2 _pgroup_sel2 c
_audio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e audio1 _audio1 c
_audio2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e audio2 _audio2 c
_save_settings_output::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e save_settings_output _save_settings_output c
_save_settings_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e save_settings_input _save_settings_input c
_save_settings_audio::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e save_settings_audio _save_settings_audio c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
_aes1_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes1_output_agc_enabled _aes1_output_agc_enabled c
_aes2_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes2_output_agc_enabled _aes2_output_agc_enabled c
_aes3_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes3_output_agc_enabled _aes3_output_agc_enabled c
_aes4_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes4_output_agc_enabled _aes4_output_agc_enabled c
_aes5_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes5_output_agc_enabled _aes5_output_agc_enabled c
_aes6_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes6_output_agc_enabled _aes6_output_agc_enabled c
_aes7_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes7_output_agc_enabled _aes7_output_agc_enabled c
_aes8_output_agc_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e aes8_output_agc_enabled _aes8_output_agc_enabled c
_target1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e target1 _target1 c
_target2::
	.blkb 1
	.area idata
	.byte 227
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e target2 _target2 c
_ratio1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e ratio1 _ratio1 c
_ratio2::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e ratio2 _ratio2 c
_range1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e range1 _range1 c
_range2::
	.blkb 1
	.area idata
	.byte 12
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e range2 _range2 c
_peak1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e peak1 _peak1 c
_peak2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e peak2 _peak2 c
_threshold::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e threshold _threshold c
_OID_check1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e OID_check1 _OID_check1 c
_OID_check0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e OID_check0 _OID_check0 c
_frame_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbsym e frame_tx _frame_tx c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 554
; // Dashboard.c
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "M6205.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; #include "Dashboard1.h"
; 
; /**************************************************************/
; //    VARIABLES
; /**************************************************************/
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; unsigned char sd, hd, frame_rate_50, frame_rate_60, lock1080, lock720, lock525, lock625, lock50_5994;
; 	
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x01, 0x00, 14, chI, chn, chp, chu, cht, SPACE, chS, chi, chg, chn, cha, chl, chs, NULL};
; //const char MenuName1_Message[] = {0x00, 0x01, 0x02, 17, chA, chu, chd, chi, cho, SPACE, chP, chr, cho, chc, che, chs, chs, chi, chn, chg, NULL};
; const char MenuName1_Message[] = {0x00, 0x01, 0x02, 5, chV, chA, chN, chC, NULL}; 
; const char MenuName2_Message[] = {0x00, 0x01, 0x03, 7, chA, chl, cha, chr, chm, chs, NULL}; 
; //const char MenuName3_Message[] = {0x00, 0x01, 0x01, 4, chA, chG, chC, NULL};
; const char MenuName3_Message[] = {0x00, 0x01, 0x01, 15, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chu, chd, chi, cho, NULL}; 
; 
; 
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02}; 
; const char Menu1OID_Message[] = {0x00, 0x01, 0x00, 4, 0x02, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03};
; //const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 11, 0x03, 0x23, 0x03, 0x1A, 0x03, 0x20, 0x03, 0x21, 0x03, 0x22, 0x03, 0x01B, 0x03, 0x1C, 0x03, 0x1D, 0x03, 0x1F, 0x03, 0x1E, 0x03, 0x0E};
; const char Menu2OID_Message[] = {0x00, 0x01, 0x02, 3, 0x02, 0x0D, 0x02, 0x0E, 0x03, 0x30, 0x03, 0x04, 0x03, 0x05, 0x03, 0x01, 3,6}; 
; const char Menu3OID_Message[] = {0x00, 0x01, 0x03, 2, 0x03, 0x31, 0x03, 0x32, 0x03, 0x12, 0x03, 0x13, 0x03, 0x14, 0x03, 0x15, 0x03, 0x16, 0x03, 0x17, 0x03, 0x18, 0x03, 0x19, 0x03, 0x10, 0x03, 0x11, 0x03, 0x0D}; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 8, 0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09, 0x02, 0x0A, 0x02, 0x0B, 0x02, 0x0C, 0x03, 0x01, 0x03, 0x03, 0x03, 0x04, 0x03, 0x05, 0x03, 0x02}; 
; 
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; #ifdef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 28, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03, 0x02, 0x04, 
; 							0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,
; 							0x02, 0x0B, 0x02, 0x0C, 0x03, 0x01, 0x03, 0x05, 0x03, 0x03, 0x03, 0x04,
; 							0x03, 0x1B, 0x03, 0x1F,	0x03, 0x1D,	0x03, 0x1E, 0x03, 0x1C, 0x03, 0x23,	
; 							0x03, 0x02}; 
; #endif
; 
; #ifndef SHUFFLE
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 21, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
; 							0x01, 0x06, 0x01, 0x04, 0x02, 0x01, 0x02, 0x02, 0x02, 0x03,  
; 							0x02, 0x05, 0x02, 0x06, 0x02, 0x07, 0x02, 0x08, 0x02, 0x09,	0x02, 0x0A,
; 							0x02, 0x0B, 0x02, 0x0C, 0x02, 0x0D, 0x03, 0x30, 0x02, 0x0E, 
; 							0x03, 0x31, 0x03, 0x32}; 
; #endif
; 							
; const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO5, chC, NULL};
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
; // SDI FORMAT
; const char Parameter21_Message[] = {0x00, 0x02, 0x01, 38, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 4, chS, chD, chI, NULL,
; 							ALARM_TABLE, 25, 3, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 3, chS, chD, NULL, 
; 							0x02, 0x00, 3, chH, chD, NULL};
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
; // AES1
; const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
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
; const char Parameter23A_Message[] = {0x00, 0x02, 0x03, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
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
; // Embedded AES1
; const char Parameter25_Message[] = {0x00, 0x02, 0x05, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // Embedded AES2 
; const char Parameter26_Message[] = {0x00, 0x02, 0x06, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // Embedded AES3
; const char Parameter27_Message[] = {0x00, 0x02, 0x07, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // Embedded AES4 
; const char Parameter28_Message[] = {0x00, 0x02, 0x08, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; // Embedded AES5
; const char Parameter29_Message[] = {0x00, 0x02, 0x09, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // Embedded AES6 
; const char Parameter2A_Message[] = {0x00, 0x02, 0x0A, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; // Embedded AES7
; const char Parameter2B_Message[] = {0x00, 0x02, 0x0B, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // Embedded AES8 
; const char Parameter2C_Message[] = {0x00, 0x02, 0x0C, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; // VANC DETECTED
; char Parameter2D_Message[] = {0x00, 0x02, 0x0D, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 5, chV, chA, chN, chC, NULL, 
; 							ALARM_TABLE, 29, 2, 
; 							0x00, 0x02, 13, chN, cho, cht, SPACE, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							0x01, 0x00, 9, chD, che, cht, che, chc, cht, che, chd, NULL, 
; 							};
; 
; // VANC LINE NUMBER
; unsigned char line_number_MSB = 0, line_number_LSB = 0;
; 
; const char Parameter2E_Message[] = {0x00, 0x02, 0x0E, 26, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 17, chV, chA, chN, chC, SPACE, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; char Response2E_Message[] = {0x00, 0x02, 0x0E, 15, chL, chi, chn, che, SPACE, chN, chu, chm, chb, che, chr, SPACE, 0x30, 0x30, NULL};
; 
; 							
; // READ-WRITE PARAMETERS
; /*const char Parameter33_Message[] = {0x00, 0x03, 0x03, 250, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x02, WIDGET_RADIO, 18, chE, chm, chb, che, chd, chd, che, chd, SPACE, chO, chu, cht, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 223, 11, 
; 							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL, 
; 							
; 							0x00, 0x01, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							0x00, 0x02, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							
; 							0x00, 0x03, 19, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, SPACE, NULL, 
; 							0x00, 0x04, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							0x00, 0x05, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
; 							0x00, 0x06, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
; 							0x00, 0x07, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
; 							0x00, 0x08, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
; 							0x00, 0x09, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
; 							0x00, 0x0A, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
; 							};
; */
; #ifdef SHUFFLE
; // Header
; const char Parameter31_Message[] = {0x00, 0x03, 0x01, 130, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_ARRAY_HEADER_VERTICAL, 8, chC, chh, cha, chn, chn, che, chl, NULL, 
; 							CHOICE_CONSTRAINT, 113, 8, 
; 							0x00, 0x00, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO1, NULL, 
; 							0x00, 0x01, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO2, NULL, 
; 							0x00, 0x02, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO3, NULL, 
; 							0x00, 0x03, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO4, NULL, 
; 							0x00, 0x04, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO5, NULL, 
; 							0x00, 0x05, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO6, NULL, 
; 							0x00, 0x06, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO7, NULL, 
; 							0x00, 0x07, 11, chE, chm, chb, chd, SPACE, chO, chu, cht, SPACE, NO8, NULL, 
; 							};
; #endif
; 
; const char Response31_Message[] = {0x00, 0x03, 0x01, 8,  
; 							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
; 							0x00, 0x06, 0x00, 0x07,
; 							};
; 
; // Manufacturer Name
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TITLE_HEADER, 6, chT, chi, cht, chl, che, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response32_Message[] = {0x00, 0x03, 0x02, 59, ASTERISK, chT, chh, che, SPACE, chA, chu, chd, chi, cho, SPACE,
; 	  	   					chP, chr, cho, chc, che, chs, chs, cho, chr, SPACE, chi, chs, SPACE, chl, chi, chm, chi, cht, che, chd, SPACE, 
; 							cht, cho, SPACE, chf, cho, chu, chr, SPACE, chi, chn, chp, chu, cht, chs, SPACE, cha, cht,
; 							SPACE, cho, chn, che, SPACE, cht, chi, chm, che, NULL};
; 
; // EMBEDDED AES1
; const char Parameter33_Message[] = {0x00, 0x03, 0x03, 237, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 7, chS, cho, chu, chr, chc, che, NULL, 
; 							CHOICE_CONSTRAINT, 223, 11, 
; 							0x00, 0x00, 9, chN, cho, SPACE, chA, chu, chd, chi, cho, NULL, 
; 							
; 							0x00, 0x01, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							0x00, 0x02, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							
; 							0x00, 0x03, 19, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, SPACE, NULL, 
; 							0x00, 0x04, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							0x00, 0x05, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
; 							0x00, 0x06, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
; 							0x00, 0x07, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
; 							0x00, 0x08, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
; 							0x00, 0x09, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
; 							0x00, 0x0A, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
; 							};
; 							
; char Response33_Message[] = {0x00, 0x03, 0x03, 8,  
; 							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
; 							0x00, 0x06, 0x00, 0x07,
; 							};
; 
; char Receive33_Message[] = {0x00, 0x03, 0x03, 8,  
; 							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
; 							0x00, 0x06, 0x00, 0x07,
; 							};
; 							
; // AES1 Input Trim 
; const char Parameter34_Message[] = {0x00, 0x03, 0x04, 25, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_SPINNER,
; 							10, chG, cha, chi, chn, SPACE, OPEN_BRACKET, chd, chB, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0xFF, 0xF1, 0x00, 15, 0x00, 1};
; 
; char Response34_Message[] = {0x00, 0x03, 0x04, 8,  
; 							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
; 							0x00, 0x06, 0x00, 0x07,
; 							};
; char Receive34_Message[] = {0x00, 0x03, 0x04, 8,  
; 							0x00, 0x00, 0x00, 0x01, 0x00, 0x02, 0x00, 0x03, 0x00, 0x04, 0x00, 0x05,
; 							0x00, 0x06, 0x00, 0x07,
; 							};
; 
; // AGC input
; const char Parameter35_Message[] = {0x00, 0x03, 0x05, 43, 0x02, INT16_ARRAY_TYPE, 16, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 16, chA, chu, chd, chi, cho, SPACE, 
; 							chP, chr, cho, chc, che, chs, chs, cho, chr, NULL, 
; 							CHOICE_CONSTRAINT, 14, 2, 
; 							0x00, 0x00, 4, chO, chu, cht, NULL, 
; 							0x00, 0x01, 3, chI, chn, NULL, 
; 							};
; char Response35_Message[] = {0x00, 0x03, 0x05, 16,  
; 							0x00, 0x00, 0x00, 0x00, 0,0,0,0,0,0,0,0,0,0,0,0
; 							};
; 
; char Receive35_Message[] = {0x00, 0x03, 0x05, 16,  
; 							0x00, 0x00, 0x00, 0x00, 0,0,0,0,0,0,0,0,0,0,0,0
; 							};
; 							
; unsigned char agc_input_count = 0;
; #ifdef SAVE_SETTINGS_ENABLED
; // SET AND SAVE 
; const char Parameter3C_Message[] = {0x00};
; // SET AND SAVE 
; const char Parameter3D_Message[] = {0x00};
; // SET AND SAVE 
; const char Parameter3E_Message[] = {0x00};
; #endif
; 		
; // AGC input
; const char Parameter31A_Message[] = {0x00, 0x03, 0x1A, 239, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 8, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 223, 11, 
; 							0x00, 0x00, 9, chN, cho, cht, SPACE, chU, chs, che, chd, NULL, 
; 							
; 							0x00, 0x01, 23, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, SPACE, NULL, 
; 							0x00, 0x02, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							
; 							0x00, 0x03, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							0x00, 0x04, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							0x00, 0x05, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO3, NULL, 
; 							0x00, 0x06, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO4, NULL, 
; 							0x00, 0x07, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO5, NULL, 
; 							0x00, 0x08, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO6, NULL, 
; 							0x00, 0x09, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO7, NULL, 
; 							0x00, 0x0A, 17, chE, chm, chb, che, chd, chd, che, chd, SPACE, chI, chn, chp, chu, cht, SPACE, NO8, NULL, 
; 							};
; 
; // Target Level 
; const char Parameter31B_Message[] = {0x00, 0x03, 0x1b, 35, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
; 							20, chT, cha, chr, chg, che, cht, SPACE, chL, che, chv, che, chl, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0xFF, 0xD8, 0x00, 0, 0x00, 1};
; 
; // Ratio Level 
; const char Parameter31C_Message[] = {0x00, 0x03, 0x1c, 27, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
; 							12, chR, cha, cht, chi, cho, SPACE, OPEN_BRACKET, chx, COLON, NO1, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0, 1, 0x00, 12, 0x00, 1};
; 
; // Range 
; const char Parameter31D_Message[] = {0x00, 0x03, 0x1d, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
; 							11, chR, cha, chn, chg, che, SPACE, OPEN_BRACKET, chd, chB, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0, 2, 0x00, 24, 0x00, 1};
; 
; // Threshold 
; const char Parameter31E_Message[] = {0x00, 0x03, 0x1E, 75, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO_VERTICAL, 
; 							17, chT, chh, chr, che, chs, chh, cho, chl, chd, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
; 							CHOICE_CONSTRAINT, 50, 7, 
; 							0x00, 0x00, 4, DASH, NO4, NO0, NULL,
; 							0x00, 0x01, 4, DASH, NO4, NO5, NULL,
; 							0x00, 0x02, 4, DASH, NO5, NO0, NULL,
; 							0x00, 0x03, 4, DASH, NO5, NO5, NULL,
; 							0x00, 0x04, 4, DASH, NO6, NO0, NULL,
; 							0x00, 0x05, 4, DASH, NO6, NO5, NULL,
; 							0x00, 0x06, 4, DASH, NO7, NO0, NULL,
; 							};
; 		
; // Range 
; const char Parameter31F_Message[] = {0x00, 0x03, 0x1F, 27, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_SLIDER_HORIZONTAL, 
; 							12, chP, che, cha, chk, SPACE, OPEN_BRACKET, chd, chB, chF, chS, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0xFF, 0xF4, 0x00, 0, 0x00, 1};
; // Type of Processing
; const char Parameter323_Message[] = {0x00, 0x03, 0x23, 45, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 19, chT, chy, chp, che, SPACE, cho, chf, SPACE, chP, chr, cho, chc, che, chs, chs, chi, chn, chg, NULL, 
; 							CHOICE_CONSTRAINT, 19, 2, 
; 							0x00, 0x00, 4, chA, chG, chC, NULL, 
; 							0x00, 0x01, 8, chL, che, chv, che, chl, che, chr, NULL, 
; 							};
; 
; // Metadata Removal
; const char Parameter330_Message[] = {0x00, 0x03, 0x30, 40, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 17, chM, che, cht, cha, chd, cha, cht, cha, SPACE, chR, che, chm, cho, chv, cha, chl, NULL, 
; 							CHOICE_CONSTRAINT, 14, 2, 
; 							0x00, 0x01, 4, chY, che, chs, NULL, 
; 							0x00, 0x00, 3, chN, cho, NULL, 
; 							};
; 
; // AES1 Alarm
; const char Parameter331_Message[] = {0x00, 0x03, 0x31, 48, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 15, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							};
; 
; // AES2 Alarm
; const char Parameter332_Message[] = {0x00, 0x03, 0x32, 48, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_BUTTON_TOGGLE, 15, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							};
; 							
; MultiFrameMessage Parameter21, Parameter22A, Parameter23A, Parameter22B, Parameter23B, Parameter24;
; MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
; MultiFrameMessage Parameter2B, Parameter2C;
; MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35;
; MultiFrameMessage Parameter3C, Parameter3D, Parameter3E;
; MultiFrameMessage Parameter31A, Parameter31B, Parameter31C, Parameter31D, Parameter31E;
; MultiFrameMessage Parameter31F;
; MultiFrameMessage Parameter323;
; 
; MultiFrameMessage Parameter2D, Parameter330, Parameter331, Parameter332, Parameter2E, Response2E;
; 
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
; MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
; MultiFrameMessage ParameterProduct, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; MultiFrameMessage Response31, Response32, Response33, Response34, Response35;
; MultiFrameMessage Receive31, Receive32, Receive33, Receive34, Receive35;
; 
; unsigned char group_sel1 = 0, group_sel2 = 0;
; unsigned char cascade=0, aes1_output=1, aes2_output=2, aes3_output=3, aes4_output=4;
; unsigned char aes5_output=5, aes6_output=6, aes7_output=7, aes8_output=8;
; 
; unsigned char parameter_change = NO;
; unsigned char parameter_tx_complete = YES;
; unsigned char parameter_refresh = NO;
; unsigned char aes1_lock=0, aes2_lock=0, aes3_lock=0, aes4_lock=0;
; unsigned char aes5_lock=0, aes6_lock=0, aes7_lock=0, aes8_lock=0;
; unsigned char aes_lock1=0, aes_lock2=0;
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
; unsigned char vanc_detected, metadata_removal;
; 
; /***************************************************************/
; //    PROTOTYPES
; /***************************************************************/
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void CAN_TX_TIMER(void);
; 
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 555
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X17
	xjmp L6
X17:
X0:
	.dbline 555
	.dbline 556
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L8
X1:
	.dbline 556
	.dbline 557
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,6
	sts _parameter_refresh,R24
	.dbline 558
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 559
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 560
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 561
; 	   }
	xjmp L9
L8:
	.dbline 562
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L10
X2:
	.dbline 562
	.dbline 563
;  	   parameter_refresh = AES2_LOCK;
	ldi R24,7
	sts _parameter_refresh,R24
	.dbline 564
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 565
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 566
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 567
; 	   }
	xjmp L11
L10:
	.dbline 568
;     else if (paes1_alarm != aes1_alarm){
	lds R2,_aes1_alarm
	lds R3,_paes1_alarm
	cp R3,R2
	breq L12
X3:
	.dbline 568
	.dbline 569
; 	   parameter_refresh = AES1_LOCK_PARAM;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 570
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 571
; 	   paes1_alarm = aes1_alarm;
	sts _paes1_alarm,R2
	.dbline 572
; 	   }
	xjmp L13
L12:
	.dbline 573
; 	else if (paes2_alarm != aes2_alarm){
	lds R2,_aes2_alarm
	lds R3,_paes2_alarm
	cp R3,R2
	breq L14
X4:
	.dbline 573
	.dbline 574
; 	   parameter_refresh = AES2_LOCK_PARAM;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 575
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 576
; 	   paes2_alarm = aes2_alarm;
	sts _paes2_alarm,R2
	.dbline 577
; 	   }
	xjmp L15
L14:
	.dbline 578
; 	else if (aes_lock1 != paes_lock1){
	lds R2,_paes_lock1
	lds R3,_aes_lock1
	cp R3,R2
	breq L16
X5:
	.dbline 578
	.dbline 579
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 580
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 581
; 	   paes_lock1 = aes_lock1;
	mov R2,R3
	sts _paes_lock1,R2
	.dbline 582
; 	   }
	xjmp L17
L16:
	.dbline 583
;  	else if (aes_lock2 != paes_lock2){
	lds R2,_paes_lock2
	lds R3,_aes_lock2
	cp R3,R2
	breq L18
X6:
	.dbline 583
	.dbline 584
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 585
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 586
; 	   paes_lock2 = aes_lock2;
	mov R2,R3
	sts _paes_lock2,R2
	.dbline 587
; 	   }
	xjmp L19
L18:
	.dbline 588
;  	else if (aes3_lock != paes3_lock){
	lds R2,_paes3_lock
	lds R3,_aes3_lock
	cp R3,R2
	breq L20
X7:
	.dbline 588
	.dbline 589
;  	   parameter_refresh = AES3_LOCK;
	ldi R24,8
	sts _parameter_refresh,R24
	.dbline 590
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 591
; 	   paes3_lock = aes3_lock;
	mov R2,R3
	sts _paes3_lock,R2
	.dbline 592
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 593
; 	   }
	xjmp L21
L20:
	.dbline 594
;  	else if (aes4_lock != paes4_lock){
	lds R2,_paes4_lock
	lds R3,_aes4_lock
	cp R3,R2
	breq L22
X8:
	.dbline 594
	.dbline 595
;  	   parameter_refresh = AES4_LOCK;
	ldi R24,9
	sts _parameter_refresh,R24
	.dbline 596
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 597
; 	   paes4_lock = aes4_lock;
	mov R2,R3
	sts _paes4_lock,R2
	.dbline 598
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 599
; 	   }
	xjmp L23
L22:
	.dbline 600
;     else if (aes5_lock != paes5_lock){
	lds R2,_paes5_lock
	lds R3,_aes5_lock
	cp R3,R2
	breq L24
X9:
	.dbline 600
	.dbline 601
;  	   parameter_refresh = AES5_LOCK;
	ldi R24,10
	sts _parameter_refresh,R24
	.dbline 602
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 603
; 	   paes5_lock = aes5_lock;
	mov R2,R3
	sts _paes5_lock,R2
	.dbline 604
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 605
; 	   }
	xjmp L25
L24:
	.dbline 606
;  	else if (aes6_lock != paes6_lock){
	lds R2,_paes6_lock
	lds R3,_aes6_lock
	cp R3,R2
	breq L26
X10:
	.dbline 606
	.dbline 607
;  	   parameter_refresh = AES6_LOCK;
	ldi R24,11
	sts _parameter_refresh,R24
	.dbline 608
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 609
; 	   paes6_lock = aes6_lock;
	mov R2,R3
	sts _paes6_lock,R2
	.dbline 610
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 611
; 	   }
	xjmp L27
L26:
	.dbline 612
;     else if (aes7_lock != paes7_lock){
	lds R2,_paes7_lock
	lds R3,_aes7_lock
	cp R3,R2
	breq L28
X11:
	.dbline 612
	.dbline 613
;  	   parameter_refresh = AES7_LOCK;
	ldi R24,12
	sts _parameter_refresh,R24
	.dbline 614
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 615
; 	   paes7_lock = aes7_lock;
	mov R2,R3
	sts _paes7_lock,R2
	.dbline 616
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 617
; 	   }
	xjmp L29
L28:
	.dbline 618
;  	else if (aes8_lock != paes8_lock){
	lds R2,_paes8_lock
	lds R3,_aes8_lock
	cp R3,R2
	breq L30
X12:
	.dbline 618
	.dbline 619
;  	   parameter_refresh = AES8_LOCK;
	ldi R24,13
	sts _parameter_refresh,R24
	.dbline 620
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 621
; 	   paes8_lock = aes8_lock;
	mov R2,R3
	sts _paes8_lock,R2
	.dbline 622
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 623
; 	   }
	xjmp L31
L30:
	.dbline 624
;     else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L32
X13:
	.dbline 624
	.dbline 625
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 626
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 627
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 628
; 	   }
	xjmp L33
L32:
	.dbline 630
; 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L34
X14:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L34
X15:
	.dbline 630
	.dbline 631
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brne L36
X16:
	.dbline 632
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L37
L36:
	.dbline 634
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L37:
	.dbline 635
; 	   }
L34:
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
L13:
L11:
L9:
	.dbline 636
;  	}
L6:
	.dbline -2
L5:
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
	.dbline 643
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 648
;    unsigned char temp;
;    
;    //*(ParamBoardRev_Message+8) = board_revision;
;       
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 649
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 650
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
	.dbline 652
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 653
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 654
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
	.dbline 656
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,18
	.dbline 657
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 658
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
	.dbline 660
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,9
	.dbline 661
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 662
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
	.dbline 664
;    
;    temp = sizeof(MenuName2_Message);
	ldi R20,11
	.dbline 665
;    MenuName2.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName2+1,R3
	sts _MenuName2,R2
	.dbline 666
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
	.dbline 668
;    
;    temp = sizeof(MenuName3_Message);
	ldi R20,19
	.dbline 669
;    MenuName3.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName3+1,R3
	sts _MenuName3,R2
	.dbline 670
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
	.dbline 672
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 673
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 674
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
	.dbline 676
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 677
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 678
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
	.dbline 680
; 
;    WDR();
	wdr
	.dbline 682
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,12
	.dbline 683
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 684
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
	.dbline 686
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,18
	.dbline 687
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 688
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
	.dbline 690
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,30
	.dbline 691
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 692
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
	.dbline 694
; 
;    temp = sizeof(Menu4OID_Message);
	.dbline 695
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 696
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
	.dbline 698
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,46
	.dbline 699
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 700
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
	.dbline 702
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,42
	.dbline 703
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 704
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
	.dbline 706
;    
;    temp = sizeof(Parameter22A_Message);
	ldi R20,99
	.dbline 707
;    Parameter22A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22A+1,R3
	sts _Parameter22A,R2
	.dbline 708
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
	.dbline 710
;    
;    temp = sizeof(Parameter23A_Message);
	.dbline 711
;    Parameter23A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23A+1,R3
	sts _Parameter23A,R2
	.dbline 712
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
	.dbline 714
;    
;    temp = sizeof(Parameter22B_Message);
	.dbline 715
;    Parameter22B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22B+1,R3
	sts _Parameter22B,R2
	.dbline 716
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
	.dbline 718
;    
;    temp = sizeof(Parameter23B_Message);
	.dbline 719
;    Parameter23B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23B+1,R3
	sts _Parameter23B,R2
	.dbline 720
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
	.dbline 722
;    
;    temp = sizeof(Parameter24_Message);
	ldi R20,84
	.dbline 723
;    Parameter24.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24+1,R3
	sts _Parameter24,R2
	.dbline 724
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
	.dbline 726
;    
;    temp = sizeof(Parameter25_Message);
	ldi R20,95
	.dbline 727
;    Parameter25.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter25+1,R3
	sts _Parameter25,R2
	.dbline 728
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
	.dbline 730
;    
;    temp = sizeof(Parameter26_Message);
	.dbline 731
;    Parameter26.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter26+1,R3
	sts _Parameter26,R2
	.dbline 732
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
	.dbline 734
;    
;    temp = sizeof(Parameter27_Message);
	.dbline 735
;    Parameter27.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter27+1,R3
	sts _Parameter27,R2
	.dbline 736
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
	.dbline 738
;    
;    temp = sizeof(Parameter28_Message);
	.dbline 739
;    Parameter28.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter28+1,R3
	sts _Parameter28,R2
	.dbline 740
;    Parameter28.CRC = getMessageCrc(Parameter28_Message, Parameter28.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter28
	lds R19,_Parameter28+1
	ldi R16,<_Parameter28_Message
	ldi R17,>_Parameter28_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter28+2+1,R11
	sts _Parameter28+2,R10
	.dbline 742
;   
;    temp = sizeof(Parameter29_Message);
	.dbline 743
;    Parameter29.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter29+1,R3
	sts _Parameter29,R2
	.dbline 744
;    Parameter29.CRC = getMessageCrc(Parameter29_Message, Parameter29.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter29
	lds R19,_Parameter29+1
	ldi R16,<_Parameter29_Message
	ldi R17,>_Parameter29_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter29+2+1,R11
	sts _Parameter29+2,R10
	.dbline 746
;   
;    temp = sizeof(Parameter2A_Message);
	.dbline 747
;    Parameter2A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2A+1,R3
	sts _Parameter2A,R2
	.dbline 748
;    Parameter2A.CRC = getMessageCrc(Parameter2A_Message, Parameter2A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2A
	lds R19,_Parameter2A+1
	ldi R16,<_Parameter2A_Message
	ldi R17,>_Parameter2A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2A+2+1,R11
	sts _Parameter2A+2,R10
	.dbline 750
;    
;    WDR();
	wdr
	.dbline 752
;    
;    temp = sizeof(Parameter2B_Message);
	.dbline 753
;    Parameter2B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2B+1,R3
	sts _Parameter2B,R2
	.dbline 754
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
	.dbline 756
; 
;    temp = sizeof(Parameter2C_Message);
	.dbline 757
;    Parameter2C.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2C+1,R3
	sts _Parameter2C,R2
	.dbline 758
;    Parameter2C.CRC = getMessageCrc(Parameter2C_Message, Parameter2C.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2C
	lds R19,_Parameter2C+1
	ldi R16,<_Parameter2C_Message
	ldi R17,>_Parameter2C_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2C+2+1,R11
	sts _Parameter2C+2,R10
	.dbline 766
; 
; #ifdef SHUFFLE
;    temp = sizeof(Parameter31_Message);
;    Parameter31.length = temp;
;    Parameter31.CRC = getMessageCrc(Parameter31_Message, Parameter31.length, 0);
; #endif
;   
;    temp = sizeof(Parameter32_Message);
	ldi R20,19
	.dbline 767
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 768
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
	.dbline 770
;   
;    temp = sizeof(Parameter33_Message);
	ldi R20,243
	.dbline 771
;    Parameter33.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33+1,R3
	sts _Parameter33,R2
	.dbline 772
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
	.dbline 774
;   
;    temp = sizeof(Parameter34_Message);
	ldi R20,29
	.dbline 775
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 776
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
	.dbline 778
;   
;    temp = sizeof(Parameter35_Message);
	ldi R20,43
	.dbline 779
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 780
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
	.dbline 782
;   
;    WDR();
	wdr
	.dbline 798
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
;   
;    temp = sizeof(Parameter31A_Message);
	ldi R20,244
	.dbline 799
;    Parameter31A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31A+1,R3
	sts _Parameter31A,R2
	.dbline 800
;    Parameter31A.CRC = getMessageCrc(Parameter31A_Message, Parameter31A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31A
	lds R19,_Parameter31A+1
	ldi R16,<_Parameter31A_Message
	ldi R17,>_Parameter31A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31A+2+1,R11
	sts _Parameter31A+2,R10
	.dbline 802
;   
;    temp = sizeof(Parameter31B_Message);
	ldi R20,39
	.dbline 803
;    Parameter31B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31B+1,R3
	sts _Parameter31B,R2
	.dbline 804
;    Parameter31B.CRC = getMessageCrc(Parameter31B_Message, Parameter31B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31B
	lds R19,_Parameter31B+1
	ldi R16,<_Parameter31B_Message
	ldi R17,>_Parameter31B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31B+2+1,R11
	sts _Parameter31B+2,R10
	.dbline 806
;   
;    temp = sizeof(Parameter31C_Message);
	ldi R20,31
	.dbline 807
;    Parameter31C.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31C+1,R3
	sts _Parameter31C,R2
	.dbline 808
;    Parameter31C.CRC = getMessageCrc(Parameter31C_Message, Parameter31C.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31C
	lds R19,_Parameter31C+1
	ldi R16,<_Parameter31C_Message
	ldi R17,>_Parameter31C_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31C+2+1,R11
	sts _Parameter31C+2,R10
	.dbline 810
;   
;    temp = sizeof(Parameter31D_Message);
	ldi R20,30
	.dbline 811
;    Parameter31D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31D+1,R3
	sts _Parameter31D,R2
	.dbline 812
;    Parameter31D.CRC = getMessageCrc(Parameter31D_Message, Parameter31D.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31D
	lds R19,_Parameter31D+1
	ldi R16,<_Parameter31D_Message
	ldi R17,>_Parameter31D_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31D+2+1,R11
	sts _Parameter31D+2,R10
	.dbline 814
;    
;    temp = sizeof(Parameter31E_Message);
	ldi R20,80
	.dbline 815
;    Parameter31E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31E+1,R3
	sts _Parameter31E,R2
	.dbline 816
;    Parameter31E.CRC = getMessageCrc(Parameter31E_Message, Parameter31E.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31E
	lds R19,_Parameter31E+1
	ldi R16,<_Parameter31E_Message
	ldi R17,>_Parameter31E_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31E+2+1,R11
	sts _Parameter31E+2,R10
	.dbline 818
;    
;    WDR();
	wdr
	.dbline 820
;    
;    temp = sizeof(Parameter31F_Message);
	ldi R20,31
	.dbline 821
;    Parameter31F.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31F+1,R3
	sts _Parameter31F,R2
	.dbline 822
;    Parameter31F.CRC = getMessageCrc(Parameter31F_Message, Parameter31F.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter31F
	lds R19,_Parameter31F+1
	ldi R16,<_Parameter31F_Message
	ldi R17,>_Parameter31F_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter31F+2+1,R11
	sts _Parameter31F+2,R10
	.dbline 824
;   
;    temp = sizeof(Parameter323_Message);
	ldi R20,51
	.dbline 825
;    Parameter323.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter323+1,R3
	sts _Parameter323,R2
	.dbline 826
;    Parameter323.CRC = getMessageCrc(Parameter323_Message, Parameter323.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter323
	lds R19,_Parameter323+1
	ldi R16,<_Parameter323_Message
	ldi R17,>_Parameter323_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter323+2+1,R11
	sts _Parameter323+2,R10
	.dbline 828
;   
;    temp = sizeof(Parameter330_Message);
	ldi R20,44
	.dbline 829
;    Parameter330.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter330+1,R3
	sts _Parameter330,R2
	.dbline 830
;    Parameter330.CRC = getMessageCrc(Parameter330_Message, Parameter330.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter330
	lds R19,_Parameter330+1
	ldi R16,<_Parameter330_Message
	ldi R17,>_Parameter330_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter330+2+1,R11
	sts _Parameter330+2,R10
	.dbline 832
;    
;    temp = sizeof(Parameter331_Message);
	ldi R20,52
	.dbline 833
;    Parameter331.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter331+1,R3
	sts _Parameter331,R2
	.dbline 834
;    Parameter331.CRC = getMessageCrc(Parameter331_Message, Parameter331.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter331
	lds R19,_Parameter331+1
	ldi R16,<_Parameter331_Message
	ldi R17,>_Parameter331_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter331+2+1,R11
	sts _Parameter331+2,R10
	.dbline 836
;   
;    temp = sizeof(Parameter332_Message);
	.dbline 837
;    Parameter332.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter332+1,R3
	sts _Parameter332,R2
	.dbline 838
;    Parameter332.CRC = getMessageCrc(Parameter332_Message, Parameter332.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter332
	lds R19,_Parameter332+1
	ldi R16,<_Parameter332_Message
	ldi R17,>_Parameter332_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter332+2+1,R11
	sts _Parameter332+2,R10
	.dbline 840
;   
;    temp = sizeof(Parameter2D_Message);
	ldi R20,47
	.dbline 841
;    Parameter2D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2D+1,R3
	sts _Parameter2D,R2
	.dbline 842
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
	.dbline 844
;   
;    temp = sizeof(Parameter2E_Message);
	ldi R20,30
	.dbline 845
;    Parameter2E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2E+1,R3
	sts _Parameter2E,R2
	.dbline 846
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
	.dbline 848
;   
;    temp = sizeof(Response2E_Message);
	ldi R20,19
	.dbline 849
;    Response2E.length = temp;
	mov R2,R20
	clr R3
	sts _Response2E+1,R3
	sts _Response2E,R2
	.dbline 850
;    Response2E.CRC = getMessageCrc1(Response2E_Message, Response2E.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response2E
	lds R19,_Response2E+1
	ldi R16,<_Response2E_Message
	ldi R17,>_Response2E_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response2E+2+1,R11
	sts _Response2E+2,R10
	.dbline 852
;   
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 853
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 854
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
	.dbline 856
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 857
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 858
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
	.dbline 860
;    
;    WDR();
	wdr
	.dbline 862
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 863
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 864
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
	.dbline 866
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 867
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 868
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
	.dbline 870
;    
;    WDR();
	wdr
	.dbline 872
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,54
	.dbline 873
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 874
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
	.dbline 880
;    
; /*   temp = sizeof(ParameterBoard_Message);
;    ParameterBoard.length = temp;
;    ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
;    */
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 881
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 882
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
	.dbline 884
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 885
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 886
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
	.dbline 888
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 889
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 890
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
	.dbline 892
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 893
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 894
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
	.dbline 900
;    
; /*   temp = sizeof(ParamBoardRev_Message);
;    ParamBoardRev.length = temp;
;    ParamBoardRev.CRC = getMessageCrc1(ParamBoardRev_Message, ParamBoardRev.length, 0);
;   	*/
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 901
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 902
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
	.dbline 905
;   
;   
;    temp = sizeof(Response31_Message);
	ldi R20,20
	.dbline 906
;    Response31.length = temp;
	mov R2,R20
	clr R3
	sts _Response31+1,R3
	sts _Response31,R2
	.dbline 907
;    Response31.CRC = getMessageCrc(Response31_Message, Response31.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response31
	lds R19,_Response31+1
	ldi R16,<_Response31_Message
	ldi R17,>_Response31_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response31+2+1,R11
	sts _Response31+2,R10
	.dbline 909
;    
;    temp = sizeof(Response32_Message);
	ldi R20,63
	.dbline 910
;    Response32.length = temp;
	mov R2,R20
	clr R3
	sts _Response32+1,R3
	sts _Response32,R2
	.dbline 911
;    Response32.CRC = getMessageCrc(Response32_Message, Response32.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response32
	lds R19,_Response32+1
	ldi R16,<_Response32_Message
	ldi R17,>_Response32_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Response32+2+1,R11
	sts _Response32+2,R10
	.dbline 913
;    
;    temp = sizeof(Response33_Message);
	ldi R20,20
	.dbline 914
;    Response33.length = temp;
	mov R2,R20
	clr R3
	sts _Response33+1,R3
	sts _Response33,R2
	.dbline 915
;    Response33.CRC = getMessageCrc1(Response33_Message, Response33.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response33
	lds R19,_Response33+1
	ldi R16,<_Response33_Message
	ldi R17,>_Response33_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response33+2+1,R11
	sts _Response33+2,R10
	.dbline 917
;    
;    temp = sizeof(Response34_Message);
	.dbline 918
;    Response34.length = temp;
	mov R2,R20
	clr R3
	sts _Response34+1,R3
	sts _Response34,R2
	.dbline 919
;    Response34.CRC = getMessageCrc1(Response34_Message, Response34.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response34
	lds R19,_Response34+1
	ldi R16,<_Response34_Message
	ldi R17,>_Response34_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response34+2+1,R11
	sts _Response34+2,R10
	.dbline 921
;    
;    temp = sizeof(Response35_Message);
	.dbline 922
;    Response35.length = temp;
	mov R2,R20
	clr R3
	sts _Response35+1,R3
	sts _Response35,R2
	.dbline 923
;    Response35.CRC = getMessageCrc1(Response35_Message, Response35.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Response35
	lds R19,_Response35+1
	ldi R16,<_Response35_Message
	ldi R17,>_Response35_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _Response35+2+1,R11
	sts _Response35+2,R10
	.dbline -2
L38:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 928
;    
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 930
;  		
; 	if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X73
	xjmp L99
X73:
X18:
	.dbline 930
	.dbline 931
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 932
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	breq X74
	xjmp L101
X74:
X19:
	lds R2,_start_parameter_dump
	tst R2
	brne L101
X20:
	.dbline 932
	.dbline 933
; 	   	  COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 934
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 935
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 937
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 938
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 939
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
	.dbline 941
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
	.dbline 942
; 		  start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 944
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 945
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 946
; 	   	  }
	xjmp L100
L101:
	.dbline 947
; 	else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X75
	xjmp L104
X75:
X21:
	.dbline 947
	.dbline 948
;     		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 949
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 951
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 952
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,6
	breq X76
	xjmp L106
X76:
X22:
	.dbline 952
	.dbline 953
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 955
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 956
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
	.dbline 958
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
	.dbline 959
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
	.dbline 961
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
	.dbline 963
; 		 	   // value
; 		 	   if (aes1_alarm == YES){
	lds R24,_aes1_alarm
	cpi R24,1
	breq X77
	xjmp L115
X77:
X23:
	.dbline 963
	.dbline 964
; 			   	  if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L117
X24:
	.dbline 964
	.dbline 965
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
	.dbline 966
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
	.dbline 967
; 			   	  	 }
	xjmp L107
L117:
	.dbline 968
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L123
X25:
	.dbline 968
	.dbline 969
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
	.dbline 970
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
	.dbline 971
; 			   	  	   }
	xjmp L107
L123:
	.dbline 972
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L129
X26:
	.dbline 972
	.dbline 973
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
	.dbline 974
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
	.dbline 975
; 			   	  	   }
	xjmp L107
L129:
	.dbline 976
; 			   	  else{
	.dbline 977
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
	.dbline 978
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
	.dbline 979
; 			   	  	   }
	.dbline 980
; 				  }
	xjmp L107
L115:
	.dbline 981
; 			   else{
	.dbline 982
; 			   	  if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L139
X27:
	.dbline 982
	.dbline 983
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
	.dbline 984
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
	.dbline 985
; 			   	  	 }
	xjmp L107
L139:
	.dbline 986
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L145
X28:
	.dbline 986
	.dbline 987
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
	.dbline 988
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
	.dbline 989
; 			   	  	   }
	xjmp L107
L145:
	.dbline 990
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L151
X29:
	.dbline 990
	.dbline 991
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
	.dbline 992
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
	.dbline 993
; 			   	  	   }
	xjmp L107
L151:
	.dbline 994
; 			   	  else{
	.dbline 995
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
	.dbline 996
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
	.dbline 997
; 			   	  	   }
	.dbline 998
; 			   	  }
	.dbline 999
; 			   }
	xjmp L107
L106:
	.dbline 1001
; 			
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,7
	breq X78
	xjmp L161
X78:
X30:
	.dbline 1001
	.dbline 1002
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1003
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1004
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
	.dbline 1006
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
	.dbline 1007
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
	.dbline 1009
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
	.dbline 1011
; 		 	   // value
; 		 	   if (aes2_alarm == YES){
	lds R24,_aes2_alarm
	cpi R24,1
	breq X79
	xjmp L170
X79:
X31:
	.dbline 1011
	.dbline 1012
; 			   	  if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L172
X32:
	.dbline 1012
	.dbline 1013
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
	.dbline 1014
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
	.dbline 1015
; 			   	  	 }
	xjmp L173
L172:
	.dbline 1016
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L178
X33:
	.dbline 1016
	.dbline 1017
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
	.dbline 1018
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
	.dbline 1019
; 			   	  	   }
	xjmp L179
L178:
	.dbline 1020
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L184
X34:
	.dbline 1020
	.dbline 1021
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
	.dbline 1022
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
	.dbline 1023
; 			   	  	   }
	xjmp L185
L184:
	.dbline 1024
; 			   	  else{
	.dbline 1025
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
	.dbline 1026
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
	.dbline 1027
; 			   	  	   }
L185:
L179:
L173:
	.dbline 1028
; 				  }
L170:
	.dbline 1029
; 			   if (aes2_alarm == YES){
	lds R24,_aes2_alarm
	cpi R24,1
	breq X80
	xjmp L162
X80:
X35:
	.dbline 1029
	.dbline 1030
; 			   	  if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L196
X36:
	.dbline 1030
	.dbline 1031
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
	.dbline 1032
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
	.dbline 1033
; 			   	  	 }
	xjmp L162
L196:
	.dbline 1034
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L202
X37:
	.dbline 1034
	.dbline 1035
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
	.dbline 1036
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
	.dbline 1037
; 			   	  	   }
	xjmp L162
L202:
	.dbline 1038
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L208
X38:
	.dbline 1038
	.dbline 1039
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
	.dbline 1040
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
	.dbline 1041
; 			   	  	   }
	xjmp L162
L208:
	.dbline 1042
; 			   	  else{
	.dbline 1043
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
	.dbline 1044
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
	.dbline 1045
; 			   	  	   }
	.dbline 1046
; 				  }
	.dbline 1047
; 			   }
	xjmp L162
L161:
	.dbline 1048
; 		   else if (parameter_refresh == AES1_LOCK_PARAM){ 
	lds R24,_parameter_refresh
	cpi R24,2
	brne L218
X39:
	.dbline 1048
	.dbline 1057
; 			   /*message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 4;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; */
; 		 	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 1058
; 			   reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1059
; 			   }
	xjmp L219
L218:
	.dbline 1061
; 		   
; 		   else if (parameter_refresh == AES2_LOCK_PARAM){ 
	lds R24,_parameter_refresh
	cpi R24,3
	brne L220
X40:
	.dbline 1061
	.dbline 1070
; 			   /*message_type_response = CANMSG_REPORT_PARAM;
; 	   		   length = 4;
; 		 	   MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0x02;
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x03;
; 			   // data field length  = 2
; 		 	   MOb_buffer[MOB_buffer_free].buffer[3] = 0x02; */
; 		 	   SAVE_INFORMATION_EEPROM();
	xcall _SAVE_INFORMATION_EEPROM
	.dbline 1071
; 			   reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1072
; 			   }
	xjmp L221
L220:
	.dbline 1074
; 		   
; 		   else if (parameter_refresh == AES3_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,8
	breq X81
	xjmp L222
X81:
X41:
	.dbline 1074
	.dbline 1075
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1076
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1077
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
	.dbline 1079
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
	.dbline 1080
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
	.dbline 1082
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
	.dbline 1084
; 		 	   // value
; 		 	   if (aes3_lock == DOLBY_E){  // AES2
	lds R24,_aes3_lock
	cpi R24,3
	brne L231
X42:
	.dbline 1084
	.dbline 1085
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
	.dbline 1086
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
	.dbline 1087
; 			   	  }
	xjmp L223
L231:
	.dbline 1088
; 			   else if (aes3_lock == DOLBY_AC3){  // AES2
	lds R24,_aes3_lock
	cpi R24,2
	brne L237
X43:
	.dbline 1088
	.dbline 1089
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
	.dbline 1090
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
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
	.dbline 1091
; 			   	  }
	xjmp L223
L237:
	.dbline 1092
; 			   else if (aes3_lock != NO_LOCK){  // AES2
	lds R2,_aes3_lock
	tst R2
	breq L243
X44:
	.dbline 1092
	.dbline 1093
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
	.dbline 1094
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
	.dbline 1095
; 			   	  }
	xjmp L223
L243:
	.dbline 1096
; 			   else{
	.dbline 1097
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
	.dbline 1098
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
	.dbline 1099
; 			   	  }
	.dbline 1100
; 			   }
	xjmp L223
L222:
	.dbline 1101
; 		   else if (parameter_refresh == AES4_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,9
	breq X82
	xjmp L253
X82:
X45:
	.dbline 1101
	.dbline 1102
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1103
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1104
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
	.dbline 1106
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
	.dbline 1107
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x06;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 1109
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
	.dbline 1111
; 		 	   // value
; 		 	   if (aes4_lock == DOLBY_E){  // AES2
	lds R24,_aes4_lock
	cpi R24,3
	brne L262
X46:
	.dbline 1111
	.dbline 1112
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
	.dbline 1113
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
	.dbline 1114
; 			   	  }
	xjmp L254
L262:
	.dbline 1115
; 			   else if (aes4_lock == DOLBY_AC3){  // AES2
	lds R24,_aes4_lock
	cpi R24,2
	brne L268
X47:
	.dbline 1115
	.dbline 1116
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
	.dbline 1117
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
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
	.dbline 1118
; 			   	  }
	xjmp L254
L268:
	.dbline 1119
; 			   else if (aes4_lock != NO_LOCK){  // AES2
	lds R2,_aes4_lock
	tst R2
	breq L274
X48:
	.dbline 1119
	.dbline 1120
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
	.dbline 1121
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
	.dbline 1122
; 			   	  }
	xjmp L254
L274:
	.dbline 1123
; 			   else{
	.dbline 1124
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
	.dbline 1125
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
	.dbline 1126
; 			   	  }
	.dbline 1127
; 			   }
	xjmp L254
L253:
	.dbline 1128
; 		   else if (parameter_refresh == AES5_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,10
	breq X83
	xjmp L284
X83:
X49:
	.dbline 1128
	.dbline 1129
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1130
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1131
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
	.dbline 1133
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
	.dbline 1134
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
	.dbline 1136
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
	.dbline 1138
; 		 	   // value
; 		 	   if (aes5_lock == DOLBY_E){  // AES2
	lds R24,_aes5_lock
	cpi R24,3
	brne L293
X50:
	.dbline 1138
	.dbline 1139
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
	.dbline 1140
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
	.dbline 1141
; 			   	  }
	xjmp L285
L293:
	.dbline 1142
; 			   else if (aes5_lock == DOLBY_AC3){  // AES2
	lds R24,_aes5_lock
	cpi R24,2
	brne L299
X51:
	.dbline 1142
	.dbline 1143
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
	.dbline 1144
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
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
	.dbline 1145
; 			   	  }
	xjmp L285
L299:
	.dbline 1146
; 			   else if (aes5_lock != NO_LOCK){  // AES2
	lds R2,_aes5_lock
	tst R2
	breq L305
X52:
	.dbline 1146
	.dbline 1147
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
	.dbline 1148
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
	.dbline 1149
; 			   	  }
	xjmp L285
L305:
	.dbline 1150
; 			   else{
	.dbline 1151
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
	.dbline 1152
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
	.dbline 1153
; 			   	  }
	.dbline 1154
; 			   }
	xjmp L285
L284:
	.dbline 1155
; 		   else if (parameter_refresh == AES6_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,11
	breq X84
	xjmp L315
X84:
X53:
	.dbline 1155
	.dbline 1156
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1157
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1158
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
	.dbline 1160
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
	.dbline 1161
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x08;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,8
	std z+0,R24
	.dbline 1163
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
	.dbline 1165
; 		 	   // value
; 		 	   if (aes6_lock == DOLBY_E){  // AES2
	lds R24,_aes6_lock
	cpi R24,3
	brne L324
X54:
	.dbline 1165
	.dbline 1166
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
	.dbline 1167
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
	.dbline 1168
; 			   	  }
	xjmp L316
L324:
	.dbline 1169
; 			   else if (aes6_lock == DOLBY_AC3){  // AES2
	lds R24,_aes6_lock
	cpi R24,2
	brne L330
X55:
	.dbline 1169
	.dbline 1170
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
	.dbline 1171
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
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
	.dbline 1172
; 			   	  }
	xjmp L316
L330:
	.dbline 1173
; 			   else if (aes6_lock != NO_LOCK){  // AES2
	lds R2,_aes6_lock
	tst R2
	breq L336
X56:
	.dbline 1173
	.dbline 1174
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
	.dbline 1175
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
	.dbline 1176
; 			   	  }
	xjmp L316
L336:
	.dbline 1177
; 			   else{
	.dbline 1178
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
	.dbline 1179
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
	.dbline 1180
; 			   	  }
	.dbline 1181
; 			   }
	xjmp L316
L315:
	.dbline 1182
; 		   else if (parameter_refresh == AES7_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,12
	breq X85
	xjmp L346
X85:
X57:
	.dbline 1182
	.dbline 1183
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1184
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1185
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
	.dbline 1187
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
	.dbline 1188
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x09;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,9
	std z+0,R24
	.dbline 1190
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
	.dbline 1192
; 		 	   // value
; 		 	   if (aes7_lock == DOLBY_E){  // AES2
	lds R24,_aes7_lock
	cpi R24,3
	brne L355
X58:
	.dbline 1192
	.dbline 1193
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
	.dbline 1194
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
	.dbline 1195
; 			   	  }
	xjmp L347
L355:
	.dbline 1196
; 			   else if (aes7_lock == DOLBY_AC3){  // AES2
	lds R24,_aes7_lock
	cpi R24,2
	brne L361
X59:
	.dbline 1196
	.dbline 1197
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
	.dbline 1198
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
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
	.dbline 1199
; 			   	  }
	xjmp L347
L361:
	.dbline 1200
; 			   else if (aes7_lock != NO_LOCK){  // AES2
	lds R2,_aes7_lock
	tst R2
	breq L367
X60:
	.dbline 1200
	.dbline 1201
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
	.dbline 1202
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
	.dbline 1203
; 			   	  }
	xjmp L347
L367:
	.dbline 1204
; 			   else{
	.dbline 1205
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
	.dbline 1206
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
	.dbline 1207
; 			   	  }
	.dbline 1208
; 			   }
	xjmp L347
L346:
	.dbline 1209
; 		   else if (parameter_refresh == AES8_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,13
	breq X86
	xjmp L377
X86:
X61:
	.dbline 1209
	.dbline 1210
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1211
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1212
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
	.dbline 1214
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
	.dbline 1215
; 			   MOb_buffer[MOB_buffer_free].buffer[2] = 0x0A;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1217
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
	.dbline 1219
; 		 	   // value
; 		 	   if (aes8_lock == DOLBY_E){  // AES2
	lds R24,_aes8_lock
	cpi R24,3
	brne L386
X62:
	.dbline 1219
	.dbline 1220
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
	.dbline 1221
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
	.dbline 1222
; 			   	  }
	xjmp L378
L386:
	.dbline 1223
; 			   else if (aes8_lock == DOLBY_AC3){  // AES2
	lds R24,_aes8_lock
	cpi R24,2
	brne L392
X63:
	.dbline 1223
	.dbline 1224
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
	.dbline 1225
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // DOLBY AC3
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
	.dbline 1226
; 			   	  }
	xjmp L378
L392:
	.dbline 1227
; 			   else if (aes8_lock != NO_LOCK){  // AES2
	lds R2,_aes8_lock
	tst R2
	breq L398
X64:
	.dbline 1227
	.dbline 1228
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
	.dbline 1229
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
	.dbline 1230
; 			   	  }
	xjmp L378
L398:
	.dbline 1231
; 			   else{
	.dbline 1232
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
	.dbline 1233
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
	.dbline 1234
; 			   	  }
	.dbline 1235
; 			   }
	xjmp L378
L377:
	.dbline 1237
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X87
	xjmp L408
X87:
X65:
	.dbline 1237
	.dbline 1238
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1239
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1240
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
	.dbline 1242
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
	.dbline 1243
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
	.dbline 1245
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
	.dbline 1247
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L417
X66:
	.dbline 1247
	.dbline 1248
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
	.dbline 1249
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
	.dbline 1250
; 			   	  }
	xjmp L409
L417:
	.dbline 1251
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	brne L423
X67:
	.dbline 1251
	.dbline 1252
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
	.dbline 1253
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
	.dbline 1254
; 			   	  }
	xjmp L409
L423:
	.dbline 1255
; 			   else{
	.dbline 1256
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
	.dbline 1257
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
	.dbline 1258
; 				  }
	.dbline 1260
; 			   
; 			   }
	xjmp L409
L408:
	.dbline 1261
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X88
	xjmp L433
X88:
X68:
	.dbline 1261
	.dbline 1262
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1263
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1264
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1265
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
	.dbline 1267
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
	.dbline 1268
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
	.dbline 1270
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
	.dbline 1272
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L442
X69:
	.dbline 1272
	.dbline 1273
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
	.dbline 1274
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
	.dbline 1275
; 			   	 	}
	xjmp L443
L442:
	.dbline 1276
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L448
X70:
	.dbline 1276
	.dbline 1277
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
	.dbline 1278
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
	.dbline 1279
; 			   	 	}
	xjmp L449
L448:
	.dbline 1280
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L454
X71:
	.dbline 1280
	.dbline 1281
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
	.dbline 1282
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
	.dbline 1283
; 			   	 	}
	xjmp L455
L454:
	.dbline 1284
; 				 else{
	.dbline 1285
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
	.dbline 1286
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
	.dbline 1287
; 			   	 	}
L455:
L449:
L443:
	.dbline 1288
; 			     }
L433:
L409:
L378:
L347:
L316:
L285:
L254:
L223:
L221:
L219:
L162:
L107:
	.dbline 1290
; 		
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1291
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1293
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
	.dbline 1294
; 			start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1297
; 			
; 			//CANTX(9);
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1298
; 		  	time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1300
; 	   
; 	   		}
	xjmp L100
L104:
	.dbline 1301
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L100
X72:
	.dbline 1301
	.dbline 1302
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1305
; 			
; 			//CANTX(9);
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1306
; 		  	time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1308
; 	   
; 			}
	.dbline 1309
; 	}
	xjmp L100
L99:
	.dbline 1311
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
L100:
	.dbline -2
L98:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L2116:
	.word `L2107
	.word `L467
	.word `L470
	.word `L476
	.word `L484
	.word `L467
	.word `L688
	.word `L1548
	.word `L467
	.word `L467
	.word `L467
	.word `L467
	.word `L467
	.word `L2009
	.word `L2019
	.word `L2043
	.word `L2075
	.word `L467
	.word `L467
	.word `L2109
	.word `L2111
	.word `L2113
	.area text(rom, con, rel)
;           temp -> R22,R23
;              i -> R20,R21
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgsetF03C
	mov R10,R16
	sbiw R28,22
	.dbline -1
	.dbline 1315
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1319
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1320
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X361
	xjmp L467
X361:
X89:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X362
	xjmp L467
X362:
X90:
	ldi R24,<L2116
	ldi R25,>L2116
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
X91:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
	.dbline 1320
L470:
	.dbline 1322
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1323
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1324
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1325
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1328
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
	.dbline 1330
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
	.dbline 1331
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
	.dbline 1334
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L468
L476:
	.dbline 1336
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1338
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
	brne L477
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L477
X93:
	.dbline 1338
	.dbline 1339
; 		 	frame_count = MultiFrameMessageTransmission(ParamOIDS, ParamOIDS_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamOIDS_Message
	ldi R19,>_ParamOIDS_Message
	ldi R24,<_ParamOIDS
	ldi R25,>_ParamOIDS
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	sts _frame_count,R16
	.dbline 1340
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1341
; 			}
	xjmp L468
L477:
	.dbline 1342
; 		 else{
	.dbline 1344
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1345
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1347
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
	.dbline 1348
; 		 	 }
	.dbline 1349
; 		 break;
	xjmp L468
L484:
	.dbline 1351
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1352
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
	brne L485
X94:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L485
X95:
	.dbline 1352
	.dbline 1353
; 		 	frame_count = MultiFrameMessageTransmission(Parameter21, Parameter21_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter21_Message
	ldi R19,>_Parameter21_Message
	ldi R24,<_Parameter21
	ldi R25,>_Parameter21
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1354
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1355
; 		 	}
	xjmp L468
L485:
	.dbline 1356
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
	breq X363
	xjmp L491
X363:
X96:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X364
	xjmp L491
X364:
X97:
	.dbline 1356
	.dbline 1357
; 		 	if (aes1_alarm == YES)
	lds R24,_aes1_alarm
	cpi R24,1
	brne L497
X98:
	.dbline 1358
; 			   frame_count = MultiFrameMessageTransmission(Parameter22A, Parameter22A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22A_Message
	ldi R19,>_Parameter22A_Message
	ldi R24,<_Parameter22A
	ldi R25,>_Parameter22A
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	xjmp L498
L497:
	.dbline 1360
; 		 	else
; 			   frame_count = MultiFrameMessageTransmission(Parameter22B, Parameter22B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22B_Message
	ldi R19,>_Parameter22B_Message
	ldi R24,<_Parameter22B
	ldi R25,>_Parameter22B
	movw R30,R28
	adiw R30,15
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,241  ; offset = 15
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
L498:
	.dbline 1361
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1362
; 		 	}
	xjmp L468
L491:
	.dbline 1363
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
	breq X365
	xjmp L499
X365:
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X366
	xjmp L499
X366:
X100:
	.dbline 1363
	.dbline 1364
; 		 	if (aes2_alarm == YES)
	lds R24,_aes2_alarm
	cpi R24,1
	brne L505
X101:
	.dbline 1365
; 			   frame_count = MultiFrameMessageTransmission(Parameter23A, Parameter23A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23A_Message
	ldi R19,>_Parameter23A_Message
	ldi R24,<_Parameter23A
	ldi R25,>_Parameter23A
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	xjmp L506
L505:
	.dbline 1367
; 		 	else
; 				frame_count = MultiFrameMessageTransmission(Parameter23B, Parameter23B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23B_Message
	ldi R19,>_Parameter23B_Message
	ldi R24,<_Parameter23B
	ldi R25,>_Parameter23B
	movw R30,R28
	adiw R30,15
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,241  ; offset = 15
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
L506:
	.dbline 1368
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1369
; 		 	}
	xjmp L468
L499:
	.dbline 1370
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
	brne L507
X102:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L507
X103:
	.dbline 1370
	.dbline 1371
; 		 	frame_count = MultiFrameMessageTransmission(Parameter24, Parameter24_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter24_Message
	ldi R19,>_Parameter24_Message
	ldi R24,<_Parameter24
	ldi R25,>_Parameter24
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1372
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1373
; 		 	}
	xjmp L468
L507:
	.dbline 1374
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
	brne L513
X104:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L513
X105:
	.dbline 1374
	.dbline 1375
; 		 	frame_count = MultiFrameMessageTransmission(Parameter25, Parameter25_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter25_Message
	ldi R19,>_Parameter25_Message
	ldi R24,<_Parameter25
	ldi R25,>_Parameter25
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1376
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1377
; 		 	}
	xjmp L468
L513:
	.dbline 1378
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
	brne L519
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L519
X107:
	.dbline 1378
	.dbline 1379
; 		 	frame_count = MultiFrameMessageTransmission(Parameter26, Parameter26_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter26_Message
	ldi R19,>_Parameter26_Message
	ldi R24,<_Parameter26
	ldi R25,>_Parameter26
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1380
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1381
; 		 	}
	xjmp L468
L519:
	.dbline 1382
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
	brne L525
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L525
X109:
	.dbline 1382
	.dbline 1383
; 		 	frame_count = MultiFrameMessageTransmission(Parameter27, Parameter27_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter27_Message
	ldi R19,>_Parameter27_Message
	ldi R24,<_Parameter27
	ldi R25,>_Parameter27
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1384
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1385
; 		 	}
	xjmp L468
L525:
	.dbline 1386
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
	brne L531
X110:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L531
X111:
	.dbline 1386
	.dbline 1387
; 		 	frame_count = MultiFrameMessageTransmission(Parameter28, Parameter28_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter28_Message
	ldi R19,>_Parameter28_Message
	ldi R24,<_Parameter28
	ldi R25,>_Parameter28
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1388
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1389
; 		 	}
	xjmp L468
L531:
	.dbline 1390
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
	brne L537
X112:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L537
X113:
	.dbline 1390
	.dbline 1391
; 		 	frame_count = MultiFrameMessageTransmission(Parameter29, Parameter29_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter29_Message
	ldi R19,>_Parameter29_Message
	ldi R24,<_Parameter29
	ldi R25,>_Parameter29
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1392
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1393
; 		 	}
	xjmp L468
L537:
	.dbline 1394
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0A)){ 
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
	brne L543
X114:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	brne L543
X115:
	.dbline 1394
	.dbline 1395
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2A, Parameter2A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2A_Message
	ldi R19,>_Parameter2A_Message
	ldi R24,<_Parameter2A
	ldi R25,>_Parameter2A
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1396
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1397
; 		 	}
	xjmp L468
L543:
	.dbline 1398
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
	brne L549
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L549
X117:
	.dbline 1398
	.dbline 1399
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2B, Parameter2B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2B_Message
	ldi R19,>_Parameter2B_Message
	ldi R24,<_Parameter2B
	ldi R25,>_Parameter2B
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1400
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1401
; 		 	}
	xjmp L468
L549:
	.dbline 1402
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
	brne L555
X118:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L555
X119:
	.dbline 1402
	.dbline 1403
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2C, Parameter2C_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2C_Message
	ldi R19,>_Parameter2C_Message
	ldi R24,<_Parameter2C
	ldi R25,>_Parameter2C
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1404
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1405
; 		 	}
	xjmp L468
L555:
	.dbline 1406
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
	brne L561
X120:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L561
X121:
	.dbline 1406
	.dbline 1407
; 		 	frame_count = MultiFrameMessageTransmission(ParameterProduct, ParameterProduct_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterProduct_Message
	ldi R19,>_ParameterProduct_Message
	ldi R24,<_ParameterProduct
	ldi R25,>_ParameterProduct
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1408
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1409
; 		 	}
	xjmp L468
L561:
	.dbline 1410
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
	brne L567
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L567
X123:
	.dbline 1410
	.dbline 1411
; 		 	frame_count = MultiFrameMessageTransmission(ParameterName, ParameterName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterName_Message
	ldi R19,>_ParameterName_Message
	ldi R24,<_ParameterName
	ldi R25,>_ParameterName
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1412
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1413
; 		 	}
	xjmp L468
L567:
	.dbline 1414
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
	brne L573
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L573
X125:
	.dbline 1414
	.dbline 1415
; 		 	frame_count = MultiFrameMessageTransmission(ParameterManu, ParameterManu_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterManu_Message
	ldi R19,>_ParameterManu_Message
	ldi R24,<_ParameterManu
	ldi R25,>_ParameterManu
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1416
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1417
; 		 	}
	xjmp L468
L573:
	.dbline 1418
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
	brne L579
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L579
X127:
	.dbline 1418
	.dbline 1419
; 		 	frame_count = MultiFrameMessageTransmission(ParameterWebsite, ParameterWebsite_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterWebsite_Message
	ldi R19,>_ParameterWebsite_Message
	ldi R24,<_ParameterWebsite
	ldi R25,>_ParameterWebsite
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1420
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1421
; 		 	}
	xjmp L468
L579:
	.dbline 1426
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
	brne L585
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L585
X129:
	.dbline 1426
	.dbline 1427
; 		 	frame_count = MultiFrameMessageTransmission(ParameterSoftware, ParameterSoftware_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParameterSoftware_Message
	ldi R19,>_ParameterSoftware_Message
	ldi R24,<_ParameterSoftware
	ldi R25,>_ParameterSoftware
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1428
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1429
; 		 	}
	xjmp L468
L585:
	.dbline 1436
; #ifdef SHUFFLE
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31, Parameter31_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif			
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
	brne L591
X130:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L591
X131:
	.dbline 1436
	.dbline 1437
; 		 	frame_count = MultiFrameMessageTransmission(Parameter32, Parameter32_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter32_Message
	ldi R19,>_Parameter32_Message
	ldi R24,<_Parameter32
	ldi R25,>_Parameter32
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1438
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1439
; 		 	}
	xjmp L468
L591:
	.dbline 1440
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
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
	brne L597
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L597
X133:
	.dbline 1440
	.dbline 1441
; 		 	frame_count = MultiFrameMessageTransmission(Parameter33, Parameter33_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter33_Message
	ldi R19,>_Parameter33_Message
	ldi R24,<_Parameter33
	ldi R25,>_Parameter33
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1442
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1443
; 		 	}
	xjmp L468
L597:
	.dbline 1444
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
	brne L603
X134:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L603
X135:
	.dbline 1444
	.dbline 1445
; 		 	frame_count = MultiFrameMessageTransmission(Parameter34, Parameter34_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter34_Message
	ldi R19,>_Parameter34_Message
	ldi R24,<_Parameter34
	ldi R25,>_Parameter34
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1446
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1447
; 		 	}
	xjmp L468
L603:
	.dbline 1448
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
	brne L609
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L609
X137:
	.dbline 1448
	.dbline 1449
; 		 	frame_count = MultiFrameMessageTransmission(Parameter35, Parameter35_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter35_Message
	ldi R19,>_Parameter35_Message
	ldi R24,<_Parameter35
	ldi R25,>_Parameter35
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1450
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1451
; 		 	}
	xjmp L468
L609:
	.dbline 1466
; #ifdef SAVE_SETTINGS_ENABLED
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter3C, Parameter3C_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0D)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter3D, Parameter3D_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter3E, Parameter3E_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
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
	brne L615
X138:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L615
X139:
	.dbline 1466
	.dbline 1467
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31A, Parameter31A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31A_Message
	ldi R19,>_Parameter31A_Message
	ldi R24,<_Parameter31A
	ldi R25,>_Parameter31A
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1468
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1469
; 		 	}
	xjmp L468
L615:
	.dbline 1470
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
	brne L621
X140:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L621
X141:
	.dbline 1470
	.dbline 1471
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31B, Parameter31B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31B_Message
	ldi R19,>_Parameter31B_Message
	ldi R24,<_Parameter31B
	ldi R25,>_Parameter31B
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1472
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1473
; 		 	}
	xjmp L468
L621:
	.dbline 1474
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
	brne L627
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	brne L627
X143:
	.dbline 1474
	.dbline 1475
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31C, Parameter31C_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31C_Message
	ldi R19,>_Parameter31C_Message
	ldi R24,<_Parameter31C
	ldi R25,>_Parameter31C
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1476
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1477
; 		 	}
	xjmp L468
L627:
	.dbline 1478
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
	brne L633
X144:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	brne L633
X145:
	.dbline 1478
	.dbline 1479
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31D, Parameter31D_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31D_Message
	ldi R19,>_Parameter31D_Message
	ldi R24,<_Parameter31D
	ldi R25,>_Parameter31D
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1480
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1481
; 		 	}
	xjmp L468
L633:
	.dbline 1482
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
	brne L639
X146:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	brne L639
X147:
	.dbline 1482
	.dbline 1483
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31E, Parameter31E_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31E_Message
	ldi R19,>_Parameter31E_Message
	ldi R24,<_Parameter31E
	ldi R25,>_Parameter31E
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1484
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1485
; 		 	}
	xjmp L468
L639:
	.dbline 1486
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
	brne L645
X148:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	brne L645
X149:
	.dbline 1486
	.dbline 1487
; 		 	frame_count = MultiFrameMessageTransmission(Parameter31F, Parameter31F_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter31F_Message
	ldi R19,>_Parameter31F_Message
	ldi R24,<_Parameter31F
	ldi R25,>_Parameter31F
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1488
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1489
; 		 	}
	xjmp L468
L645:
	.dbline 1490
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
	brne L651
X150:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	brne L651
X151:
	.dbline 1490
	.dbline 1491
; 		 	frame_count = MultiFrameMessageTransmission(Parameter323, Parameter323_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter323_Message
	ldi R19,>_Parameter323_Message
	ldi R24,<_Parameter323
	ldi R25,>_Parameter323
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1492
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1493
; 		 	}
	xjmp L468
L651:
	.dbline 1495
; 		 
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
	brne L657
X152:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L657
X153:
	.dbline 1495
	.dbline 1496
; 		 	frame_count = MultiFrameMessageTransmission1(Parameter2D, Parameter2D_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2D_Message
	ldi R19,>_Parameter2D_Message
	ldi R24,<_Parameter2D
	ldi R25,>_Parameter2D
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1497
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1498
; 		 	}
	xjmp L468
L657:
	.dbline 1499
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
	brne L663
X154:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L663
X155:
	.dbline 1499
	.dbline 1500
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2E, Parameter2E_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2E_Message
	ldi R19,>_Parameter2E_Message
	ldi R24,<_Parameter2E
	ldi R25,>_Parameter2E
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1501
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1502
; 		 	}
	xjmp L468
L663:
	.dbline 1503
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
	brne L669
X156:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	brne L669
X157:
	.dbline 1503
	.dbline 1504
; 		 	frame_count = MultiFrameMessageTransmission(Parameter330, Parameter330_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter330_Message
	ldi R19,>_Parameter330_Message
	ldi R24,<_Parameter330
	ldi R25,>_Parameter330
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1505
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1506
; 		 	}
	xjmp L468
L669:
	.dbline 1507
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
	brne L675
X158:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,49
	brne L675
X159:
	.dbline 1507
	.dbline 1508
; 		 	frame_count = MultiFrameMessageTransmission(Parameter331, Parameter331_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter331_Message
	ldi R19,>_Parameter331_Message
	ldi R24,<_Parameter331
	ldi R25,>_Parameter331
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1509
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1510
; 		 	}
	xjmp L468
L675:
	.dbline 1511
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
	brne L681
X160:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,50
	brne L681
X161:
	.dbline 1511
	.dbline 1512
; 		 	frame_count = MultiFrameMessageTransmission(Parameter332, Parameter332_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter332_Message
	ldi R19,>_Parameter332_Message
	ldi R24,<_Parameter332
	ldi R25,>_Parameter332
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1513
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1514
; 		 	}
	xjmp L468
L681:
	.dbline 1516
; 		 
; 		 else{
	.dbline 1518
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1519
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1521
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
	.dbline 1522
; 		 	 }
	.dbline 1523
; 		 break;
	xjmp L468
L688:
	.dbline 1525
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1526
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
	breq X367
	xjmp L689
X367:
X162:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X368
	xjmp L689
X368:
X163:
	.dbline 1526
	.dbline 1527
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1528
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1529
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
	.dbline 1531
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
	.dbline 1532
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
	.dbline 1534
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
	.dbline 1536
; 		 	// value
; 		 	if (aes1_alarm == YES){
	lds R24,_aes1_alarm
	cpi R24,1
	breq X369
	xjmp L706
X369:
X164:
	.dbline 1536
	.dbline 1537
; 			   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L708
X165:
	.dbline 1537
	.dbline 1538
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
	.dbline 1539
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
	.dbline 1540
; 			   	  }
	xjmp L468
L708:
	.dbline 1541
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L714
X166:
	.dbline 1541
	.dbline 1542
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
	.dbline 1543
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
	.dbline 1544
; 			   		}
	xjmp L468
L714:
	.dbline 1545
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L720
X167:
	.dbline 1545
	.dbline 1546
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
	.dbline 1547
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
	.dbline 1548
; 			   		}
	xjmp L468
L720:
	.dbline 1549
; 			   else{
	.dbline 1550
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
	.dbline 1551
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
	.dbline 1552
; 			   		}
	.dbline 1553
; 			   }
	xjmp L468
L706:
	.dbline 1554
; 			else{
	.dbline 1555
; 			   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L730
X168:
	.dbline 1555
	.dbline 1556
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
	.dbline 1557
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
	.dbline 1558
; 			   	  }
	xjmp L468
L730:
	.dbline 1559
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L736
X169:
	.dbline 1559
	.dbline 1560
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
	.dbline 1561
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
	.dbline 1562
; 			   		}
	xjmp L468
L736:
	.dbline 1563
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L742
X170:
	.dbline 1563
	.dbline 1564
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
	.dbline 1565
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
	.dbline 1566
; 			   		}
	xjmp L468
L742:
	.dbline 1567
; 			   else{
	.dbline 1568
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
	.dbline 1569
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
	.dbline 1570
; 			   		}
	.dbline 1571
; 			   }
	.dbline 1572
; 			}
	xjmp L468
L689:
	.dbline 1573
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
	breq X370
	xjmp L752
X370:
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X371
	xjmp L752
X371:
X172:
	.dbline 1573
	.dbline 1574
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1575
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1576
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
	.dbline 1578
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
	.dbline 1579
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
	.dbline 1581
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
	.dbline 1583
; 		 	// value
; 		 	if (aes2_alarm == YES){
	lds R24,_aes2_alarm
	cpi R24,1
	breq X372
	xjmp L769
X372:
X173:
	.dbline 1583
	.dbline 1584
; 			   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L771
X174:
	.dbline 1584
	.dbline 1585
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
	.dbline 1586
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
	.dbline 1587
; 			   	  }
	xjmp L468
L771:
	.dbline 1588
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L777
X175:
	.dbline 1588
	.dbline 1589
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
	.dbline 1590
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
	.dbline 1591
; 			   		}
	xjmp L468
L777:
	.dbline 1592
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L783
X176:
	.dbline 1592
	.dbline 1593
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
	.dbline 1594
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
	.dbline 1595
; 			   		}
	xjmp L468
L783:
	.dbline 1596
; 			   else{
	.dbline 1597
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
	.dbline 1598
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
	.dbline 1599
; 			   		}
	.dbline 1600
; 			   }
	xjmp L468
L769:
	.dbline 1601
; 			else{
	.dbline 1602
; 			   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L793
X177:
	.dbline 1602
	.dbline 1603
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
	.dbline 1604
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
	.dbline 1605
; 			   	  }
	xjmp L468
L793:
	.dbline 1606
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L799
X178:
	.dbline 1606
	.dbline 1607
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
	.dbline 1608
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
	.dbline 1609
; 			   		}
	xjmp L468
L799:
	.dbline 1610
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L805
X179:
	.dbline 1610
	.dbline 1611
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
	.dbline 1612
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
	.dbline 1613
; 			   		}
	xjmp L468
L805:
	.dbline 1614
; 			   else{
	.dbline 1615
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
	.dbline 1616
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
	.dbline 1617
; 			   		}
	.dbline 1618
; 			   }
	.dbline 1619
; 			}
	xjmp L468
L752:
	.dbline 1620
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
	breq X373
	xjmp L815
X373:
X180:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X374
	xjmp L815
X374:
X181:
	.dbline 1620
	.dbline 1621
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1622
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1623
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
	.dbline 1625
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
	.dbline 1626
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
	.dbline 1628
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
	.dbline 1630
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L832
X182:
	.dbline 1630
	.dbline 1631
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
	.dbline 1632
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
	.dbline 1633
; 			   }
	xjmp L468
L832:
	.dbline 1634
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L838
X183:
	.dbline 1634
	.dbline 1635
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
	.dbline 1636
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
	.dbline 1637
; 			   }
	xjmp L468
L838:
	.dbline 1638
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L844
X184:
	.dbline 1638
	.dbline 1639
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
	.dbline 1640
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
	.dbline 1641
; 			   }
	xjmp L468
L844:
	.dbline 1642
; 			else{
	.dbline 1643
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
	.dbline 1644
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
	.dbline 1645
; 			   }
	.dbline 1650
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L468
L815:
	.dbline 1651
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
	breq X375
	xjmp L854
X375:
X185:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X376
	xjmp L854
X376:
X186:
	.dbline 1651
	.dbline 1652
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1653
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1654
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
	.dbline 1656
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
	.dbline 1657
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
	.dbline 1659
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
	.dbline 1661
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L871
X187:
	.dbline 1661
	.dbline 1662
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
	.dbline 1663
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
	.dbline 1664
; 			   }
	xjmp L468
L871:
	.dbline 1665
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L877
X188:
	.dbline 1665
	.dbline 1666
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
	.dbline 1667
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
	.dbline 1668
; 			   }
	xjmp L468
L877:
	.dbline 1669
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L883
X189:
	.dbline 1669
	.dbline 1670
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
	.dbline 1671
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
	.dbline 1672
; 			   }
	xjmp L468
L883:
	.dbline 1673
; 			else{
	.dbline 1674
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
	.dbline 1675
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
	.dbline 1676
; 			   }
	.dbline 1677
; 			}
	xjmp L468
L854:
	.dbline 1679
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
	breq X377
	xjmp L893
X377:
X190:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X378
	xjmp L893
X378:
X191:
	.dbline 1679
	.dbline 1680
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1681
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1682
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
	.dbline 1684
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
	.dbline 1685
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
	.dbline 1687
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
	.dbline 1689
; 		 	// value
; 		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,2
	brne L910
X192:
	.dbline 1689
	.dbline 1690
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
	.dbline 1691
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
	.dbline 1692
; 			   }
	xjmp L468
L910:
	.dbline 1693
; 			else if (sdi_format == SD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,1
	brne L916
X193:
	.dbline 1693
	.dbline 1694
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
	.dbline 1695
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
	.dbline 1696
; 			   }
	xjmp L468
L916:
	.dbline 1697
; 			else{
	.dbline 1698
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
	.dbline 1699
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
	.dbline 1700
; 			   }
	.dbline 1701
; 			}
	xjmp L468
L893:
	.dbline 1703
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
	breq X379
	xjmp L926
X379:
X194:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X380
	xjmp L926
X380:
X195:
	.dbline 1703
	.dbline 1704
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1705
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1706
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
	.dbline 1708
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
	.dbline 1709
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
	.dbline 1711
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
	.dbline 1713
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L943
X196:
	.dbline 1713
	.dbline 1714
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
	.dbline 1715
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
	.dbline 1716
; 			   }
	xjmp L468
L943:
	.dbline 1717
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L949
X197:
	.dbline 1717
	.dbline 1718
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
	.dbline 1719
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
	.dbline 1720
; 			   }
	xjmp L468
L949:
	.dbline 1721
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L955
X198:
	.dbline 1721
	.dbline 1722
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
	.dbline 1723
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
	.dbline 1724
; 			   }
	xjmp L468
L955:
	.dbline 1725
; 			else{
	.dbline 1726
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
	.dbline 1727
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
	.dbline 1728
; 			   }
	.dbline 1729
; 			}
	xjmp L468
L926:
	.dbline 1731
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
	breq X381
	xjmp L965
X381:
X199:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X382
	xjmp L965
X382:
X200:
	.dbline 1731
	.dbline 1732
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1733
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1734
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
	.dbline 1736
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
	.dbline 1737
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
	.dbline 1739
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
	.dbline 1741
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L982
X201:
	.dbline 1741
	.dbline 1742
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
	.dbline 1743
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
	.dbline 1744
; 			   }
	xjmp L468
L982:
	.dbline 1745
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L988
X202:
	.dbline 1745
	.dbline 1746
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
	.dbline 1747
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
	.dbline 1748
; 			   }
	xjmp L468
L988:
	.dbline 1749
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L994
X203:
	.dbline 1749
	.dbline 1750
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
	.dbline 1751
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
	.dbline 1752
; 			   }
	xjmp L468
L994:
	.dbline 1753
; 			else{
	.dbline 1754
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
	.dbline 1755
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
	.dbline 1756
; 			   }
	.dbline 1757
; 			}
	xjmp L468
L965:
	.dbline 1758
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
	breq X383
	xjmp L1004
X383:
X204:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X384
	xjmp L1004
X384:
X205:
	.dbline 1758
	.dbline 1759
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1760
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1761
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
	.dbline 1763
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
	.dbline 1764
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
	.dbline 1766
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
	.dbline 1768
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L1021
X206:
	.dbline 1768
	.dbline 1769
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
	.dbline 1770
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
	.dbline 1771
; 			   }
	xjmp L468
L1021:
	.dbline 1772
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L1027
X207:
	.dbline 1772
	.dbline 1773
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
	.dbline 1774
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
	.dbline 1775
; 			   }
	xjmp L468
L1027:
	.dbline 1776
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L1033
X208:
	.dbline 1776
	.dbline 1777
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
	.dbline 1778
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
	.dbline 1779
; 			   }
	xjmp L468
L1033:
	.dbline 1780
; 			else{
	.dbline 1781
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
	.dbline 1782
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
	.dbline 1783
; 			   }
	.dbline 1784
; 			}
	xjmp L468
L1004:
	.dbline 1785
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
	breq X385
	xjmp L1043
X385:
X209:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X386
	xjmp L1043
X386:
X210:
	.dbline 1785
	.dbline 1786
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1787
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1788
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
	.dbline 1790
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
	.dbline 1791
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
	.dbline 1793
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
	.dbline 1795
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L1060
X211:
	.dbline 1795
	.dbline 1796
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
	.dbline 1797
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
	.dbline 1798
; 			   }
	xjmp L468
L1060:
	.dbline 1799
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L1066
X212:
	.dbline 1799
	.dbline 1800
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
	.dbline 1801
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
	.dbline 1802
; 			   }
	xjmp L468
L1066:
	.dbline 1803
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L1072
X213:
	.dbline 1803
	.dbline 1804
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
	.dbline 1805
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
	.dbline 1806
; 			   }
	xjmp L468
L1072:
	.dbline 1807
; 			else{
	.dbline 1808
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
	.dbline 1809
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
	.dbline 1810
; 			   }
	.dbline 1811
; 			}
	xjmp L468
L1043:
	.dbline 1813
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
	breq X387
	xjmp L1082
X387:
X214:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X388
	xjmp L1082
X388:
X215:
	.dbline 1813
	.dbline 1814
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1815
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1816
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
	.dbline 1818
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
	.dbline 1819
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
	.dbline 1821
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
	.dbline 1823
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L1099
X216:
	.dbline 1823
	.dbline 1824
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
	.dbline 1825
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
	.dbline 1826
; 			   }
	xjmp L468
L1099:
	.dbline 1827
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L1105
X217:
	.dbline 1827
	.dbline 1828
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
	.dbline 1829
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
	.dbline 1830
; 			   }
	xjmp L468
L1105:
	.dbline 1831
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L1111
X218:
	.dbline 1831
	.dbline 1832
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
	.dbline 1833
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
	.dbline 1834
; 			   }
	xjmp L468
L1111:
	.dbline 1835
; 			else{
	.dbline 1836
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
	.dbline 1837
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
	.dbline 1838
; 			   }
	.dbline 1839
; 			}
	xjmp L468
L1082:
	.dbline 1840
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
	breq X389
	xjmp L1121
X389:
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X390
	xjmp L1121
X390:
X220:
	.dbline 1840
	.dbline 1841
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1842
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1843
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
	.dbline 1845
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
	.dbline 1846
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
	.dbline 1848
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
	.dbline 1850
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1138
X221:
	.dbline 1850
	.dbline 1851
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
	.dbline 1852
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
	.dbline 1853
; 			   }
	xjmp L468
L1138:
	.dbline 1854
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1144
X222:
	.dbline 1854
	.dbline 1855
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
	.dbline 1856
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
	.dbline 1857
; 			   }
	xjmp L468
L1144:
	.dbline 1858
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1150
X223:
	.dbline 1858
	.dbline 1859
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
	.dbline 1860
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
	.dbline 1861
; 			   }
	xjmp L468
L1150:
	.dbline 1862
; 			else{
	.dbline 1863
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
	.dbline 1864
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
	.dbline 1865
; 			   }
	.dbline 1866
; 			}
	xjmp L468
L1121:
	.dbline 1868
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
	breq X391
	xjmp L1160
X391:
X224:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X392
	xjmp L1160
X392:
X225:
	.dbline 1868
	.dbline 1869
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1870
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1871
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
	.dbline 1873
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
	.dbline 1874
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
	.dbline 1876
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
	.dbline 1878
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1177
X226:
	.dbline 1878
	.dbline 1879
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
	.dbline 1880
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
	.dbline 1881
; 			   }
	xjmp L468
L1177:
	.dbline 1882
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1183
X227:
	.dbline 1882
	.dbline 1883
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
	.dbline 1884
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
	.dbline 1885
; 			   }
	xjmp L468
L1183:
	.dbline 1886
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1189
X228:
	.dbline 1886
	.dbline 1887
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
	.dbline 1888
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
	.dbline 1889
; 			   }
	xjmp L468
L1189:
	.dbline 1890
; 			else{
	.dbline 1891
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
	.dbline 1892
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
	.dbline 1893
; 			   }
	.dbline 1894
; 			}
	xjmp L468
L1160:
	.dbline 1895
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
	breq X393
	xjmp L1199
X393:
X229:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X394
	xjmp L1199
X394:
X230:
	.dbline 1895
	.dbline 1896
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1897
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1898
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
	.dbline 1900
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
	.dbline 1901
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
	.dbline 1903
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
	.dbline 1905
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1216
X231:
	.dbline 1905
	.dbline 1906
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
	.dbline 1907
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
	.dbline 1908
; 			   }
	xjmp L468
L1216:
	.dbline 1909
; 			else{ 
	.dbline 1910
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
	.dbline 1911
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
	.dbline 1912
; 			   }
	.dbline 1913
; 			}
	xjmp L468
L1199:
	.dbline 1915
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
	breq X395
	xjmp L1226
X395:
X232:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X396
	xjmp L1226
X396:
X233:
	.dbline 1915
	.dbline 1917
; 		 	
; 			temp = sizeof(Response2E_Message);
	ldi R22,19
	ldi R23,0
	.dbline 1918
;    			Response2E.length = temp;
	sts _Response2E+1,R23
	sts _Response2E,R22
	.dbline 1920
;    			
; 			*(Response2E_Message+temp-3) = 0x30+line_number_MSB;
	ldi R24,<_Response2E_Message-3
	ldi R25,>_Response2E_Message-3
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_line_number_MSB
	subi R24,208    ; addi 48
	std z+0,R24
	.dbline 1921
; 			*(Response2E_Message+temp-2) = 0x30+line_number_LSB;
	ldi R24,<_Response2E_Message-2
	ldi R25,>_Response2E_Message-2
	movw R30,R22
	add R30,R24
	adc R31,R25
	lds R24,_line_number_LSB
	subi R24,208    ; addi 48
	std z+0,R24
	.dbline 1923
; 			
; 			Response2E.CRC = getMessageCrc1(Response2E_Message, Response2E.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Response2E
	lds R19,_Response2E+1
	ldi R16,<_Response2E_Message
	ldi R17,>_Response2E_Message
	xcall _getMessageCrc1
	movw R12,R16
	sts _Response2E+2+1,R13
	sts _Response2E+2,R12
	.dbline 1925
;   
; 			frame_count = MultiFrameMessageTransmission1(Response2E, Response2E_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response2E_Message
	ldi R19,>_Response2E_Message
	ldi R24,<_Response2E
	ldi R25,>_Response2E
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1926
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1927
; 			}
	xjmp L468
L1226:
	.dbline 1929
; 		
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
	brne L1235
X234:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1235
X235:
	.dbline 1929
	.dbline 1930
; 		 	frame_count = MultiFrameMessageTransmission(Response31, Response31_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response31_Message
	ldi R19,>_Response31_Message
	ldi R24,<_Response31
	ldi R25,>_Response31
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1931
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1932
; 			}
	xjmp L468
L1235:
	.dbline 1933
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
	brne L1241
X236:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1241
X237:
	.dbline 1933
	.dbline 1934
; 		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response32_Message
	ldi R19,>_Response32_Message
	ldi R24,<_Response32
	ldi R25,>_Response32
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 1935
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1936
; 			}
	xjmp L468
L1241:
	.dbline 1937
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
	brne L1247
X238:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1247
X239:
	.dbline 1937
	.dbline 1938
; 		 	frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response33_Message
	ldi R19,>_Response33_Message
	ldi R24,<_Response33
	ldi R25,>_Response33
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1939
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1940
; 			}
	xjmp L468
L1247:
	.dbline 1941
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
	brne L1253
X240:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1253
X241:
	.dbline 1941
	.dbline 1942
; 		 	frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response34_Message
	ldi R19,>_Response34_Message
	ldi R24,<_Response34
	ldi R25,>_Response34
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1943
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1944
; 			}
	xjmp L468
L1253:
	.dbline 1946
; 		 
;     	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){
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
	brne L1259
X242:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1259
X243:
	.dbline 1946
	.dbline 1947
; 		 	frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response35_Message
	ldi R19,>_Response35_Message
	ldi R24,<_Response35
	ldi R25,>_Response35
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 1948
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1949
; 			}
	xjmp L468
L1259:
	.dbline 1950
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
	breq X397
	xjmp L1265
X397:
X244:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X398
	xjmp L1265
X398:
X245:
	.dbline 1950
	.dbline 1951
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1952
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1953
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
	.dbline 1955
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
	.dbline 1956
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
	.dbline 1958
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
	.dbline 1960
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
	.dbline 1961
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
	.dbline 1962
; 			}
	xjmp L468
L1265:
	.dbline 1964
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
	breq X399
	xjmp L1286
X399:
X246:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X400
	xjmp L1286
X400:
X247:
	.dbline 1964
	.dbline 1965
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1966
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1967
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
	.dbline 1969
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
	.dbline 1970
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
	.dbline 1972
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
	.dbline 1974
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
	.dbline 1975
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
	.dbline 1976
; 			}
	xjmp L468
L1286:
	.dbline 1978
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
	breq X401
	xjmp L1307
X401:
X248:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X402
	xjmp L1307
X402:
X249:
	.dbline 1978
	.dbline 1979
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1980
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1981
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
	.dbline 1983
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
	.dbline 1984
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
	.dbline 1986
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
	.dbline 1988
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
	.dbline 1989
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
	.dbline 1990
; 			}
	xjmp L468
L1307:
	.dbline 1991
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
	breq X403
	xjmp L1328
X403:
X250:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X404
	xjmp L1328
X404:
X251:
	.dbline 1991
	.dbline 1992
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1993
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1994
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
	.dbline 1996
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
	.dbline 1997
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
	.dbline 1999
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
	.dbline 2001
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
	.dbline 2002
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
	.dbline 2003
; 			}
	xjmp L468
L1328:
	.dbline 2004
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
	breq X405
	xjmp L1349
X405:
X252:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	breq X406
	xjmp L1349
X406:
X253:
	.dbline 2004
	.dbline 2005
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2006
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2007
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
	.dbline 2009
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
	.dbline 2010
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
	.dbline 2012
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
	.dbline 2014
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
	.dbline 2015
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
	.dbline 2016
; 			}
	xjmp L468
L1349:
	.dbline 2017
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
	breq X407
	xjmp L1370
X407:
X254:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	breq X408
	xjmp L1370
X408:
X255:
	.dbline 2017
	.dbline 2018
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2019
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2020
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
	.dbline 2022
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
	.dbline 2023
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
	.dbline 2025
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
	.dbline 2027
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
	.dbline 2028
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
	.dbline 2029
; 			}
	xjmp L468
L1370:
	.dbline 2030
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
	breq X409
	xjmp L1391
X409:
X256:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	breq X410
	xjmp L1391
X410:
X257:
	.dbline 2030
	.dbline 2031
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2032
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2033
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
	.dbline 2035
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
	.dbline 2036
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
	.dbline 2038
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
	.dbline 2040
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
	.dbline 2041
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
	.dbline 2042
; 			}
	xjmp L468
L1391:
	.dbline 2043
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
	breq X411
	xjmp L1412
X411:
X258:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	breq X412
	xjmp L1412
X412:
X259:
	.dbline 2043
	.dbline 2044
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2045
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2046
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
	.dbline 2048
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
	.dbline 2049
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
	.dbline 2051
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
	.dbline 2053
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
	.dbline 2054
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
	.dbline 2055
; 			}
	xjmp L468
L1412:
	.dbline 2057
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
	breq X413
	xjmp L1433
X413:
X260:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	breq X414
	xjmp L1433
X414:
X261:
	.dbline 2057
	.dbline 2058
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2059
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2060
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
	.dbline 2062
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
	.dbline 2063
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
	.dbline 2065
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
	.dbline 2067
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
	.dbline 2068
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
	.dbline 2069
; 			}
	xjmp L468
L1433:
	.dbline 2071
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
	breq X415
	xjmp L1454
X415:
X262:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X416
	xjmp L1454
X416:
X263:
	.dbline 2071
	.dbline 2072
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2073
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2074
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
	.dbline 2076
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
	.dbline 2077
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
	.dbline 2079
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
	.dbline 2081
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
	.dbline 2082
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
	.dbline 2083
; 			}
	xjmp L468
L1454:
	.dbline 2085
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
	breq X417
	xjmp L1475
X417:
X264:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,49
	breq X418
	xjmp L1475
X418:
X265:
	.dbline 2085
	.dbline 2086
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2087
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2088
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
	.dbline 2090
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
	.dbline 2091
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
	.dbline 2093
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
	.dbline 2095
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
	.dbline 2096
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
	.dbline 2097
; 			}
	xjmp L468
L1475:
	.dbline 2099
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
	breq X419
	xjmp L1496
X419:
X266:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,50
	breq X420
	xjmp L1496
X420:
X267:
	.dbline 2099
	.dbline 2100
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2101
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2102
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
	.dbline 2104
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
	.dbline 2105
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
	.dbline 2107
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
	.dbline 2109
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
	.dbline 2110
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
	.dbline 2111
; 			}
	xjmp L468
L1496:
	.dbline 2113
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
	brne L1517
X268:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1517
X269:
	.dbline 2113
	.dbline 2114
; 		 	  frame_count = MultiFrameMessageTransmission(ParamProductName, ParamProductName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamProductName_Message
	ldi R19,>_ParamProductName_Message
	ldi R24,<_ParamProductName
	ldi R25,>_ParamProductName
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2115
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2116
; 		 	  }
	xjmp L468
L1517:
	.dbline 2118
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
	brne L1523
X270:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1523
X271:
	.dbline 2118
	.dbline 2119
; 		 	  frame_count = MultiFrameMessageTransmission(ParamName, ParamName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamName_Message
	ldi R19,>_ParamName_Message
	ldi R24,<_ParamName
	ldi R25,>_ParamName
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2120
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2121
; 		 	  }
	xjmp L468
L1523:
	.dbline 2123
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
	brne L1529
X272:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1529
X273:
	.dbline 2123
	.dbline 2124
; 		 	  frame_count = MultiFrameMessageTransmission(ParamManuName, ParamManuName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamManuName_Message
	ldi R19,>_ParamManuName_Message
	ldi R24,<_ParamManuName
	ldi R25,>_ParamManuName
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2125
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2126
; 		 	  }
	xjmp L468
L1529:
	.dbline 2128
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
	brne L1535
X274:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1535
X275:
	.dbline 2128
	.dbline 2129
; 		 	  frame_count = MultiFrameMessageTransmission(ParamWebsite, ParamWebsite_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamWebsite_Message
	ldi R19,>_ParamWebsite_Message
	ldi R24,<_ParamWebsite
	ldi R25,>_ParamWebsite
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2130
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2131
; 		 	  }
	xjmp L468
L1535:
	.dbline 2138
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
	brne L1541
X276:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1541
X277:
	.dbline 2138
	.dbline 2139
; 		      frame_count = MultiFrameMessageTransmission1(ParamSoftwareRev, ParamSoftwareRev_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_ParamSoftwareRev_Message
	ldi R19,>_ParamSoftwareRev_Message
	ldi R24,<_ParamSoftwareRev
	ldi R25,>_ParamSoftwareRev
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2140
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2141
; 		 	  }
	xjmp L468
L1541:
	.dbline 2142
; 		 else{
	.dbline 2144
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2145
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2147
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
	.dbline 2148
; 		 	 }
	.dbline 2149
; 		 break;
	xjmp L468
L1548:
	.dbline 2151
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2152
; 		 if (MOb_buffer[MOB_index].flags == 0x02){
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X421
	xjmp L1549
X421:
X278:
	.dbline 2152
	.dbline 2153
; 		 	if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x03)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X422
	xjmp L1552
X422:
X279:
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X423
	xjmp L1552
X423:
X280:
	.dbline 2153
	.dbline 2154
; 		 	    Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R10
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive33_Message
	ldi R25,>_Receive33_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive33
	ldi R25,>_Receive33
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive33
	ldi R17,>_Receive33
	xcall _MultiFrameMessageReception
	.dbline 2155
; 		 		OID_check1 = 0x03;
	ldi R24,3
	sts _OID_check1,R24
	.dbline 2156
; 				OID_check0 = 0x03;
	sts _OID_check0,R24
	.dbline 2157
; 				if (frame_tx == YES){
	lds R24,_frame_tx
	cpi R24,1
	breq X424
	xjmp L468
X424:
X281:
	.dbline 2157
	.dbline 2158
; 				   frame_tx = NO;
	clr R2
	sts _frame_tx,R2
	.dbline 2160
; 				   //length = 1;
; 				   frame_count = 0;  // reset count
	sts _frame_count,R2
	.dbline 2163
; 				   // return code
; 				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
; 				   }
	.dbline 2164
; 				}
	xjmp L468
L1552:
	.dbline 2165
; 			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x04)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X425
	xjmp L1561
X425:
X282:
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X426
	xjmp L1561
X426:
X283:
	.dbline 2165
	.dbline 2166
; 		 	    Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R10
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive34_Message
	ldi R25,>_Receive34_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive34
	ldi R25,>_Receive34
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive34
	ldi R17,>_Receive34
	xcall _MultiFrameMessageReception
	.dbline 2167
; 		 		OID_check1 = 0x03;
	ldi R24,3
	sts _OID_check1,R24
	.dbline 2168
; 				OID_check0 = 0x04;
	ldi R24,4
	sts _OID_check0,R24
	.dbline 2169
; 				if (frame_tx == YES){
	lds R24,_frame_tx
	cpi R24,1
	breq X427
	xjmp L468
X427:
X284:
	.dbline 2169
	.dbline 2170
; 				   frame_tx = NO;
	clr R2
	sts _frame_tx,R2
	.dbline 2172
; 				   //length = 1;
; 				   frame_count = 0;  // reset count
	sts _frame_count,R2
	.dbline 2175
; 				   // return code
; 				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
; 				   }
	.dbline 2176
; 				}
	xjmp L468
L1561:
	.dbline 2177
; 			else if ((MOb_buffer[MOB_index].buffer[5] == 0x03) && (MOb_buffer[MOB_index].buffer[6] == 0x05)){
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X428
	xjmp L468
X428:
X285:
	ldi R24,<_MOb_buffer+6+6
	ldi R25,>_MOb_buffer+6+6
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X429
	xjmp L468
X429:
X286:
	.dbline 2177
	.dbline 2178
; 		 	    Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R10
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive35_Message
	ldi R25,>_Receive35_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive35
	ldi R25,>_Receive35
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive35
	ldi R17,>_Receive35
	xcall _MultiFrameMessageReception
	.dbline 2179
; 		 		OID_check1 = 0x03;
	ldi R24,3
	sts _OID_check1,R24
	.dbline 2180
; 				OID_check0 = 0x05;
	ldi R24,5
	sts _OID_check0,R24
	.dbline 2181
; 				if (frame_tx == YES){
	lds R24,_frame_tx
	cpi R24,1
	breq X430
	xjmp L468
X430:
X287:
	.dbline 2181
	.dbline 2182
; 				   frame_tx = NO;
	clr R2
	sts _frame_tx,R2
	.dbline 2184
; 				   //length = 1;
; 				   frame_count = 0;  // reset count
	sts _frame_count,R2
	.dbline 2187
; 				   // return code
; 				   //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_OK; 
; 				   }
	.dbline 2188
; 				}
	.dbline 2189
; 			 }
	xjmp L468
L1549:
	.dbline 2191
; 			
; 		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x03)){
	lds R24,_OID_check1
	cpi R24,3
	breq X431
	xjmp L1579
X431:
X288:
	lds R24,_OID_check0
	cpi R24,3
	breq X432
	xjmp L1579
X432:
X289:
	.dbline 2191
	.dbline 2192
; 		 	if (frame_tx == YES){
	lds R24,_frame_tx
	cpi R24,1
	brne L1581
X290:
	.dbline 2192
	.dbline 2193
; 			   frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response33_Message
	ldi R19,>_Response33_Message
	ldi R24,<_Response33
	ldi R25,>_Response33
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2194
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2195
; 			   if (frame_count == 0){
	tst R16
	breq X433
	xjmp L468
X433:
X291:
	.dbline 2195
	.dbline 2196
; 			   	  OID_check1 = 0;
	clr R2
	sts _OID_check1,R2
	.dbline 2197
; 			   	  OID_check0 = 0;
	sts _OID_check0,R2
	.dbline 2198
; 				  frame_tx = NO;
	sts _frame_tx,R2
	.dbline 2199
; 				  }
	.dbline 2200
; 			   }
	xjmp L468
L1581:
	.dbline 2201
; 			else{
	.dbline 2202
; 			   Receive33 = MultiFrameMessageReception(Receive33, Receive33_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R10
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive33_Message
	ldi R25,>_Receive33_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive33
	ldi R25,>_Receive33
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive33
	ldi R17,>_Receive33
	xcall _MultiFrameMessageReception
	.dbline 2203
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X434
	xjmp L468
X434:
X292:
	.dbline 2203
	.dbline 2204
; 			      temp = getMessageCrc1(Receive33_Message, Receive33.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive33
	lds R19,_Receive33+1
	ldi R16,<_Receive33_Message
	ldi R17,>_Receive33_Message
	xcall _getMessageCrc1
	movw R12,R16
	movw R22,R12
	.dbline 2205
;   			   	  if (temp == Receive33.CRC){
	lds R2,_Receive33+2
	lds R3,_Receive33+2+1
	cp R16,R2
	cpc R17,R3
	breq X435
	xjmp L1589
X435:
X293:
	.dbline 2205
	.dbline 2206
; 			   	  	 Response33.CRC = Receive33.CRC;
	sts _Response33+2+1,R3
	sts _Response33+2,R2
	.dbline 2207
; 					 Response33.length = Receive33.length;
	lds R2,_Receive33
	lds R3,_Receive33+1
	sts _Response33+1,R3
	sts _Response33,R2
	.dbline 2209
; 					 
; 					 i = 0;
	clr R20
	clr R21
	xjmp L1595
L1594:
	.dbline 2210
; 					 while (i < sizeof(Receive33_Message)){
	.dbline 2211
; 					 	*(Response33_Message+i) = *(Receive33_Message+i);
	ldi R24,<_Receive33_Message
	ldi R25,>_Receive33_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_Response33_Message
	ldi R25,>_Response33_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2212
; 						i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 2213
; 						} 
L1595:
	.dbline 2210
	cpi R20,20
	ldi R30,0
	cpc R21,R30
	brlo L1594
X294:
	.dbline 2215
; 					 
; 					 aes1_output = *(Receive33_Message+5);
	lds R2,_Receive33_Message+5
	sts _aes1_output,R2
	.dbline 2216
; 				  	 aes2_output = *(Receive33_Message+7);
	lds R2,_Receive33_Message+7
	sts _aes2_output,R2
	.dbline 2217
; 				  	 aes3_output = *(Receive33_Message+9);
	lds R2,_Receive33_Message+9
	sts _aes3_output,R2
	.dbline 2218
; 				  	 aes4_output = *(Receive33_Message+11);
	lds R2,_Receive33_Message+11
	sts _aes4_output,R2
	.dbline 2219
; 				  	 aes5_output = *(Receive33_Message+13);
	lds R2,_Receive33_Message+13
	sts _aes5_output,R2
	.dbline 2220
; 				  	 aes6_output = *(Receive33_Message+15);
	lds R2,_Receive33_Message+15
	sts _aes6_output,R2
	.dbline 2221
; 				  	 aes7_output = *(Receive33_Message+17);
	lds R2,_Receive33_Message+17
	sts _aes7_output,R2
	.dbline 2222
; 				  	 aes8_output = *(Receive33_Message+19);
	lds R2,_Receive33_Message+19
	sts _aes8_output,R2
	.dbline 2224
; 				  
; 			   	  	 frame_count = MultiFrameMessageTransmission1(Response33, Response33_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response33_Message
	ldi R19,>_Response33_Message
	ldi R24,<_Response33
	ldi R25,>_Response33
	movw R30,R28
	adiw R30,15
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,241  ; offset = 15
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2225
; 		 	   	  	 mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2226
; 			   	  	 frame_tx = YES;
	ldi R24,1
	sts _frame_tx,R24
	.dbline 2227
; 					 }
	xjmp L468
L1589:
	.dbline 2228
; 				  else{
	.dbline 2229
; 				  	 OID_check1 = 0;
	clr R2
	sts _OID_check1,R2
	.dbline 2230
; 			   	  	 OID_check0 = 0;
	sts _OID_check0,R2
	.dbline 2231
; 				  	 frame_tx = NO;
	sts _frame_tx,R2
	.dbline 2233
; 				  	 //ERROR_LED_ON;
; 					 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2234
; 					 frame_count = 0;  // reset count
	sts _frame_count,R2
	.dbline 2236
; 					 // return code
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 2237
; 					 }
	.dbline 2238
; 				  }
	.dbline 2239
; 			   }
	.dbline 2240
; 			}
	xjmp L468
L1579:
	.dbline 2241
; 		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x04)){
	lds R24,_OID_check1
	cpi R24,3
	breq X436
	xjmp L1606
X436:
X295:
	lds R24,_OID_check0
	cpi R24,4
	breq X437
	xjmp L1606
X437:
X296:
	.dbline 2241
	.dbline 2242
; 		 	if (frame_tx == YES){
	lds R24,_frame_tx
	cpi R24,1
	brne L1608
X297:
	.dbline 2242
	.dbline 2243
; 			   frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response34_Message
	ldi R19,>_Response34_Message
	ldi R24,<_Response34
	ldi R25,>_Response34
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2244
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2245
; 			   if (frame_count == 0){
	tst R16
	breq X438
	xjmp L468
X438:
X298:
	.dbline 2245
	.dbline 2246
; 			   	  OID_check1 = 0;
	clr R2
	sts _OID_check1,R2
	.dbline 2247
; 			   	  OID_check0 = 0;
	sts _OID_check0,R2
	.dbline 2248
; 				  frame_tx = NO;
	sts _frame_tx,R2
	.dbline 2249
; 				  }
	.dbline 2250
; 			   }
	xjmp L468
L1608:
	.dbline 2251
; 			else{
	.dbline 2252
; 			   Receive34 = MultiFrameMessageReception(Receive34, Receive34_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R10
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive34_Message
	ldi R25,>_Receive34_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive34
	ldi R25,>_Receive34
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive34
	ldi R17,>_Receive34
	xcall _MultiFrameMessageReception
	.dbline 2253
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X439
	xjmp L468
X439:
X299:
	.dbline 2253
	.dbline 2255
; 			      
; 				  temp = getMessageCrc1(Receive34_Message, Receive34.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive34
	lds R19,_Receive34+1
	ldi R16,<_Receive34_Message
	ldi R17,>_Receive34_Message
	xcall _getMessageCrc1
	movw R12,R16
	movw R22,R12
	.dbline 2256
;   			   	  if (temp == Receive34.CRC){
	lds R2,_Receive34+2
	lds R3,_Receive34+2+1
	cp R16,R2
	cpc R17,R3
	breq X440
	xjmp L1616
X440:
X300:
	.dbline 2256
	.dbline 2257
; 			   	  	 Response34.CRC = Receive34.CRC;
	sts _Response34+2+1,R3
	sts _Response34+2,R2
	.dbline 2258
; 					 Response34.length = Receive34.length;
	lds R2,_Receive34
	lds R3,_Receive34+1
	sts _Response34+1,R3
	sts _Response34,R2
	.dbline 2260
; 					 
; 					 i = 0;
	clr R20
	clr R21
	xjmp L1622
L1621:
	.dbline 2261
; 					 while (i < sizeof(Receive34_Message)){
	.dbline 2262
; 					 	*(Response34_Message+i) = *(Receive34_Message+i);
	ldi R24,<_Receive34_Message
	ldi R25,>_Receive34_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_Response34_Message
	ldi R25,>_Response34_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2263
; 						i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 2264
; 						} 
L1622:
	.dbline 2261
	cpi R20,20
	ldi R30,0
	cpc R21,R30
	brlo L1621
X301:
	.dbline 2266
; 											 
; 					 aes1_output_trimH = *(Receive34_Message+4);
	lds R2,_Receive34_Message+4
	sts _aes1_output_trimH,R2
	.dbline 2267
; 				  	 aes1_output_trimL = *(Receive34_Message+5);
	lds R2,_Receive34_Message+5
	sts _aes1_output_trimL,R2
	.dbline 2268
; 				  	 aes2_output_trimH = *(Receive34_Message+6);
	lds R2,_Receive34_Message+6
	sts _aes2_output_trimH,R2
	.dbline 2269
; 				  	 aes2_output_trimL = *(Receive34_Message+7);
	lds R2,_Receive34_Message+7
	sts _aes2_output_trimL,R2
	.dbline 2270
; 				  	 aes3_output_trimH = *(Receive34_Message+8);
	lds R2,_Receive34_Message+8
	sts _aes3_output_trimH,R2
	.dbline 2271
; 				  	 aes3_output_trimL = *(Receive34_Message+9);
	lds R2,_Receive34_Message+9
	sts _aes3_output_trimL,R2
	.dbline 2272
; 				  	 aes4_output_trimH = *(Receive34_Message+10);
	lds R2,_Receive34_Message+10
	sts _aes4_output_trimH,R2
	.dbline 2273
; 				  	 aes4_output_trimL = *(Receive34_Message+11);
	lds R2,_Receive34_Message+11
	sts _aes4_output_trimL,R2
	.dbline 2274
; 				  	 aes5_output_trimH = *(Receive34_Message+12);
	lds R2,_Receive34_Message+12
	sts _aes5_output_trimH,R2
	.dbline 2275
; 				  	 aes5_output_trimL = *(Receive34_Message+13);
	lds R2,_Receive34_Message+13
	sts _aes5_output_trimL,R2
	.dbline 2276
; 				  	 aes6_output_trimH = *(Receive34_Message+14);
	lds R2,_Receive34_Message+14
	sts _aes6_output_trimH,R2
	.dbline 2277
; 				  	 aes6_output_trimL = *(Receive34_Message+15);
	lds R2,_Receive34_Message+15
	sts _aes6_output_trimL,R2
	.dbline 2278
; 				  	 aes7_output_trimH = *(Receive34_Message+16);
	lds R2,_Receive34_Message+16
	sts _aes7_output_trimH,R2
	.dbline 2279
; 				  	 aes7_output_trimL = *(Receive34_Message+17);
	lds R2,_Receive34_Message+17
	sts _aes7_output_trimL,R2
	.dbline 2280
; 				  	 aes8_output_trimH = *(Receive34_Message+18);
	lds R2,_Receive34_Message+18
	sts _aes8_output_trimH,R2
	.dbline 2281
; 				     aes8_output_trimL = *(Receive34_Message+19);
	lds R2,_Receive34_Message+19
	sts _aes8_output_trimL,R2
	.dbline 2283
; 				  
; 			   	  	 frame_count = MultiFrameMessageTransmission1(Response34, Response34_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response34_Message
	ldi R19,>_Response34_Message
	ldi R24,<_Response34
	ldi R25,>_Response34
	movw R30,R28
	adiw R30,15
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,241  ; offset = 15
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2284
; 		 	   	  	 mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2285
; 			   	  	 frame_tx = YES;
	ldi R24,1
	sts _frame_tx,R24
	.dbline 2286
; 					 }
	xjmp L468
L1616:
	.dbline 2287
; 				  else{
	.dbline 2288
; 				  	 OID_check1 = 0;
	clr R2
	sts _OID_check1,R2
	.dbline 2289
; 			   	  	 OID_check0 = 0;
	sts _OID_check0,R2
	.dbline 2290
; 				  	 frame_tx = NO;
	sts _frame_tx,R2
	.dbline 2292
; 				  	 //ERROR_LED_ON;
; 					 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2293
; 					 frame_count = 0;  // reset count
	sts _frame_count,R2
	.dbline 2295
; 					 // return code
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 2296
; 					 }
	.dbline 2297
; 				  }
	.dbline 2298
; 			   }
	.dbline 2299
; 			}
	xjmp L468
L1606:
	.dbline 2300
; 		 else if ((OID_check1 == 0x03) && (OID_check0 == 0x05)){
	lds R24,_OID_check1
	cpi R24,3
	breq X441
	xjmp L1641
X441:
X302:
	lds R24,_OID_check0
	cpi R24,5
	breq X442
	xjmp L1641
X442:
X303:
	.dbline 2300
	.dbline 2301
; 		 	if (frame_tx == YES){
	lds R24,_frame_tx
	cpi R24,1
	brne L1643
X304:
	.dbline 2301
	.dbline 2302
; 			   frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response35_Message
	ldi R19,>_Response35_Message
	ldi R24,<_Response35
	ldi R25,>_Response35
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2303
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2304
; 			   if (frame_count == 0){
	tst R16
	breq X443
	xjmp L468
X443:
X305:
	.dbline 2304
	.dbline 2305
; 			   	  OID_check1 = 0;
	clr R2
	sts _OID_check1,R2
	.dbline 2306
; 			   	  OID_check0 = 0;
	sts _OID_check0,R2
	.dbline 2307
; 				  frame_tx = NO;
	sts _frame_tx,R2
	.dbline 2308
; 				  }
	.dbline 2309
; 			   }
	xjmp L468
L1643:
	.dbline 2310
; 			else{
	.dbline 2311
; 			   Receive35 = MultiFrameMessageReception(Receive35, Receive35_Message, MOb_buffer[MOB_index].flags, MOB_index, MOb_buffer[MOB_index].length);
	ldi R24,15
	mul R24,R10
	movw R12,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	clr R3
	std y+7,R3
	std y+6,R2
	mov R2,R10
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	std y+2,R2
	ldi R24,<_Receive35_Message
	ldi R25,>_Receive35_Message
	std y+1,R25
	std y+0,R24
	ldi R24,<_Receive35
	ldi R25,>_Receive35
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R18,R28
	subi R18,248  ; offset = 8
	sbci R19,255
	ldi R16,<_Receive35
	ldi R17,>_Receive35
	xcall _MultiFrameMessageReception
	.dbline 2312
; 		 	   if (MOb_buffer[MOB_index].flags == 1){
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X444
	xjmp L468
X444:
X306:
	.dbline 2312
	.dbline 2314
; 			      
; 				  temp = getMessageCrc1(Receive35_Message, Receive35.length, 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_Receive35
	lds R19,_Receive35+1
	ldi R16,<_Receive35_Message
	ldi R17,>_Receive35_Message
	xcall _getMessageCrc1
	movw R12,R16
	movw R22,R12
	.dbline 2315
;   			   	  if (temp == Receive35.CRC){
	lds R2,_Receive35+2
	lds R3,_Receive35+2+1
	cp R16,R2
	cpc R17,R3
	breq X445
	xjmp L1651
X445:
X307:
	.dbline 2315
	.dbline 2316
; 			   	  	 Response35.CRC = Receive35.CRC;
	sts _Response35+2+1,R3
	sts _Response35+2,R2
	.dbline 2317
; 					 Response35.length = Receive35.length;
	lds R2,_Receive35
	lds R3,_Receive35+1
	sts _Response35+1,R3
	sts _Response35,R2
	.dbline 2319
; 					 
; 					 i = 0;
	clr R20
	clr R21
	xjmp L1657
L1656:
	.dbline 2320
; 					 while (i < sizeof(Receive35_Message)){
	.dbline 2321
; 					 	*(Response35_Message+i) = *(Receive35_Message+i);
	ldi R24,<_Receive35_Message
	ldi R25,>_Receive35_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	ldi R24,<_Response35_Message
	ldi R25,>_Response35_Message
	movw R30,R20
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 2322
; 						i++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 2323
; 						} 
L1657:
	.dbline 2320
	cpi R20,20
	ldi R30,0
	cpc R21,R30
	brlo L1656
X308:
	.dbline 2325
; 						
; 					 aes1_output_agc_enabled = *(Receive35_Message+5);
	lds R2,_Receive35_Message+5
	sts _aes1_output_agc_enabled,R2
	.dbline 2326
; 				  	 aes2_output_agc_enabled = *(Receive35_Message+7);
	lds R2,_Receive35_Message+7
	sts _aes2_output_agc_enabled,R2
	.dbline 2327
; 				  	 aes3_output_agc_enabled = *(Receive35_Message+9);
	lds R2,_Receive35_Message+9
	sts _aes3_output_agc_enabled,R2
	.dbline 2328
; 				  	 aes4_output_agc_enabled = *(Receive35_Message+11);
	lds R2,_Receive35_Message+11
	sts _aes4_output_agc_enabled,R2
	.dbline 2329
; 				  	 aes5_output_agc_enabled = *(Receive35_Message+13);
	lds R2,_Receive35_Message+13
	sts _aes5_output_agc_enabled,R2
	.dbline 2330
; 				  	 aes6_output_agc_enabled = *(Receive35_Message+15);
	lds R2,_Receive35_Message+15
	sts _aes6_output_agc_enabled,R2
	.dbline 2331
; 				  	 aes7_output_agc_enabled = *(Receive35_Message+17);
	lds R2,_Receive35_Message+17
	sts _aes7_output_agc_enabled,R2
	.dbline 2332
; 				  	 aes8_output_agc_enabled = *(Receive35_Message+19);
	lds R2,_Receive35_Message+19
	sts _aes8_output_agc_enabled,R2
	.dbline 2334
; 				  
; 			   	  	 frame_count = MultiFrameMessageTransmission1(Response35, Response35_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response35_Message
	ldi R19,>_Response35_Message
	ldi R24,<_Response35
	ldi R25,>_Response35
	movw R30,R28
	adiw R30,15
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,241  ; offset = 15
	sbci R17,255
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 2335
; 		 	   	  	 mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2336
; 			   	  	 frame_tx = YES;
	ldi R24,1
	sts _frame_tx,R24
	.dbline 2337
; 					 }
	xjmp L468
L1651:
	.dbline 2338
; 				  else{
	.dbline 2339
; 				  	 OID_check1 = 0;
	clr R2
	sts _OID_check1,R2
	.dbline 2340
; 			   	  	 OID_check0 = 0;
	sts _OID_check0,R2
	.dbline 2341
; 				  	 frame_tx = NO;
	sts _frame_tx,R2
	.dbline 2343
; 				  	 //ERROR_LED_ON;
; 					 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2344
; 					 frame_count = 0;  // reset count
	sts _frame_count,R2
	.dbline 2346
; 					 // return code
; 					 MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_PARAM_BADVAL; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R30,R24
	adc R31,R25
	ldi R24,18
	std z+0,R24
	.dbline 2347
; 					 }
	.dbline 2348
; 				  }
	.dbline 2349
; 			   }
	.dbline 2350
; 			}
	xjmp L468
L1641:
	.dbline 2352
; 		 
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
	breq X446
	xjmp L1668
X446:
X309:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X447
	xjmp L1668
X447:
X310:
	.dbline 2352
	.dbline 2353
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2354
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2355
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
	.dbline 2357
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
	.dbline 2358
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
	.dbline 2360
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
	.dbline 2362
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
	.dbline 2363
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
	.dbline 2364
; 			}
	xjmp L468
L1668:
	.dbline 2366
; 	 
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
	brne L1693
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1693
X312:
	.dbline 2366
	.dbline 2367
; 		 	frame_count = MultiFrameMessageTransmission(Response31, Response31_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response31_Message
	ldi R19,>_Response31_Message
	ldi R24,<_Response31
	ldi R25,>_Response31
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2368
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2369
; 		 	}
	xjmp L468
L1693:
	.dbline 2370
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
	brne L1699
X313:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1699
X314:
	.dbline 2370
	.dbline 2371
; 		 	frame_count = MultiFrameMessageTransmission(Response32, Response32_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Response32_Message
	ldi R19,>_Response32_Message
	ldi R24,<_Response32
	ldi R25,>_Response32
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2372
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2373
; 			}
	xjmp L468
L1699:
	.dbline 2374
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
	breq X448
	xjmp L1705
X448:
X315:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X449
	xjmp L1705
X449:
X316:
	.dbline 2374
	.dbline 2375
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2376
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2377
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
	.dbline 2379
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
	.dbline 2380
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
	.dbline 2382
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
	.dbline 2384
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
	.dbline 2385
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
	.dbline 2386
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
	.dbline 2387
; 			}
	xjmp L468
L1705:
	.dbline 2432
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
	breq X450
	xjmp L1732
X450:
X317:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X451
	xjmp L1732
X451:
X318:
	.dbline 2432
	.dbline 2433
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2434
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2435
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
	.dbline 2437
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
	.dbline 2438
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
	.dbline 2440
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
	.dbline 2442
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
	.dbline 2443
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
	.dbline 2445
; 			//aes3_output = MOb_buffer[MOB_index].buffer[5];
; 			}
	xjmp L468
L1732:
	.dbline 2447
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
	breq X452
	xjmp L1757
X452:
X319:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X453
	xjmp L1757
X453:
X320:
	.dbline 2447
	.dbline 2448
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2449
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2450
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
	.dbline 2452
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
	.dbline 2453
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
	.dbline 2455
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
	.dbline 2457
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
	.dbline 2458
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
	.dbline 2459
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
	.dbline 2460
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
	.dbline 2461
; 			}
	xjmp L468
L1757:
	.dbline 2462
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
	breq X454
	xjmp L1786
X454:
X321:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	breq X455
	xjmp L1786
X455:
X322:
	.dbline 2462
	.dbline 2463
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2464
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2465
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
	.dbline 2467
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
	.dbline 2468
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
	.dbline 2470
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
	.dbline 2472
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
	.dbline 2473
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
	.dbline 2474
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
	.dbline 2475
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
	.dbline 2476
; 			}
	xjmp L468
L1786:
	.dbline 2477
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
	breq X456
	xjmp L1815
X456:
X323:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	breq X457
	xjmp L1815
X457:
X324:
	.dbline 2477
	.dbline 2478
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2479
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2480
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
	.dbline 2482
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
	.dbline 2483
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
	.dbline 2485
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
	.dbline 2487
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
	.dbline 2488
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
	.dbline 2489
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
	.dbline 2490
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
	.dbline 2491
; 			}
	xjmp L468
L1815:
	.dbline 2492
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
	breq X458
	xjmp L1844
X458:
X325:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	breq X459
	xjmp L1844
X459:
X326:
	.dbline 2492
	.dbline 2493
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2494
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2495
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
	.dbline 2497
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
	.dbline 2498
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
	.dbline 2500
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
	.dbline 2502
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
	.dbline 2503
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
	.dbline 2504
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
	.dbline 2505
; 			}
	xjmp L468
L1844:
	.dbline 2506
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
	breq X460
	xjmp L1871
X460:
X327:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	breq X461
	xjmp L1871
X461:
X328:
	.dbline 2506
	.dbline 2507
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2508
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2509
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
	.dbline 2511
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
	.dbline 2512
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
	.dbline 2514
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
	.dbline 2516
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
	.dbline 2517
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
	.dbline 2518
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
	.dbline 2519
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
	.dbline 2520
; 			}
	xjmp L468
L1871:
	.dbline 2521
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
	breq X462
	xjmp L1900
X462:
X329:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	breq X463
	xjmp L1900
X463:
X330:
	.dbline 2521
	.dbline 2522
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2523
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2524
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
	.dbline 2526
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
	.dbline 2527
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
	.dbline 2529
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
	.dbline 2531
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
	.dbline 2532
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
	.dbline 2533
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
	.dbline 2534
; 			}
	xjmp L468
L1900:
	.dbline 2536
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
	breq X464
	xjmp L1927
X464:
X331:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X465
	xjmp L1927
X465:
X332:
	.dbline 2536
	.dbline 2537
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2538
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2539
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
	.dbline 2541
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
	.dbline 2542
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
	.dbline 2544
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
	.dbline 2546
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
	.dbline 2547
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
	.dbline 2548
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
	.dbline 2549
; 			}
	xjmp L468
L1927:
	.dbline 2550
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
	breq X466
	xjmp L1954
X466:
X333:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,49
	breq X467
	xjmp L1954
X467:
X334:
	.dbline 2550
	.dbline 2551
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2552
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2553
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
	.dbline 2555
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
	.dbline 2556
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
	.dbline 2558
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
	.dbline 2560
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
	.dbline 2561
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
	.dbline 2562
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
	.dbline 2563
; 			}
	xjmp L468
L1954:
	.dbline 2564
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
	breq X468
	xjmp L1981
X468:
X335:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,50
	breq X469
	xjmp L1981
X469:
X336:
	.dbline 2564
	.dbline 2565
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2566
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2567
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
	.dbline 2569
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
	.dbline 2570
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
	.dbline 2572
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
	.dbline 2574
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
	.dbline 2575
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
	.dbline 2576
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
	.dbline 2577
; 			}
	xjmp L468
L1981:
	.dbline 2580
; 		
; 		 
; 		 else{
	.dbline 2582
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2583
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2585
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
	.dbline 2586
; 		 	 }
	.dbline 2587
; 		 break;
	xjmp L468
L2009:
	.dbline 2590
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2591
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
	brne L2010
X337:
	.dbline 2591
	.dbline 2592
; 		 	frame_count = MultiFrameMessageTransmission(MenuSet, MenuSet_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuSet_Message
	ldi R19,>_MenuSet_Message
	ldi R24,<_MenuSet
	ldi R25,>_MenuSet
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2593
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2594
; 		 	}
	xjmp L468
L2010:
	.dbline 2595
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
	brne L2014
X338:
	.dbline 2595
	.dbline 2596
; 		 	frame_count = MultiFrameMessageTransmission(MenuSet1, MenuSet1_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuSet1_Message
	ldi R19,>_MenuSet1_Message
	ldi R24,<_MenuSet1
	ldi R25,>_MenuSet1
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2597
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2598
; 		 	}
	xjmp L468
L2014:
	.dbline 2600
; 		 
; 		 else{
	.dbline 2602
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2603
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2605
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
	.dbline 2606
; 			  }
	.dbline 2607
; 		 break;
	xjmp L468
L2019:
	.dbline 2609
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2610
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2611
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2613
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
	brne L2020
X339:
	.dbline 2613
	.dbline 2615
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
	.dbline 2617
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
	.dbline 2619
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
	.dbline 2620
; 			}
	xjmp L468
L2020:
	.dbline 2621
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
	brne L2031
X340:
	.dbline 2621
	.dbline 2623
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
	.dbline 2625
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
	.dbline 2627
; 			// submenu count
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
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
	.dbline 2628
; 			}
	xjmp L468
L2031:
	.dbline 2630
; 		 
; 		 else {
	.dbline 2632
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2633
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2635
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
	.dbline 2637
; 		 	 
; 			  }
	.dbline 2638
; 		 break;
	xjmp L468
L2043:
	.dbline 2640
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2641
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
	brne L2044
X341:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2044
X342:
	.dbline 2641
	.dbline 2642
; 		 	frame_count = MultiFrameMessageTransmission(MenuName, MenuName_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName_Message
	ldi R19,>_MenuName_Message
	ldi R24,<_MenuName
	ldi R25,>_MenuName
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2643
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2644
; 		 	}
	xjmp L468
L2044:
	.dbline 2645
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	brne L2050
X343:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L2050
X344:
	.dbline 2645
	.dbline 2646
; 		 	frame_count = MultiFrameMessageTransmission(MenuName2, MenuName2_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName2_Message
	ldi R19,>_MenuName2_Message
	ldi R24,<_MenuName2
	ldi R25,>_MenuName2
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2647
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2648
; 		 	}
	xjmp L468
L2050:
	.dbline 2649
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	brne L2056
X345:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2056
X346:
	.dbline 2649
	.dbline 2650
; 		 	frame_count = MultiFrameMessageTransmission(MenuName1, MenuName1_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName1_Message
	ldi R19,>_MenuName1_Message
	ldi R24,<_MenuName1
	ldi R25,>_MenuName1
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2651
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2652
; 		 	}
	xjmp L468
L2056:
	.dbline 2653
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	brne L2062
X347:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2062
X348:
	.dbline 2653
	.dbline 2654
; 		 	frame_count = MultiFrameMessageTransmission(MenuName3, MenuName3_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName3_Message
	ldi R19,>_MenuName3_Message
	ldi R24,<_MenuName3
	ldi R25,>_MenuName3
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2655
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2656
; 		 	}
	xjmp L468
L2062:
	.dbline 2657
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
	brne L2068
X349:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2068
X350:
	.dbline 2657
	.dbline 2658
; 		 	frame_count = MultiFrameMessageTransmission(MenuName0, MenuName0_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuName0_Message
	ldi R19,>_MenuName0_Message
	ldi R24,<_MenuName0
	ldi R25,>_MenuName0
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2659
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2660
; 		 	}
	xjmp L468
L2068:
	.dbline 2661
; 		 else{
	.dbline 2663
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2664
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2666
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
	.dbline 2668
; 		 	 
; 			  }
	.dbline 2669
; 		 break;
	xjmp L468
L2075:
	.dbline 2671
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2672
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
	brne L2076
X351:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2076
X352:
	.dbline 2672
	.dbline 2673
; 		 	frame_count = MultiFrameMessageTransmission(Menu0OID, Menu0OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu0OID_Message
	ldi R19,>_Menu0OID_Message
	ldi R24,<_Menu0OID
	ldi R25,>_Menu0OID
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2674
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2675
; 		 	}
	xjmp L468
L2076:
	.dbline 2676
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	brne L2082
X353:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L2082
X354:
	.dbline 2676
	.dbline 2677
; 		 	frame_count = MultiFrameMessageTransmission(Menu3OID, Menu3OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu3OID_Message
	ldi R19,>_Menu3OID_Message
	ldi R24,<_Menu3OID
	ldi R25,>_Menu3OID
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2678
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2679
; 		 	}
	xjmp L468
L2082:
	.dbline 2680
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
	brne L2088
X355:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2088
X356:
	.dbline 2680
	.dbline 2681
; 		 	frame_count = MultiFrameMessageTransmission(Menu1OID, Menu1OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu1OID_Message
	ldi R19,>_Menu1OID_Message
	ldi R24,<_Menu1OID
	ldi R25,>_Menu1OID
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2682
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2683
; 		 	}
	xjmp L468
L2088:
	.dbline 2684
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	brne L2094
X357:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2094
X358:
	.dbline 2684
	.dbline 2685
; 		 	frame_count = MultiFrameMessageTransmission(Menu2OID, Menu2OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu2OID_Message
	ldi R19,>_Menu2OID_Message
	ldi R24,<_Menu2OID
	ldi R25,>_Menu2OID
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2686
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2687
; 		 	}
	xjmp L468
L2094:
	.dbline 2688
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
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
	brne L2100
X359:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2100
X360:
	.dbline 2688
	.dbline 2689
; 		 	frame_count = MultiFrameMessageTransmission(Menu4OID, Menu4OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Menu4OID_Message
	ldi R19,>_Menu4OID_Message
	ldi R24,<_Menu4OID
	ldi R25,>_Menu4OID
	movw R30,R28
	adiw R30,8
	ldi R16,7
	ldi R17,0
	st -y,R31
	st -y,R30
	st -y,R25
	st -y,R24
	xcall asgnblk
	movw R16,R28
	subi R16,248  ; offset = 8
	sbci R17,255
	xcall _MultiFrameMessageTransmission
	mov R12,R16
	sts _frame_count,R12
	.dbline 2690
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2691
; 		 	}
	xjmp L468
L2100:
	.dbline 2692
; 		 else {
	.dbline 2694
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2695
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2697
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
	.dbline 2699
; 		 	 
; 			  } 
	.dbline 2700
; 		 break;
	xjmp L468
L2107:
	.dbline 2702
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2703
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2704
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2706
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
	.dbline 2707
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 2708
; 		 break;
	xjmp L468
L2109:
	.dbline 2710
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2712
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2713
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2715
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
	.dbline 2716
; 		 break;
	xjmp L468
L2111:
	.dbline 2718
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2720
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2721
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2723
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
	.dbline 2724
; 		 break;
	xjmp L468
L2113:
	.dbline 2726
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2728
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2729
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2731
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
	.dbline 2732
; 		 break;
	xjmp L468
L467:
	.dbline 2735
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2737
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2738
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2740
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
	.dbline 2741
; 		}
L468:
	.dbline -2
L466:
	.dbline 0 ; func end
	adiw R28,22
	xjmp pop_xgsetF03C
	.dbsym r temp 22 i
	.dbsym r i 20 i
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 2745
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 2747
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 2749
;  
;  WDR();
	wdr
	.dbline 2751
;  
;  SAVE_DATA(11, aes1_alarm);    
	lds R18,_aes1_alarm
	ldi R16,11
	xcall _SAVE_DATA
	.dbline 2753
; 
;  WDR();
	wdr
	.dbline 2755
;  
;  SAVE_DATA(13, aes2_alarm);    
	lds R18,_aes2_alarm
	ldi R16,13
	xcall _SAVE_DATA
	.dbline 2757
;  
;  WDR();
	wdr
	.dbline -2
L2117:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 2771
;  
; /* SAVE_DATA(14, dialnorm_enable); 
;  
;  WDR();
;  
;  SAVE_DATA(15, reference_sel); 
;  
;  WDR();*/
;  
;  
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 2772
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L2119
X470:
	.dbline 2772
	.dbline 2774
;  	
; 	WDR();
	wdr
	.dbline 2775
; 	aes1_alarm = EEPROMread(11);
	ldi R16,11
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _aes1_alarm,R16
	.dbline 2776
;  	aes2_alarm = EEPROMread(13);
	ldi R16,13
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _aes2_alarm,R10
	.dbline 2779
; /* 	dialnorm_enable = EEPROMread(14);
; 	reference_sel = EEPROMread(15);*/
; 	WDR();
	wdr
	.dbline 2780
; 	}
L2119:
	.dbline -2
L2118:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\M62XX\M6205\Software\atmel\WORKIN~1\Dashboard.c
_metadata_removal::
	.blkb 1
	.dbsym e metadata_removal _metadata_removal c
_agc_or_leveler::
	.blkb 1
	.dbsym e agc_or_leveler _agc_or_leveler c
_Receive35::
	.blkb 7
	.dbstruct 0 7 .2
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbfield 4 message_error c
	.dbfield 5 received_length i
	.dbend
	.dbsym e Receive35 _Receive35 S[.2]
_Receive34::
	.blkb 7
	.dbsym e Receive34 _Receive34 S[.2]
_Receive33::
	.blkb 7
	.dbsym e Receive33 _Receive33 S[.2]
_Receive32::
	.blkb 7
	.dbsym e Receive32 _Receive32 S[.2]
_Receive31::
	.blkb 7
	.dbsym e Receive31 _Receive31 S[.2]
_Response35::
	.blkb 7
	.dbsym e Response35 _Response35 S[.2]
_Response34::
	.blkb 7
	.dbsym e Response34 _Response34 S[.2]
_Response33::
	.blkb 7
	.dbsym e Response33 _Response33 S[.2]
_Response32::
	.blkb 7
	.dbsym e Response32 _Response32 S[.2]
_Response31::
	.blkb 7
	.dbsym e Response31 _Response31 S[.2]
_ParameterWebsite::
	.blkb 7
	.dbsym e ParameterWebsite _ParameterWebsite S[.2]
_ParamWebsite::
	.blkb 7
	.dbsym e ParamWebsite _ParamWebsite S[.2]
_ParameterName::
	.blkb 7
	.dbsym e ParameterName _ParameterName S[.2]
_ParamName::
	.blkb 7
	.dbsym e ParamName _ParamName S[.2]
_ParamManuName::
	.blkb 7
	.dbsym e ParamManuName _ParamManuName S[.2]
_ParamSoftwareRev::
	.blkb 7
	.dbsym e ParamSoftwareRev _ParamSoftwareRev S[.2]
_ParamProductName::
	.blkb 7
	.dbsym e ParamProductName _ParamProductName S[.2]
_ParameterManu::
	.blkb 7
	.dbsym e ParameterManu _ParameterManu S[.2]
_ParameterSoftware::
	.blkb 7
	.dbsym e ParameterSoftware _ParameterSoftware S[.2]
_ParameterProduct::
	.blkb 7
	.dbsym e ParameterProduct _ParameterProduct S[.2]
_MenuName3::
	.blkb 7
	.dbsym e MenuName3 _MenuName3 S[.2]
_MenuName2::
	.blkb 7
	.dbsym e MenuName2 _MenuName2 S[.2]
_MenuName1::
	.blkb 7
	.dbsym e MenuName1 _MenuName1 S[.2]
_MenuName0::
	.blkb 7
	.dbsym e MenuName0 _MenuName0 S[.2]
_MenuName::
	.blkb 7
	.dbsym e MenuName _MenuName S[.2]
_MenuSet2::
	.blkb 7
	.dbsym e MenuSet2 _MenuSet2 S[.2]
_MenuSet1::
	.blkb 7
	.dbsym e MenuSet1 _MenuSet1 S[.2]
_MenuSet::
	.blkb 7
	.dbsym e MenuSet _MenuSet S[.2]
_Menu4OID::
	.blkb 7
	.dbsym e Menu4OID _Menu4OID S[.2]
_Menu3OID::
	.blkb 7
	.dbsym e Menu3OID _Menu3OID S[.2]
_Menu2OID::
	.blkb 7
	.dbsym e Menu2OID _Menu2OID S[.2]
_Menu1OID::
	.blkb 7
	.dbsym e Menu1OID _Menu1OID S[.2]
_Menu0OID::
	.blkb 7
	.dbsym e Menu0OID _Menu0OID S[.2]
_ParamOIDS::
	.blkb 7
	.dbsym e ParamOIDS _ParamOIDS S[.2]
_Response2E::
	.blkb 7
	.dbsym e Response2E _Response2E S[.2]
_Parameter2E::
	.blkb 7
	.dbsym e Parameter2E _Parameter2E S[.2]
_Parameter332::
	.blkb 7
	.dbsym e Parameter332 _Parameter332 S[.2]
_Parameter331::
	.blkb 7
	.dbsym e Parameter331 _Parameter331 S[.2]
_Parameter330::
	.blkb 7
	.dbsym e Parameter330 _Parameter330 S[.2]
_Parameter2D::
	.blkb 7
	.dbsym e Parameter2D _Parameter2D S[.2]
_Parameter323::
	.blkb 7
	.dbsym e Parameter323 _Parameter323 S[.2]
_Parameter31F::
	.blkb 7
	.dbsym e Parameter31F _Parameter31F S[.2]
_Parameter31E::
	.blkb 7
	.dbsym e Parameter31E _Parameter31E S[.2]
_Parameter31D::
	.blkb 7
	.dbsym e Parameter31D _Parameter31D S[.2]
_Parameter31C::
	.blkb 7
	.dbsym e Parameter31C _Parameter31C S[.2]
_Parameter31B::
	.blkb 7
	.dbsym e Parameter31B _Parameter31B S[.2]
_Parameter31A::
	.blkb 7
	.dbsym e Parameter31A _Parameter31A S[.2]
_Parameter3E::
	.blkb 7
	.dbsym e Parameter3E _Parameter3E S[.2]
_Parameter3D::
	.blkb 7
	.dbsym e Parameter3D _Parameter3D S[.2]
_Parameter3C::
	.blkb 7
	.dbsym e Parameter3C _Parameter3C S[.2]
_Parameter35::
	.blkb 7
	.dbsym e Parameter35 _Parameter35 S[.2]
_Parameter34::
	.blkb 7
	.dbsym e Parameter34 _Parameter34 S[.2]
_Parameter33::
	.blkb 7
	.dbsym e Parameter33 _Parameter33 S[.2]
_Parameter32::
	.blkb 7
	.dbsym e Parameter32 _Parameter32 S[.2]
_Parameter31::
	.blkb 7
	.dbsym e Parameter31 _Parameter31 S[.2]
_Parameter2C::
	.blkb 7
	.dbsym e Parameter2C _Parameter2C S[.2]
_Parameter2B::
	.blkb 7
	.dbsym e Parameter2B _Parameter2B S[.2]
_Parameter2A::
	.blkb 7
	.dbsym e Parameter2A _Parameter2A S[.2]
_Parameter29::
	.blkb 7
	.dbsym e Parameter29 _Parameter29 S[.2]
_Parameter28::
	.blkb 7
	.dbsym e Parameter28 _Parameter28 S[.2]
_Parameter27::
	.blkb 7
	.dbsym e Parameter27 _Parameter27 S[.2]
_Parameter26::
	.blkb 7
	.dbsym e Parameter26 _Parameter26 S[.2]
_Parameter25::
	.blkb 7
	.dbsym e Parameter25 _Parameter25 S[.2]
_Parameter24::
	.blkb 7
	.dbsym e Parameter24 _Parameter24 S[.2]
_Parameter23B::
	.blkb 7
	.dbsym e Parameter23B _Parameter23B S[.2]
_Parameter22B::
	.blkb 7
	.dbsym e Parameter22B _Parameter22B S[.2]
_Parameter23A::
	.blkb 7
	.dbsym e Parameter23A _Parameter23A S[.2]
_Parameter22A::
	.blkb 7
	.dbsym e Parameter22A _Parameter22A S[.2]
_Parameter21::
	.blkb 7
	.dbsym e Parameter21 _Parameter21 S[.2]
_paes2_alarm::
	.blkb 1
	.dbsym e paes2_alarm _paes2_alarm c
_paes1_alarm::
	.blkb 1
	.dbsym e paes1_alarm _paes1_alarm c
_vanc_detected::
	.blkb 1
	.dbsym e vanc_detected _vanc_detected c
_lock50_5994::
	.blkb 1
	.dbsym e lock50_5994 _lock50_5994 c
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
; 
; }
;  
