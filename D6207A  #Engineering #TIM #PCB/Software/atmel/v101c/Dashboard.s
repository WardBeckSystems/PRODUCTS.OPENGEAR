	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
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
_MenuNameDolbyE_Message::
	.byte 0,0
	.byte 2,17
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'E,32
	.byte 'M,'e
	.byte 't,'a
	.byte 'd,'a
	.byte 't,'a
	.byte 0
	.dbsym e MenuNameDolbyE_Message _MenuNameDolbyE_Message A[21:21]kc
_MenuNameDolbyAC3_Message::
	.byte 0,0
	.byte 3,19
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'A,'C
	.byte 51,32
	.byte 'M,'e
	.byte 't,'a
	.byte 'd,'a
	.byte 't,'a
	.byte 0
	.dbsym e MenuNameDolbyAC3_Message _MenuNameDolbyAC3_Message A[23:23]kc
_Menu1OID_Message::
	.byte 0,0
	.byte 1,4
	.byte 2,4
	.byte 2,2
	.byte 2,3
	.byte 2,11
	.dbsym e Menu1OID_Message _Menu1OID_Message A[12:12]kc
_Menu2OID_Message::
	.byte 0,1
	.byte 0,7
	.byte 3,2
	.byte 3,3
	.byte 3,1
	.byte 3,13
	.byte 3,14
	.byte 3,12
	.byte 3,6
	.dbsym e Menu2OID_Message _Menu2OID_Message A[18:18]kc
_Menu3OID_Message::
	.byte 0,1
	.byte 0,6
	.byte 3,2
	.byte 3,3
	.byte 3,1
	.byte 3,13
	.byte 3,14
	.byte 3,6
	.dbsym e Menu3OID_Message _Menu3OID_Message A[16:16]kc
_MenuDolbyEOID_Message::
	.byte 0,0
	.byte 2,7
	.byte 2,5
	.byte 2,6
	.byte 2,7
	.byte 2,9
	.byte 2,12
	.byte 2,13
	.byte 2,11
	.dbsym e MenuDolbyEOID_Message _MenuDolbyEOID_Message A[18:18]kc
_MenuDolbyAC3OID_Message::
	.byte 0,0
	.byte 3,8
	.byte 2,5
	.byte 2,6
	.byte 2,7
	.byte 2,8
	.byte 2,10
	.byte 2,12
	.byte 2,13
	.byte 2,11
	.dbsym e MenuDolbyAC3OID_Message _MenuDolbyAC3OID_Message A[20:20]kc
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
	.byte 0,23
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
	.byte 2,5
	.byte 2,6
	.byte 2,7
	.byte 2,8
	.byte 2,9
	.byte 2,10
	.byte 2,12
	.byte 2,13
	.byte 3,1
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[52:52]kc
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,5
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,49
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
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
_Parameter24A_Message::
	.byte 0,2
	.byte 4,205
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'S
	.byte 'i,'g
	.byte 'n,'a
	.byte 'l,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 183,7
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
	.byte 2,21
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 49,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,3
	.byte 1,21
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,32
	.byte 'U,'n
	.byte 'l,'o
	.byte 'c,'k
	.byte 'e,'d
	.byte 0,4
	.byte 1,30
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,32
	.byte 'i,'s
	.byte 32,'a
	.byte 32,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'S
	.byte 'i,'g
	.byte 'n,'a
	.byte 'l,0
	.byte 5,1
	.byte 34,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,49
	.byte 32,'i
	.byte 's,32
	.byte 'n,'o
	.byte 't,32
	.byte 'a,32
	.byte 'D,'o
	.byte 'l,'b
	.byte 'y,32
	.byte 'S,'i
	.byte 'g,'n
	.byte 'a,'l
	.byte 0,6
	.byte 1,34
	.byte 'A,'E
	.byte 'S,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,32
	.byte 50,32
	.byte 'i,'s
	.byte 32,'n
	.byte 'o,'t
	.byte 32,'a
	.byte 32,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'S
	.byte 'i,'g
	.byte 'n,'a
	.byte 'l,0
	.dbsym e Parameter24A_Message _Parameter24A_Message A[210:210]kc
_Parameter24B_Message::
	.byte 0,2
	.byte 4,'f
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'S
	.byte 'i,'g
	.byte 'n,'a
	.byte 'l,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0,10
	.byte 'P,4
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
	.byte 0
	.dbsym e Parameter24B_Message _Parameter24B_Message A[55:55]kc
_Parameter22A_Message::
	.byte 0,2
	.byte 2,'Y
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 17,'M
	.byte 'a,'i
	.byte 'n,32
	.byte 'A,'u
	.byte 'd,'i
	.byte 'o,32
	.byte 'I,'n
	.byte 'p,'u
	.byte 't,0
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
	.dbsym e Parameter22A_Message _Parameter22A_Message A[95:95]kc
_Parameter22B_Message::
	.byte 0,2
	.byte 2,'T
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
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
	.dbsym e Parameter22B_Message _Parameter22B_Message A[90:90]kc
_Parameter23A_Message::
	.byte 0,2
	.byte 3,62
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,50
	.byte 0,2
	.byte 43,4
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
	.byte 7,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,2
	.byte 7,'L
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.dbsym e Parameter23A_Message _Parameter23A_Message A[68:68]kc
_Parameter23B_Message::
	.byte 0,2
	.byte 3,91
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,50
	.byte 0,2
	.byte 'H,5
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
	.byte 0,4
	.byte 4,'N
	.byte 47,'A
	.byte 0
	.dbsym e Parameter23B_Message _Parameter23B_Message A[97:97]kc
_Parameter25_Message::
	.byte 0,2
	.byte 5,37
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
	.byte 0,0
	.byte 4,50
	.byte 47,48
	.byte 0,0
	.byte 1,4
	.byte 53,46
	.byte 49,0
	.dbsym e Parameter25_Message _Parameter25_Message A[42:42]kc
_Parameter26_Message::
	.byte 0,2
	.byte 6,24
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
	.dbsym e Parameter26_Message _Parameter26_Message A[28:28]kc
_Parameter27_Message::
	.byte 0,2
	.byte 7,58
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 15,'B
	.byte 'i,'t
	.byte 's,'t
	.byte 'r,'e
	.byte 'a,'m
	.byte 32,'M
	.byte 'o,'d
	.byte 'e,0
	.byte 2,35
	.byte 2,0
	.byte 0,14
	.byte 'M,'a
	.byte 'i,'n
	.byte 32,'C
	.byte 'o,'m
	.byte 'p,'l
	.byte 'e,'t
	.byte 'e,0
	.byte 0,1
	.byte 14,'M
	.byte 'a,'i
	.byte 'n,32
	.byte 'C,'o
	.byte 'm,'p
	.byte 'l,'e
	.byte 't,'e
	.byte 0
	.dbsym e Parameter27_Message _Parameter27_Message A[63:63]kc
_Parameter28_Message::
	.byte 0,2
	.byte 8,42
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 9,'D
	.byte 'a,'t
	.byte 'a,'r
	.byte 'a,'t
	.byte 'e,0
	.byte 2,25
	.byte 2,0
	.byte 0,9
	.byte 51,56
	.byte 52,32
	.byte 'k,'b
	.byte 'p,'s
	.byte 0,0
	.byte 1,9
	.byte 52,52
	.byte 56,32
	.byte 'k,'b
	.byte 'p,'s
	.byte 0
	.dbsym e Parameter28_Message _Parameter28_Message A[47:47]kc
_Parameter29_Message::
	.byte 0,2
	.byte 9,41
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 11,'R
	.byte 'e,'s
	.byte 'o,'l
	.byte 'u,'t
	.byte 'i,'o
	.byte 'n,0
	.byte 2,21
	.byte 2,0
	.byte 0,7
	.byte 49,54
	.byte 45,'b
	.byte 'i,'t
	.byte 0,0
	.byte 1,7
	.byte 50,48
	.byte 45,'b
	.byte 'i,'t
	.byte 0
	.dbsym e Parameter29_Message _Parameter29_Message A[45:45]kc
_Parameter2A_Message::
	.byte 0,2
	.byte 10,28
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 13,'M
	.byte 'i,'x
	.byte 'i,'n
	.byte 'g,32
	.byte 'L,'e
	.byte 'v,'e
	.byte 'l,0
	.byte 1,6
	.byte 0,'Q
	.byte 0,'o
	.byte 0,1
	.dbsym e Parameter2A_Message _Parameter2A_Message A[32:32]kc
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
_Parameter2C_Message::
	.byte 0,2
	.byte 12,41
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
	.dbsym e Parameter2C_Message _Parameter2C_Message A[45:45]kc
_Parameter2D_Message::
	.byte 0,2
	.byte 13,43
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
	.dbsym e Parameter2D_Message _Parameter2D_Message A[47:47]kc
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.dbsym e mode _mode c
_main_audio_sel::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
_reference_sel::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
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
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
_send_dolby_e_menu_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.dbsym e send_dolby_e_menu_change _send_dolby_e_menu_change c
_send_dolby_ac3_menu_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.dbsym e send_dolby_ac3_menu_change _send_dolby_ac3_menu_change c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 387
; // Dashboard.c
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "common.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; #include "CAN.h"
; 
; unsigned char dashboard_enabled = YES;
; void SAVE_INFORMATION_EEPROM(void);
; void RESTORE_INFORMATION_EEPROM(void);
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuNameDolbyE_Message[] = {0x00, 0x00, 0x02, 17, chD, cho, chl, chb, chy, SPACE, chE, SPACE, chM, che, cht, cha, chd, cha, cht, cha, NULL}; 
; const char MenuNameDolbyAC3_Message[] = {0x00, 0x00, 0x03, 19, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, SPACE, chM, che, cht, cha, chd, cha, cht, cha, NULL}; 
; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 4, 0x02, 0x04, 0x02, 0x02, 0x02, 0x03, 0x02, 0x0B};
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
; const char MenuDolbyEOID_Message[] = {0x00, 0x00, 0x02, 7, 2,5, 2,6, 2,7, 2,9, 2, 0x0C, 2, 0x0D, 2, 0x0b}; 
; const char MenuDolbyAC3OID_Message[] = {0x00, 0x00, 0x03, 8, 2,5, 2,6, 2,7, 2,8, 2, 0x0A, 2,0x0c, 2, 0x0d, 2, 0x0b}; 
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 23, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
; 							0x01, 0x02, 0x02, 0x02, 0x02, 0x04, 0x02, 0x0B, 0x03, 0x0C, 
; 							0x03, 0x0D, 0x03, 0x0E, 0x01, 0x04, 2,3, 3,3, 3, 6, 3,2, 
; 							2,5, 2,6, 2,7, 2,8,2,9, 2, 0x0A, 2,0x0c, 2, 0x0D, 
; 							3,1, }; 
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
; #ifdef AES2_AVAILABLE
; //SIGNAL STATUS
; const char Parameter24A_Message[] = {0x00, 0x02, 0x04, 205, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 183, 7, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
; 							0x02, 0x02, 21, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 21, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							0x04, 0x01, 30, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chi, chs, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL, 
; 							0x05, 0x01, 34, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chi, chs, SPACE, chn, cho, cht, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL,
; 							0x06, 0x01, 34, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chi, chs, SPACE, chn, cho, cht, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL,
; 							};
; 
; const char Parameter24B_Message[] = {0x00, 0x02, 0x04, 102, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 80, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
; 							};
; 							
; 							
; 
; // AES1
; const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chM, cha, chi, chn, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 84, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; 							
; #endif
; #ifndef AES2_AVAILABLE
; // SIGNAL STATUS
; const char Parameter24A_Message[] = {0x00, 0x02, 0x04, 85, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 61, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc ,chk, NULL, 
; 							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							};
; 
; const char Parameter24B_Message[] = {0x00, 0x02, 0x04, 94, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 72, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
; 							0x02, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chA, chc, cht, chi, chv, che, NULL, 
; 							0x03, 0x00, 19, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chA, chc, cht, chi, chv, che, NULL,
; 							};
; 							
; // AES1
; /*const char Parameter22_Message[] = {0x00, 0x02, 0x02, 82, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};*/
; const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 84, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 89, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chM, cha, chi, chn, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 							
; 							
; #endif
; unsigned char descriptor_change3;
; 
; // AES2 
; const char Parameter23A_Message[] = {0x00, 0x02, 0x03, 62, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 43, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x03, 7, chL, cho, chc, chk, che, chd, NULL,
; 							0x00, 0x02, 7, chL, cho, chc, chk, che, chd, NULL,
; 							};
; const char Parameter23B_Message[] = {0x00, 0x02, 0x03, 91, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 72, 5, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							0x00, 0x04, 4, chN, F_SLASH, chA, NULL, 
; 							};
; 
; // Dolby Configuration
; const char Parameter25_Message[] = {0x00, 0x02, 0x05, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chC, cho, chn, chf, chi, chg, chu, chr, cha, cht, chi, cho, chn, NULL, 
; 							CHOICE_CONSTRAINT, 15, 2, 
; 							0x00, 0x00, 4, NO2, F_SLASH, NO0, NULL, 
; 							0x00, 0x01, 4, NO5, DOT, NO1, NULL, 
; 							};
; 							
; // DIALNORM
; const char Parameter26_Message[] = {0x00, 0x02, 0x06, 24, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Bitstream Mode
; const char Parameter27_Message[] = {0x00, 0x02, 0x07, 58, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chB, chi, cht, chs, cht, chr, che, cha, chm, SPACE, chM, cho, chd, che, NULL, 
; 							CHOICE_CONSTRAINT, 35, 2, 
; 							0x00, 0x00, 14, chM, cha, chi, chn, SPACE, chC, cho, chm, chp, chl, che, cht, che, NULL,
; 							0x00, 0x01, 14, chM, cha, chi, chn, SPACE, chC, cho, chm, chp, chl, che, cht, che, NULL,
; 							 
; 							};
; // DataRate
; const char Parameter28_Message[] = {0x00, 0x02, 0x08, 42, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, cha, cht, cha, chr, cha, cht, che, NULL, 
; 							CHOICE_CONSTRAINT, 25, 2, 
; 							0x00, 0x00, 9, NO3, NO8, NO4, SPACE, chk, chb, chp, chs, NULL,
; 							0x00, 0x01, 9, NO4, NO4, NO8, SPACE, chk, chb, chp, chs, NULL,
; 							};
; // Resolution
; const char Parameter29_Message[] = {0x00, 0x02, 0x09, 41, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 11, chR, che, chs, cho, chl, chu, cht, chi, cho, chn, NULL, 
; 							CHOICE_CONSTRAINT, 21, 2, 
; 							0x00, 0x00, 7, NO1, NO6, DASH, chb, chi, cht, NULL,
; 							0x00, 0x01, 7, NO2, NO0, DASH, chb, chi, cht, NULL,
; 							};
; // Mixing Level
; const char Parameter2A_Message[] = {0x00, 0x02, 0x0A, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chM, chi, chx, chi, chn, chg, SPACE, chL, che, chv, che, chl, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,81, 0x0, 111, 0,1};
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
; // Resolution
; const char Parameter2C_Message[] = {0x00, 0x02, 0x0C, 41, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 15, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Resolution
; const char Parameter2D_Message[] = {0x00, 0x02, 0x0D, 43, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; 									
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
; MultiFrameMessage Parameter22A, Parameter22B, Parameter23A, Parameter24A, Parameter24B;
; MultiFrameMessage Parameter2B, Parameter36, Parameter23B;
; MultiFrameMessage Parameter28, Parameter25, Parameter26, Parameter27, Parameter29, Parameter2A, Parameter2C, Parameter2D;
; 
; MultiFrameMessage Parameter31, Parameter32, Parameter33A, Parameter33B, Parameter3C, Parameter3D, Parameter3E;
; 
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, MenuDolbyEOID, MenuDolbyAC3OID, MenuSet1, MenuSet2, MenuSet;
; MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3, MenuNameDolbyE, MenuNameDolbyAC3;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; unsigned char send_dolby_e_menu_change = YES, send_dolby_ac3_menu_change = YES;
; 
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 388
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X38
	xjmp L4
X38:
X0:
	.dbline 388
	.dbline 389
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L6
X1:
	.dbline 389
	.dbline 390
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 391
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 392
; 	   if (active == INPUT1){
	lds R2,_active
	tst R2
	brne L8
X2:
	.dbline 392
	.dbline 393
; 	   	  if ((paes1_lock == DOLBY_E) || (aes1_lock == DOLBY_E))
	lds R24,_paes1_lock
	cpi R24,3
	breq L12
X3:
	mov R24,R3
	cpi R24,3
	brne L10
X4:
L12:
	.dbline 394
; 		  	 send_dolby_e_menu_change = YES;
	ldi R24,1
	sts _send_dolby_e_menu_change,R24
L10:
	.dbline 395
; 	   	  if ((paes1_lock == DOLBY_AC3) || (aes1_lock == DOLBY_AC3))
	lds R24,_paes1_lock
	cpi R24,2
	breq L15
X5:
	lds R24,_aes1_lock
	cpi R24,2
	brne L13
X6:
L15:
	.dbline 396
; 	      	 send_dolby_ac3_menu_change = YES;
	ldi R24,1
	sts _send_dolby_ac3_menu_change,R24
L13:
	.dbline 397
; 		  }
L8:
	.dbline 398
; 	   paes1_lock = aes1_lock;
	lds R2,_aes1_lock
	sts _paes1_lock,R2
	.dbline 399
; 	   signal_status_change = YES;
	ldi R24,1
	sts _signal_status_change,R24
	.dbline 400
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 401
; 	   }
	xjmp L7
L6:
	.dbline 403
; #ifdef AES2_AVAILABLE
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L16
X7:
	.dbline 403
	.dbline 404
;  	   parameter_refresh = AES2_LOCK;
	ldi R24,9
	sts _parameter_refresh,R24
	.dbline 405
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 406
; 	   if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	brne L18
X8:
	.dbline 406
	.dbline 407
; 	   	  if ((paes2_lock == DOLBY_E) || (aes2_lock == DOLBY_E))
	mov R24,R2
	cpi R24,3
	breq L22
X9:
	mov R24,R3
	cpi R24,3
	brne L20
X10:
L22:
	.dbline 408
; 		  	 send_dolby_e_menu_change = YES;
	ldi R24,1
	sts _send_dolby_e_menu_change,R24
L20:
	.dbline 409
; 	   	  if ((paes2_lock == DOLBY_AC3) || (aes2_lock == DOLBY_AC3))
	lds R24,_paes2_lock
	cpi R24,2
	breq L25
X11:
	lds R24,_aes2_lock
	cpi R24,2
	brne L23
X12:
L25:
	.dbline 410
; 	      	 send_dolby_ac3_menu_change = YES;
	ldi R24,1
	sts _send_dolby_ac3_menu_change,R24
L23:
	.dbline 411
; 		  }
L18:
	.dbline 412
; 	   paes2_lock = aes2_lock;
	lds R2,_aes2_lock
	sts _paes2_lock,R2
	.dbline 413
; 	   signal_status_change = YES;
	ldi R24,1
	sts _signal_status_change,R24
	.dbline 414
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 415
; 	   }
	xjmp L17
L16:
	.dbline 465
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
	breq L26
X13:
	.dbline 465
	.dbline 466
;  	   parameter_refresh = DIALNORM;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 467
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 468
; 	   pgroup_sel1 = group_sel1;
	lds R2,_group_sel1
	sts _pgroup_sel1,R2
	.dbline 469
; 	   }
	xjmp L27
L26:
	.dbline 470
;  	else if (downmix_type != pdownmix_type){
	lds R2,_pdownmix_type
	lds R3,_downmix_type
	cp R3,R2
	breq L28
X14:
	.dbline 470
	.dbline 471
;  	   parameter_refresh = DOWNMIX_TYPE;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 472
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 473
; 	   pdownmix_type = downmix_type;
	mov R2,R3
	sts _pdownmix_type,R2
	.dbline 474
; 	   }
	xjmp L29
L28:
	.dbline 475
; 	else if (mode != pmode){
	lds R2,_pmode
	lds R3,_mode
	cp R3,R2
	breq L30
X15:
	.dbline 475
	.dbline 476
;  	   parameter_refresh = MODE;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 477
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 478
; 	   pmode = mode;
	mov R2,R3
	sts _pmode,R2
	.dbline 479
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 481
; 	   //descriptor_change2 = YES;
; 	   descriptor_change = YES;
	sts _descriptor_change,R24
	.dbline 482
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 483
; 	   }
	xjmp L31
L30:
	.dbline 493
; /*	else if (auto_swap != pauto_swap){
;  	   parameter_refresh = AUTO_SWAP;
; 	   parameter_change = YES;
; 	   pauto_swap = auto_swap;
; 	   signal_status_change = YES;
; 	   //descriptor_change3 = YES;
; 	   //menu_change = YES;
; 	   //signal_status_change = YES;
; 	   }*/
; 	else if (reference_sel != preference_sel){
	lds R2,_preference_sel
	lds R3,_reference_sel
	cp R3,R2
	breq L32
X16:
	.dbline 493
	.dbline 494
;  	   parameter_refresh = REFERENCE_SELECTOR;
	ldi R24,6
	sts _parameter_refresh,R24
	.dbline 495
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 496
; 	   preference_sel = reference_sel;
	mov R2,R3
	sts _preference_sel,R2
	.dbline 497
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 498
; 	   }
	xjmp L33
L32:
	.dbline 505
; /*	else if (main_audio_sel != pmain_audio_sel){
;  	   parameter_refresh = MAIN_AUDIO_SELECTOR;
; 	   parameter_change = YES;
; 	   pmain_audio_sel = main_audio_sel;
; 	   signal_status_change = YES;
; 	   }*/
; 	else if (Dolby_card_installed != pDolby_card_installed){
	lds R2,_pDolby_card_installed
	lds R3,_Dolby_card_installed
	cp R3,R2
	breq L34
X17:
	.dbline 505
	.dbline 506
;  	   parameter_refresh = DOLBY_DECODER;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 507
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 508
; 	   pDolby_card_installed = Dolby_card_installed;
	mov R2,R3
	sts _pDolby_card_installed,R2
	.dbline 509
; 	   }
	xjmp L35
L34:
	.dbline 510
;     else if (active != pactive){
	lds R2,_pactive
	lds R3,_active
	cp R3,R2
	brne X39
	xjmp L36
X39:
X18:
	.dbline 510
	.dbline 511
; 	   if (active == INPUT2){
	mov R24,R3
	cpi R24,1
	brne L38
X19:
	.dbline 511
	.dbline 512
; 	   	  if ((paes2_lock == DOLBY_E) || (aes2_lock == DOLBY_E)){
	lds R24,_paes2_lock
	cpi R24,3
	breq L42
X20:
	lds R24,_aes2_lock
	cpi R24,3
	brne L40
X21:
L42:
	.dbline 512
	.dbline 514
; 		  	 //send_dolby_e_menu_change = YES;
; 			 parameter_refresh = DOLBY_AC3_MENU_STATUS;
	ldi R24,11
	sts _parameter_refresh,R24
	.dbline 515
; 	   		 parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 516
; 	   		 }
L40:
	.dbline 517
; 	   	  if ((paes2_lock == DOLBY_AC3) || (aes2_lock == DOLBY_AC3)){
	lds R24,_paes2_lock
	cpi R24,2
	breq L45
X22:
	lds R24,_aes2_lock
	cpi R24,2
	brne L39
X23:
L45:
	.dbline 517
	.dbline 519
; 	   	  	 //send_dolby_ac3_menu_change = YES;
; 			 parameter_refresh = DOLBY_AC3_MENU_STATUS;
	ldi R24,11
	sts _parameter_refresh,R24
	.dbline 520
; 	   		 parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 521
; 	   		 }
	.dbline 522
; 		  }
	xjmp L39
L38:
	.dbline 523
; 	   else{
	.dbline 524
; 	      if ((paes1_lock == DOLBY_E) || (aes1_lock == DOLBY_E)){
	lds R24,_paes1_lock
	cpi R24,3
	breq L48
X24:
	lds R24,_aes1_lock
	cpi R24,3
	brne L46
X25:
L48:
	.dbline 524
	.dbline 526
; 		  	 //send_dolby_e_menu_change = YES;
; 			 parameter_refresh = DOLBY_E_MENU_STATUS;
	ldi R24,10
	sts _parameter_refresh,R24
	.dbline 527
; 	   		 parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 528
; 	   		 }
L46:
	.dbline 529
; 	   	  if ((paes1_lock == DOLBY_AC3) || (aes1_lock == DOLBY_AC3)){
	lds R24,_paes1_lock
	cpi R24,2
	breq L51
X26:
	lds R24,_aes1_lock
	cpi R24,2
	brne L49
X27:
L51:
	.dbline 529
	.dbline 531
; 	   	  	 //send_dolby_ac3_menu_change = YES;
; 			 parameter_refresh = DOLBY_E_MENU_STATUS;
	ldi R24,10
	sts _parameter_refresh,R24
	.dbline 532
; 	   		 parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 533
; 	   		 }
L49:
	.dbline 534
; 		  }
L39:
	.dbline 536
; 	   //parameter_change = YES;
; 	   pactive = active;
	lds R2,_active
	sts _pactive,R2
	.dbline 537
; 	   }
	xjmp L37
L36:
	.dbline 538
; 	else if (menu_change == YES){
	lds R24,_menu_change
	cpi R24,1
	brne L52
X28:
	.dbline 538
	.dbline 539
; 	   parameter_refresh = MENU_CHANGE;
	ldi R24,15
	sts _parameter_refresh,R24
	.dbline 540
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 541
; 	   menu_change = NO;
	clr R2
	sts _menu_change,R2
	.dbline 542
; 	   }
	xjmp L53
L52:
	.dbline 543
; 	else if (descriptor_change == YES){
	lds R24,_descriptor_change
	cpi R24,1
	brne L54
X29:
	.dbline 543
	.dbline 544
; 	   parameter_refresh = DESCRIPTOR_CHANGE;
	ldi R24,12
	sts _parameter_refresh,R24
	.dbline 545
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 546
; 	   descriptor_change = NO;
	clr R2
	sts _descriptor_change,R2
	.dbline 547
; 	   }
	xjmp L55
L54:
	.dbline 548
; 	else if (descriptor_change2 == YES){
	lds R24,_descriptor_change2
	cpi R24,1
	brne L56
X30:
	.dbline 548
	.dbline 549
; 	   parameter_refresh = DESCRIPTOR_CHANGE2;
	ldi R24,13
	sts _parameter_refresh,R24
	.dbline 550
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 551
; 	   descriptor_change2 = NO;
	clr R2
	sts _descriptor_change2,R2
	.dbline 552
; 	   }
	xjmp L57
L56:
	.dbline 553
; 	else if (descriptor_change3 == YES){
	lds R24,_descriptor_change3
	cpi R24,1
	brne L58
X31:
	.dbline 553
	.dbline 554
; 	   parameter_refresh = DESCRIPTOR_CHANGE3;
	ldi R24,14
	sts _parameter_refresh,R24
	.dbline 555
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 556
; 	   descriptor_change3 = NO;
	clr R2
	sts _descriptor_change3,R2
	.dbline 557
; 	   }
	xjmp L59
L58:
	.dbline 558
; 	else if (send_dolby_e_menu_change == YES){
	lds R24,_send_dolby_e_menu_change
	cpi R24,1
	brne L60
X32:
	.dbline 558
	.dbline 559
; 	   parameter_refresh = DOLBY_E_MENU_STATUS;
	ldi R24,10
	sts _parameter_refresh,R24
	.dbline 560
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 561
; 	   send_dolby_e_menu_change = NO;
	clr R2
	sts _send_dolby_e_menu_change,R2
	.dbline 562
; 	   }
	xjmp L61
L60:
	.dbline 563
; 	else if (send_dolby_ac3_menu_change == YES){
	lds R24,_send_dolby_ac3_menu_change
	cpi R24,1
	brne L62
X33:
	.dbline 563
	.dbline 564
; 	   parameter_refresh = DOLBY_AC3_MENU_STATUS;
	ldi R24,11
	sts _parameter_refresh,R24
	.dbline 565
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 566
; 	   send_dolby_ac3_menu_change = NO;
	clr R2
	sts _send_dolby_ac3_menu_change,R2
	.dbline 567
; 	   }
	xjmp L63
L62:
	.dbline 568
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L64
X34:
	.dbline 568
	.dbline 569
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 570
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 571
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 572
; 	   }
	xjmp L65
L64:
	.dbline 574
; 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L66
X35:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L66
X36:
	.dbline 574
	.dbline 575
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,9
	brlo L68
X37:
	.dbline 576
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L69
L68:
	.dbline 578
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L69:
	.dbline 579
; 	   }
L66:
L65:
L63:
L61:
L59:
L57:
L55:
L53:
L37:
L35:
L33:
L31:
L29:
L27:
L17:
L7:
	.dbline 580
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
	.dbline 584
; }
; /****************************************************************************/
; void DATA_SETUP(void)
; {
	.dbline 589
;    unsigned char temp;
;    
; //   *(ParamBoardRev_Message+8) = board_revision;
;    
;    WDR();
	wdr
	.dbline 591
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 592
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 593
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
	.dbline 595
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 596
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 597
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
	.dbline 599
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 600
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 601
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
	.dbline 603
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 604
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 605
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
	.dbline 607
;    
;    temp = sizeof(MenuNameDolbyE_Message);
	ldi R20,21
	.dbline 608
;    MenuNameDolbyE.length = temp;
	mov R2,R20
	clr R3
	sts _MenuNameDolbyE+1,R3
	sts _MenuNameDolbyE,R2
	.dbline 609
;    MenuNameDolbyE.CRC = getMessageCrc(MenuNameDolbyE_Message, MenuNameDolbyE.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuNameDolbyE
	lds R19,_MenuNameDolbyE+1
	ldi R16,<_MenuNameDolbyE_Message
	ldi R17,>_MenuNameDolbyE_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuNameDolbyE+2+1,R11
	sts _MenuNameDolbyE+2,R10
	.dbline 611
;    
;    temp = sizeof(MenuNameDolbyAC3_Message);
	ldi R20,23
	.dbline 612
;    MenuNameDolbyAC3.length = temp;
	mov R2,R20
	clr R3
	sts _MenuNameDolbyAC3+1,R3
	sts _MenuNameDolbyAC3,R2
	.dbline 613
;    MenuNameDolbyAC3.CRC = getMessageCrc(MenuNameDolbyAC3_Message, MenuNameDolbyAC3.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuNameDolbyAC3
	lds R19,_MenuNameDolbyAC3+1
	ldi R16,<_MenuNameDolbyAC3_Message
	ldi R17,>_MenuNameDolbyAC3_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuNameDolbyAC3+2+1,R11
	sts _MenuNameDolbyAC3+2,R10
	.dbline 616
;    
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 617
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 618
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
	.dbline 620
; 
;    WDR();
	wdr
	.dbline 622
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 623
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 624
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
	.dbline 626
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,12
	.dbline 627
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 628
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
	.dbline 630
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,18
	.dbline 631
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 632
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
	.dbline 634
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,16
	.dbline 635
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 636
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
	.dbline 638
; 
;    temp = sizeof(MenuDolbyEOID_Message);
	ldi R20,18
	.dbline 639
;    MenuDolbyEOID.length = temp;
	mov R2,R20
	clr R3
	sts _MenuDolbyEOID+1,R3
	sts _MenuDolbyEOID,R2
	.dbline 640
;    MenuDolbyEOID.CRC = getMessageCrc(MenuDolbyEOID_Message, MenuDolbyEOID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuDolbyEOID
	lds R19,_MenuDolbyEOID+1
	ldi R16,<_MenuDolbyEOID_Message
	ldi R17,>_MenuDolbyEOID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuDolbyEOID+2+1,R11
	sts _MenuDolbyEOID+2,R10
	.dbline 642
;    
;    temp = sizeof(MenuDolbyAC3OID_Message);
	ldi R20,20
	.dbline 643
;    MenuDolbyAC3OID.length = temp;
	mov R2,R20
	clr R3
	sts _MenuDolbyAC3OID+1,R3
	sts _MenuDolbyAC3OID,R2
	.dbline 644
;    MenuDolbyAC3OID.CRC = getMessageCrc(MenuDolbyAC3OID_Message, MenuDolbyAC3OID.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_MenuDolbyAC3OID
	lds R19,_MenuDolbyAC3OID+1
	ldi R16,<_MenuDolbyAC3OID_Message
	ldi R17,>_MenuDolbyAC3OID_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _MenuDolbyAC3OID+2+1,R11
	sts _MenuDolbyAC3OID+2,R10
	.dbline 646
;    		
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,52
	.dbline 647
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 648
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
	.dbline 650
;    
;    WDR();
	wdr
	.dbline 652
; 
;    temp = sizeof(Parameter22A_Message);
	ldi R20,95
	.dbline 653
;    Parameter22A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22A+1,R3
	sts _Parameter22A,R2
	.dbline 654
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
	.dbline 656
;    
;    temp = sizeof(Parameter22B_Message);
	ldi R20,90
	.dbline 657
;    Parameter22B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22B+1,R3
	sts _Parameter22B,R2
	.dbline 658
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
	.dbline 660
;    
;    temp = sizeof(Parameter23A_Message);
	ldi R20,68
	.dbline 661
;    Parameter23A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23A+1,R3
	sts _Parameter23A,R2
	.dbline 662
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
	.dbline 664
;    
;    temp = sizeof(Parameter23B_Message);
	ldi R20,97
	.dbline 665
;    Parameter23B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23B+1,R3
	sts _Parameter23B,R2
	.dbline 666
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
	.dbline 668
;    
;    temp = sizeof(Parameter24A_Message);
	ldi R20,210
	.dbline 669
;    Parameter24A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24A+1,R3
	sts _Parameter24A,R2
	.dbline 670
;    Parameter24A.CRC = getMessageCrc(Parameter24A_Message, Parameter24A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter24A
	lds R19,_Parameter24A+1
	ldi R16,<_Parameter24A_Message
	ldi R17,>_Parameter24A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter24A+2+1,R11
	sts _Parameter24A+2,R10
	.dbline 672
;    
;    temp = sizeof(Parameter24B_Message);
	ldi R20,55
	.dbline 673
;    Parameter24B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24B+1,R3
	sts _Parameter24B,R2
	.dbline 674
;    Parameter24B.CRC = getMessageCrc(Parameter24B_Message, Parameter24B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter24B
	lds R19,_Parameter24B+1
	ldi R16,<_Parameter24B_Message
	ldi R17,>_Parameter24B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter24B+2+1,R11
	sts _Parameter24B+2,R10
	.dbline 676
;   
;    temp = sizeof(Parameter25_Message);
	ldi R20,42
	.dbline 677
;    Parameter25.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter25+1,R3
	sts _Parameter25,R2
	.dbline 678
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
	.dbline 680
;    
;    temp = sizeof(Parameter26_Message);
	ldi R20,28
	.dbline 681
;    Parameter26.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter26+1,R3
	sts _Parameter26,R2
	.dbline 682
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
	.dbline 684
;    
;    temp = sizeof(Parameter27_Message);
	ldi R20,63
	.dbline 685
;    Parameter27.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter27+1,R3
	sts _Parameter27,R2
	.dbline 686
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
	.dbline 688
;    
;    temp = sizeof(Parameter28_Message);
	ldi R20,47
	.dbline 689
;    Parameter28.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter28+1,R3
	sts _Parameter28,R2
	.dbline 690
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
	.dbline 692
;    
;    temp = sizeof(Parameter29_Message);
	ldi R20,45
	.dbline 693
;    Parameter29.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter29+1,R3
	sts _Parameter29,R2
	.dbline 694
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
	.dbline 696
;    
;    temp = sizeof(Parameter2A_Message);
	ldi R20,32
	.dbline 697
;    Parameter2A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2A+1,R3
	sts _Parameter2A,R2
	.dbline 698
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
	.dbline 700
;    
;    temp = sizeof(Parameter2B_Message);
	ldi R20,87
	.dbline 701
;    Parameter2B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2B+1,R3
	sts _Parameter2B,R2
	.dbline 702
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
	.dbline 704
; 
;    temp = sizeof(Parameter2C_Message);
	ldi R20,45
	.dbline 705
;    Parameter2C.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2C+1,R3
	sts _Parameter2C,R2
	.dbline 706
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
	.dbline 708
; 
;    temp = sizeof(Parameter2D_Message);
	ldi R20,47
	.dbline 709
;    Parameter2D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2D+1,R3
	sts _Parameter2D,R2
	.dbline 710
;    Parameter2D.CRC = getMessageCrc(Parameter2D_Message, Parameter2D.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2D
	lds R19,_Parameter2D+1
	ldi R16,<_Parameter2D_Message
	ldi R17,>_Parameter2D_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2D+2+1,R11
	sts _Parameter2D+2,R10
	.dbline 712
; 
;    temp = sizeof(Parameter31_Message);
	.dbline 713
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 714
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
	.dbline 716
;   
;    temp = sizeof(Parameter32_Message);
	ldi R20,218
	.dbline 717
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 718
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
	.dbline 720
;   
;    temp = sizeof(Parameter33A_Message);
	ldi R20,101
	.dbline 721
;    Parameter33A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33A+1,R3
	sts _Parameter33A,R2
	.dbline 722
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
	.dbline 724
;    
;    temp = sizeof(Parameter33B_Message);
	ldi R20,90
	.dbline 725
;    Parameter33B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33B+1,R3
	sts _Parameter33B,R2
	.dbline 726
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
	.dbline 728
;    
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 729
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 730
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
	.dbline 732
;   
;    temp = sizeof(Parameter3E_Message);
	ldi R20,43
	.dbline 733
;    Parameter3E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3E+1,R3
	sts _Parameter3E,R2
	.dbline 734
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
	.dbline 736
;   
;    temp = sizeof(Parameter3C_Message);
	ldi R20,31
	.dbline 737
;    Parameter3C.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3C+1,R3
	sts _Parameter3C,R2
	.dbline 738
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
	.dbline 740
;    
;    temp = sizeof(Parameter3D_Message);
	ldi R20,46
	.dbline 741
;    Parameter3D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3D+1,R3
	sts _Parameter3D,R2
	.dbline 742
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
	.dbline 744
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 745
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 746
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
	.dbline 748
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 749
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 750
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
	.dbline 752
;    
;    WDR();
	wdr
	.dbline 754
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 755
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 756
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
	.dbline 758
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 759
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 760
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
	.dbline 762
;    
;    WDR();
	wdr
	.dbline 764
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,18
	.dbline 765
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 766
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
	.dbline 768
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 769
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 770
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
	.dbline 772
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 773
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 774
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
	.dbline 776
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 777
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 778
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
	.dbline 780
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 781
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 782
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
	.dbline 784
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 785
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 786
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
L70:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 792
;  	 	   
; }
; 
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 793
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X96
	xjmp L119
X96:
X40:
	.dbline 793
	.dbline 794
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 795
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	breq X97
	xjmp L121
X97:
X41:
	lds R2,_start_parameter_dump
	tst R2
	breq X98
	xjmp L121
X98:
X42:
	.dbline 795
	.dbline 797
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 798
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 801
; 			
; 		  //message_type_response = CANMSG_TRAP;
; 		  message_type_response = OGP_RESTART;
	ldi R24,1
	sts _message_type_response,R24
	.dbline 802
; 		  length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 803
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
	.dbline 804
; 		  MOb_buffer[MOB_buffer_free].buffer[1] = 0; 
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
	.dbline 805
; 		  MOb_buffer[MOB_buffer_free].buffer[2] = 0; 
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
	.dbline 806
; 		  MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 808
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
	.dbline 811
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 812
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 813
; 	   	  }
	xjmp L120
L121:
	.dbline 814
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X99
	xjmp L130
X99:
X43:
	.dbline 814
	.dbline 815
;     		COM_ACTIVITY_LED_ON;
	sbi 0x5,6
	.dbline 817
; //			CASCADE_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 819
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 821
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X100
	xjmp L132
X100:
X44:
	.dbline 821
	.dbline 822
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 824
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 825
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
	.dbline 827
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
	.dbline 828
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
	.dbline 830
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
	.dbline 832
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L141
X45:
	.dbline 832
	.dbline 833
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
	.dbline 834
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
	.dbline 835
; 			   	  }
	xjmp L133
L141:
	.dbline 836
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L147
X46:
	.dbline 836
	.dbline 837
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
	.dbline 838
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
	.dbline 839
; 			   	  }
	xjmp L133
L147:
	.dbline 840
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L153
X47:
	.dbline 840
	.dbline 841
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
	.dbline 842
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
	.dbline 843
; 			   	  }
	xjmp L133
L153:
	.dbline 844
; 			   else{
	.dbline 845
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
	.dbline 846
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
	.dbline 847
; 			   	  }
	.dbline 848
; 			   }
	xjmp L133
L132:
	.dbline 850
; #ifdef AES2_AVAILABLE
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,9
	breq X101
	xjmp L163
X101:
X48:
	.dbline 850
	.dbline 851
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 852
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 853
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
	.dbline 855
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
	.dbline 856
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
	.dbline 858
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
	.dbline 860
; 		 	   // value
; 		 	   if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L172
X49:
	.dbline 860
	.dbline 861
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
	.dbline 862
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x04;  // N/A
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
	.dbline 863
; 			   	  }
	xjmp L164
L172:
	.dbline 864
; 			   else if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L178
X50:
	.dbline 864
	.dbline 865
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
	.dbline 866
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
	.dbline 867
; 			   	  }
	xjmp L164
L178:
	.dbline 868
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L184
X51:
	.dbline 868
	.dbline 869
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
	.dbline 870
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
	.dbline 871
; 			   	  }
	xjmp L164
L184:
	.dbline 872
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L190
X52:
	.dbline 872
	.dbline 873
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
	.dbline 874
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
	.dbline 875
; 			   	  }
	xjmp L164
L190:
	.dbline 876
; 			   else{
	.dbline 877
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
	.dbline 878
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
	.dbline 879
; 			   	  }
	.dbline 880
; 			   }
	xjmp L164
L163:
	.dbline 882
; #endif
; 			else if (parameter_refresh == DOLBY_DECODER){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X102
	xjmp L200
X102:
X53:
	.dbline 882
	.dbline 883
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 884
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 885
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
	.dbline 887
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
	.dbline 888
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
	.dbline 890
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
	.dbline 892
; 		 	   // value
; 		 	   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	breq X103
	xjmp L209
X103:
X54:
	.dbline 892
	.dbline 893
; 		   	   	  if (active == INPUT1){
	lds R2,_active
	tst R2
	breq X104
	xjmp L211
X104:
X55:
	.dbline 893
	.dbline 894
; 			   	  	 if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L213
X56:
	.dbline 894
	.dbline 895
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
	.dbline 896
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
	.dbline 897
; 			   	  	 	}
	xjmp L201
L213:
	.dbline 898
; 			   		 else{
	.dbline 899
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
	.dbline 900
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
	.dbline 901
; 			   	  	 	}
	.dbline 902
; 					  }
	xjmp L201
L211:
	.dbline 903
; 			   	  else if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	breq X105
	xjmp L223
X105:
X57:
	.dbline 903
	.dbline 904
; 			   	     if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L225
X58:
	.dbline 904
	.dbline 905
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
	.dbline 906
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
	.dbline 907
; 			   	  	 	}
	xjmp L201
L225:
	.dbline 908
; 			   		 else{
	.dbline 909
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
	.dbline 910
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
	.dbline 911
; 						}
	.dbline 912
; 			   	  	 }
	xjmp L201
L223:
	.dbline 913
; 			   	  else{
	.dbline 914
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
	.dbline 915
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
	.dbline 916
; 			   	  	 }
	.dbline 917
; 			   	  }
	xjmp L201
L209:
	.dbline 918
; 			   else{
	.dbline 919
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
	.dbline 920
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
	.dbline 921
; 			   	  }
	.dbline 922
; 			   }
	xjmp L201
L200:
	.dbline 923
;             else if (parameter_refresh == DIALNORM){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X106
	xjmp L243
X106:
X59:
	.dbline 923
	.dbline 924
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 926
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 927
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
	.dbline 929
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
	.dbline 930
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
	.dbline 932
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
	.dbline 934
; 		 	   // value
; 		 	   if (dialnorm_enable == YES){
	lds R24,_dialnorm_enable
	cpi R24,1
	brne L252
X60:
	.dbline 934
	.dbline 935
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
	.dbline 936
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
	.dbline 937
; 			   	  }
	xjmp L244
L252:
	.dbline 938
; 			   else{
	.dbline 939
; 			      dialnorm_enable = NO;
	clr R2
	sts _dialnorm_enable,R2
	.dbline 940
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
	.dbline 941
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
	.dbline 942
; 			   	  }
	.dbline 943
; 			   }
	xjmp L244
L243:
	.dbline 944
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE){ 
	lds R24,_parameter_refresh
	cpi R24,12
	breq X107
	xjmp L262
X107:
X61:
	.dbline 944
	.dbline 946
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 947
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 948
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
	.dbline 950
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
	.dbline 951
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
	.dbline 953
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
	.dbline 954
; 		 	   }
	xjmp L263
L262:
	.dbline 956
; 			
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE3){ 
	lds R24,_parameter_refresh
	cpi R24,14
	breq X108
	xjmp L271
X108:
X62:
	.dbline 956
	.dbline 958
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 959
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 960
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
	.dbline 962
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
	.dbline 963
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
	.dbline 965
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
	.dbline 966
; 		 	   }
	xjmp L272
L271:
	.dbline 967
; 			else if (parameter_refresh == MENU_CHANGE){ 
	lds R24,_parameter_refresh
	cpi R24,15
	breq X109
	xjmp L280
X109:
X63:
	.dbline 967
	.dbline 969
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 970
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 971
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
	.dbline 973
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
	.dbline 974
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
	.dbline 976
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
	.dbline 977
; 		 	   }
	xjmp L281
L280:
	.dbline 979
; 			
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE2){ 
	lds R24,_parameter_refresh
	cpi R24,13
	breq X110
	xjmp L289
X110:
X64:
	.dbline 979
	.dbline 981
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 982
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 983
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
	.dbline 985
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
	.dbline 986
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
	.dbline 988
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
	.dbline 990
; 			   //paes1_lock = 255;
; 		 	   }
	xjmp L290
L289:
	.dbline 1006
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
	xjmp L298
X111:
X65:
	.dbline 1006
	.dbline 1007
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1009
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1010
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
	.dbline 1012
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
	.dbline 1013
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
	.dbline 1015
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
	.dbline 1017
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
	.dbline 1018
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
	.dbline 1019
; 			   }
	xjmp L299
L298:
	.dbline 1020
; 			else if (parameter_refresh == AUTO_SWAP){ 
	lds R24,_parameter_refresh
	cpi R24,8
	breq X112
	xjmp L311
X112:
X66:
	.dbline 1020
	.dbline 1021
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1023
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1024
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
	.dbline 1026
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
	.dbline 1027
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
	.dbline 1029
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
	.dbline 1031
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
	.dbline 1032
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
	.dbline 1033
; 			   }
	xjmp L312
L311:
	.dbline 1035
; 			
; 			else if (parameter_refresh == REFERENCE_SELECTOR){ 
	lds R24,_parameter_refresh
	cpi R24,6
	breq X113
	xjmp L324
X113:
X67:
	.dbline 1035
	.dbline 1036
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1038
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1039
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
	.dbline 1041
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
	.dbline 1042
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
	.dbline 1044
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
	.dbline 1046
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
	.dbline 1047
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
	.dbline 1048
; 			   }
	xjmp L325
L324:
	.dbline 1050
; 
; 			else if (parameter_refresh == DOWNMIX_TYPE){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X114
	xjmp L337
X114:
X68:
	.dbline 1050
	.dbline 1051
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1053
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1054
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
	.dbline 1056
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
	.dbline 1057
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
	.dbline 1059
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
	.dbline 1061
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
	.dbline 1062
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
	.dbline 1063
; 			   }
	xjmp L338
L337:
	.dbline 1065
; 			
; 			else if (parameter_refresh == DOLBY_E_MENU_STATUS){ 
	lds R24,_parameter_refresh
	cpi R24,10
	breq X115
	xjmp L350
X115:
X69:
	.dbline 1065
	.dbline 1066
; 			   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 1068
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1069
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
	.dbline 1071
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0;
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
	.dbline 1072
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
	.dbline 1074
; 			   // data field length  = 2
; 		 	   if (aes1_lock == DOLBY_E)
	lds R24,_aes1_lock
	cpi R24,3
	brne L357
X70:
	.dbline 1075
; 			   	  MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	xjmp L351
L357:
	.dbline 1077
; 			   else
; 			      MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1078
; 		 	   }
	xjmp L351
L350:
	.dbline 1080
; 			
; 			else if (parameter_refresh == DOLBY_AC3_MENU_STATUS){ 
	lds R24,_parameter_refresh
	cpi R24,11
	breq X116
	xjmp L363
X116:
X71:
	.dbline 1080
	.dbline 1081
; 			   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 1083
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1084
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
	.dbline 1086
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[MOB_buffer_free].buffer[1] = 0;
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
	.dbline 1087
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
	.dbline 1089
; 			   // data field length  = 2
; 		 	   if (aes1_lock == DOLBY_AC3)
	lds R24,_aes1_lock
	cpi R24,2
	brne L370
X72:
	.dbline 1090
; 			   	  MOb_buffer[MOB_buffer_free].buffer[3] = 2; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	xjmp L364
L370:
	.dbline 1092
; 			   else
; 			      MOb_buffer[MOB_buffer_free].buffer[3] = 0; 
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1093
; 		 	   }
	xjmp L364
L363:
	.dbline 1096
; 			
; #ifdef AES2_AVAILABLE
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X117
	xjmp L376
X117:
X73:
	.dbline 1096
	.dbline 1097
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1098
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1099
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1100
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
	.dbline 1102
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
	.dbline 1103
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
	.dbline 1105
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
	.dbline 1108
; 		 		 // value
; 		 		 //if (auto_swap == DISABLED){
; 				 if (mode == MODE4){  //dual aes input dolby+pcm
	lds R24,_mode
	cpi R24,3
	breq X118
	xjmp L385
X118:
X74:
	.dbline 1108
	.dbline 1109
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L387
X75:
	lds R2,_aes2_lock
	tst R2
	brne L387
X76:
	.dbline 1109
	.dbline 1110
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
	.dbline 1111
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
	.dbline 1112
; 			   	 	}
	xjmp L386
L387:
	.dbline 1113
; 				  else if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L393
X77:
	.dbline 1113
	.dbline 1114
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
	.dbline 1115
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
	.dbline 1116
; 			   	 	}
	xjmp L386
L393:
	.dbline 1121
; /*				  else if (aes1_lock < DOLBY_E){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
; 			   	 	}*/
; 				  else if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L399
X78:
	.dbline 1121
	.dbline 1122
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
	.dbline 1123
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
	.dbline 1124
; 			   	 	}
	xjmp L386
L399:
	.dbline 1125
; 				  else if (aes2_lock >= DOLBY_E){  
	lds R24,_aes2_lock
	cpi R24,3
	brlo L405
X79:
	.dbline 1125
	.dbline 1126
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
	.dbline 1127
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
	.dbline 1128
; 			   	 	}
	xjmp L386
L405:
	.dbline 1129
; 				  else{
	.dbline 1130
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
	.dbline 1131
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
	.dbline 1132
; 			   	 	}
	.dbline 1133
; 				  }
	xjmp L386
L385:
	.dbline 1134
; 				 else if (mode == MODE1){  //single aes input w/ src
	lds R2,_mode
	tst R2
	breq X119
	xjmp L415
X119:
X80:
	.dbline 1134
	.dbline 1135
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L417
X81:
	lds R2,_aes2_lock
	tst R2
	brne L417
X82:
	.dbline 1135
	.dbline 1136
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
	.dbline 1137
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
	.dbline 1138
; 			   	 	}
	xjmp L416
L417:
	.dbline 1139
; 				  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L423
X83:
	.dbline 1139
	.dbline 1140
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
	.dbline 1141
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
	.dbline 1142
; 			   	 	}
	xjmp L416
L423:
	.dbline 1147
; /*				  else if (aes1_lock < DOLBY_E){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
; 			   	 	}*/
; 				  else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L429
X84:
	.dbline 1147
	.dbline 1148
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
	.dbline 1149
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
	.dbline 1150
; 			   	 	}
	xjmp L416
L429:
	.dbline 1151
; 				  else{
	.dbline 1152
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
	.dbline 1153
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
	.dbline 1154
; 			   	 	}
	.dbline 1155
; 				  }
	xjmp L416
L415:
	.dbline 1156
; 			     else if (mode == MODE3){  //single aes input
	lds R24,_mode
	cpi R24,2
	breq X120
	xjmp L439
X120:
X85:
	.dbline 1156
	.dbline 1157
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L441
X86:
	lds R2,_aes2_lock
	tst R2
	brne L441
X87:
	.dbline 1157
	.dbline 1158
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
	.dbline 1159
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
	.dbline 1160
; 			   	 	}
	xjmp L440
L441:
	.dbline 1161
; 				  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L447
X88:
	.dbline 1161
	.dbline 1162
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
	.dbline 1163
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
	.dbline 1164
; 			   	 	}
	xjmp L440
L447:
	.dbline 1173
; /*				  else if (aes1_lock < DOLBY_E){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
; 			   	 	}
; /*				  else if (aes2_lock == NO_LOCK){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
; 			   	 	}*/
; 				  else{
	.dbline 1174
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
	.dbline 1175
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
	.dbline 1176
; 			   	 	}
	.dbline 1177
; 				  }
	xjmp L440
L439:
	.dbline 1178
; 			     else{  //dual aes input w/ auto swap
	.dbline 1179
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L457
X89:
	lds R2,_aes2_lock
	tst R2
	brne L457
X90:
	.dbline 1179
	.dbline 1180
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
	.dbline 1181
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
	.dbline 1182
; 			   	 	}
	xjmp L458
L457:
	.dbline 1183
; 				  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
	lds R2,_active
	tst R2
	brne L463
X91:
	lds R2,_aes1_lock
	tst R2
	brne L463
X92:
	.dbline 1183
	.dbline 1184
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
	.dbline 1185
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
	.dbline 1186
; 			   	 	}
	xjmp L464
L463:
	.dbline 1191
; /*			      else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
; 			   	 	}*/
; 				  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
	lds R24,_active
	cpi R24,1
	brne L469
X93:
	lds R2,_aes2_lock
	tst R2
	brne L469
X94:
	.dbline 1191
	.dbline 1192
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
	.dbline 1193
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
	.dbline 1194
; 			   	 	}
	xjmp L470
L469:
	.dbline 1199
; /*			      else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // aes2 no lock
; 			   	 	}*/
; 				  else{
	.dbline 1200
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
	.dbline 1201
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
	.dbline 1202
; 			   	 	}
L470:
L464:
L458:
	.dbline 1212
; 				  
; /*				  if (active == INPUT1){
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  
; 			   	 	}
; 				  else{
; 			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // LOCKED
; 			   	 	}*/
; 				  }
L440:
L416:
L386:
	.dbline 1213
; 				 }
L376:
L364:
L351:
L338:
L325:
L312:
L299:
L290:
L281:
L272:
L263:
L244:
L201:
L164:
L133:
	.dbline 1246
; #endif
; #ifndef AES2_AVAILABLE
; 		    else if (parameter_refresh == SIGNAL_STATUS){
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
; 	   		   	 length = 6;
; 		 		 frame_count = 0;
; 		 		 MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 		 // OID for which the value will be provided
; 		 		 MOb_buffer[MOB_buffer_free].buffer[1] = 0x02; //0x02
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x04; //0x02
; 				 // data field length  = 2
; 		 		 MOb_buffer[MOB_buffer_free].buffer[3] = ALARM_PARAM_SIZE; 
; 		 		 // value
; //		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
; //			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // SDI NO LOCK
; //			   	 	}
; 				 if (aes1_lock == NO_LOCK){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // aes1 no lock
; 			   	 	}
; 				 //else if (aes2_lock == NO_LOCK){  
; 			   	 //	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 //	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
; 			   	 //	}
; 				 else{
; 			   	    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // LOCKED
; 			   	 	}
; 			     }
; #endif
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1247
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1249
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
	.dbline 1251
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1252
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1254
; 	   
; 	   		}
	xjmp L120
L130:
	.dbline 1255
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L120
X95:
	.dbline 1255
	.dbline 1256
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1259
; 			
; 			//CANTX(9);
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1260
; 		  	time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1262
; 	   
; 			}
	.dbline 1263
; 	}
	xjmp L120
L119:
	.dbline 1264
;  else{
	.dbline 1265
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1266
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x5,6
	.dbline 1267
; 	 }
L120:
	.dbline -2
L118:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1703:
	.word `L1694
	.word `L482
	.word `L485
	.word `L491
	.word `L499
	.word `L482
	.word `L647
	.word `L1272
	.word `L482
	.word `L482
	.word `L482
	.word `L482
	.word `L482
	.word `L1526
	.word `L1536
	.word `L1560
	.word `L1592
	.word `L482
	.word `L482
	.word `L1696
	.word `L1698
	.word `L1700
	.word `L482
	.word `L1626
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 1271
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1272
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1273
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X321
	xjmp L482
X321:
X121:
	ldi R24,90
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X322
	xjmp L482
X322:
X122:
	ldi R24,<L1703
	ldi R25,>L1703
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
X123:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
	.dbline 1273
L485:
	.dbline 1275
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1276
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1277
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1278
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1281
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
	.dbline 1283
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
	.dbline 1284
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
	.dbline 1287
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L483
L491:
	.dbline 1289
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1291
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
	brne L492
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L492
X125:
	.dbline 1291
	.dbline 1292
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
	.dbline 1293
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1294
; 			}
	xjmp L483
L492:
	.dbline 1295
; 		 else{
	.dbline 1297
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1298
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1300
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
	.dbline 1301
; 		 	 }
	.dbline 1303
; 		 
; 		 break;
	xjmp L483
L499:
	.dbline 1305
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1306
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
	brne L500
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L500
X127:
	.dbline 1306
	.dbline 1313
; /*		 	if (auto_swap == DISABLED){
; 			   frame_count = MultiFrameMessageTransmission(Parameter22A, Parameter22A_Message, frame_count);
; 		 	   mob_temp = MOB_index;
; 			   }
; 			else{
; 			   auto_swap = ENABLED;*/
; 			   frame_count = MultiFrameMessageTransmission(Parameter22B, Parameter22B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22B_Message
	ldi R19,>_Parameter22B_Message
	ldi R24,<_Parameter22B
	ldi R25,>_Parameter22B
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
	.dbline 1314
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1316
; 			   //}
; 		 	}
	xjmp L483
L500:
	.dbline 1317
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
	breq X323
	xjmp L506
X323:
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X324
	xjmp L506
X324:
X129:
	.dbline 1317
	.dbline 1318
; 		 	if (mode == MODE1){
	lds R2,_mode
	tst R2
	brne L512
X130:
	.dbline 1318
	.dbline 1319
; 			   frame_count = MultiFrameMessageTransmission(Parameter23A, Parameter23A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23A_Message
	ldi R19,>_Parameter23A_Message
	ldi R24,<_Parameter23A
	ldi R25,>_Parameter23A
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
	.dbline 1320
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1321
; 			   }
	xjmp L483
L512:
	.dbline 1322
; 			else{
	.dbline 1324
; 			   //auto_swap = ENABLED;
; 			   frame_count = MultiFrameMessageTransmission(Parameter23B, Parameter23B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23B_Message
	ldi R19,>_Parameter23B_Message
	ldi R24,<_Parameter23B
	ldi R25,>_Parameter23B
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
	.dbline 1325
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1326
; 			   }
	.dbline 1327
; 			}
	xjmp L483
L506:
	.dbline 1328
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
	brne L514
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L514
X132:
	.dbline 1328
	.dbline 1335
; /*		 	if ((mode == MODE2) || (mode == MODE4)){
; 			   frame_count = MultiFrameMessageTransmission(Parameter24B, Parameter24B_Message, frame_count);
; 		 	   mob_temp = MOB_index;
; 			   }
; 			else{*/
; 			   //auto_swap = ENABLED;
; 			   frame_count = MultiFrameMessageTransmission(Parameter24A, Parameter24A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter24A_Message
	ldi R19,>_Parameter24A_Message
	ldi R24,<_Parameter24A
	ldi R25,>_Parameter24A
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
	.dbline 1336
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1338
; 			   //}
; 		 	}
	xjmp L483
L514:
	.dbline 1339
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
	brne L520
X133:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L520
X134:
	.dbline 1339
	.dbline 1340
; 		 	frame_count = MultiFrameMessageTransmission(Parameter25, Parameter25_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter25_Message
	ldi R19,>_Parameter25_Message
	ldi R24,<_Parameter25
	ldi R25,>_Parameter25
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
	xjmp L483
L520:
	.dbline 1343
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
	brne L526
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L526
X136:
	.dbline 1343
	.dbline 1344
; 		 	frame_count = MultiFrameMessageTransmission(Parameter26, Parameter26_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter26_Message
	ldi R19,>_Parameter26_Message
	ldi R24,<_Parameter26
	ldi R25,>_Parameter26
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
	xjmp L483
L526:
	.dbline 1347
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
	brne L532
X137:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L532
X138:
	.dbline 1347
	.dbline 1348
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
	.dbline 1349
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1350
; 		 	}
	xjmp L483
L532:
	.dbline 1351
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
	brne L538
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L538
X140:
	.dbline 1351
	.dbline 1352
; 		 	frame_count = MultiFrameMessageTransmission(Parameter28, Parameter28_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter28_Message
	ldi R19,>_Parameter28_Message
	ldi R24,<_Parameter28
	ldi R25,>_Parameter28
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
	.dbline 1353
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1354
; 		 	}
	xjmp L483
L538:
	.dbline 1355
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
	brne L544
X141:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	brne L544
X142:
	.dbline 1355
	.dbline 1356
; 		 	frame_count = MultiFrameMessageTransmission(Parameter29, Parameter29_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter29_Message
	ldi R19,>_Parameter29_Message
	ldi R24,<_Parameter29
	ldi R25,>_Parameter29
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
	.dbline 1357
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1358
; 		 	}
	xjmp L483
L544:
	.dbline 1359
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
	brne L550
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	brne L550
X144:
	.dbline 1359
	.dbline 1360
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2A, Parameter2A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2A_Message
	ldi R19,>_Parameter2A_Message
	ldi R24,<_Parameter2A
	ldi R25,>_Parameter2A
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
	.dbline 1361
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1362
; 		 	}
	xjmp L483
L550:
	.dbline 1363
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
	brne L556
X145:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L556
X146:
	.dbline 1363
	.dbline 1364
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2B, Parameter2B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2B_Message
	ldi R19,>_Parameter2B_Message
	ldi R24,<_Parameter2B
	ldi R25,>_Parameter2B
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
	.dbline 1365
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1366
; 		 	}
	xjmp L483
L556:
	.dbline 1367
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
	brne L562
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L562
X148:
	.dbline 1367
	.dbline 1368
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2C, Parameter2C_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2C_Message
	ldi R19,>_Parameter2C_Message
	ldi R24,<_Parameter2C
	ldi R25,>_Parameter2C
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
	.dbline 1369
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1370
; 		 	}
	xjmp L483
L562:
	.dbline 1371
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
	brne L568
X149:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L568
X150:
	.dbline 1371
	.dbline 1372
; 		 	frame_count = MultiFrameMessageTransmission(Parameter2D, Parameter2D_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter2D_Message
	ldi R19,>_Parameter2D_Message
	ldi R24,<_Parameter2D
	ldi R25,>_Parameter2D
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
	.dbline 1373
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1374
; 		 	}
	xjmp L483
L568:
	.dbline 1375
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
	brne L574
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L574
X152:
	.dbline 1375
	.dbline 1376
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
	.dbline 1377
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1378
; 		 	}
	xjmp L483
L574:
	.dbline 1379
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
	brne L580
X153:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L580
X154:
	.dbline 1379
	.dbline 1380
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
	.dbline 1381
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1382
; 		 	}
	xjmp L483
L580:
	.dbline 1383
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
	brne L586
X155:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L586
X156:
	.dbline 1383
	.dbline 1384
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
	.dbline 1385
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1386
; 		 	}
	xjmp L483
L586:
	.dbline 1387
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
	brne L592
X157:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L592
X158:
	.dbline 1387
	.dbline 1388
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
	.dbline 1389
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1390
; 		 	}
	xjmp L483
L592:
	.dbline 1391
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
	brne L598
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L598
X160:
	.dbline 1391
	.dbline 1392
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
	.dbline 1393
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1394
; 		 	}
	xjmp L483
L598:
	.dbline 1395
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
	brne L604
X161:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L604
X162:
	.dbline 1395
	.dbline 1396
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
	.dbline 1397
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1398
; 		 	}
	xjmp L483
L604:
	.dbline 1399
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
	brne L610
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L610
X164:
	.dbline 1399
	.dbline 1400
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
	.dbline 1401
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1402
; 		 	}
	xjmp L483
L610:
	.dbline 1403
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
	brne L616
X165:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L616
X166:
	.dbline 1403
	.dbline 1404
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
	.dbline 1405
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1406
; 			}
	xjmp L483
L616:
	.dbline 1407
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
	brne L622
X167:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L622
X168:
	.dbline 1407
	.dbline 1408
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
	.dbline 1409
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1410
; 		 	}
	xjmp L483
L622:
	.dbline 1411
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
	brne L628
X169:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L628
X170:
	.dbline 1411
	.dbline 1412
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
	.dbline 1413
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1414
; 		 	}
	xjmp L483
L628:
	.dbline 1415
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
	brne L634
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L634
X172:
	.dbline 1415
	.dbline 1416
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
	.dbline 1417
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1418
; 		 	}
	xjmp L483
L634:
	.dbline 1419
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
	brne L640
X173:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L640
X174:
	.dbline 1419
	.dbline 1420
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
	.dbline 1421
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1422
; 		 	}
	xjmp L483
L640:
	.dbline 1423
; 		 else{
	.dbline 1425
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1426
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1428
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
	.dbline 1429
; 		 	 }
	.dbline 1432
; 		 
; 			 
; 		 break;
	xjmp L483
L647:
	.dbline 1434
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1435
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
	breq X325
	xjmp L648
X325:
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X326
	xjmp L648
X326:
X176:
	.dbline 1435
	.dbline 1436
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1437
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1438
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
	.dbline 1440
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
	.dbline 1441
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
	.dbline 1443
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
	.dbline 1445
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L665
X177:
	.dbline 1445
	.dbline 1446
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
	.dbline 1447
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
	.dbline 1448
; 			   }
	xjmp L483
L665:
	.dbline 1449
; 			else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L671
X178:
	.dbline 1449
	.dbline 1450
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
	.dbline 1451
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
	.dbline 1452
; 			   }
	xjmp L483
L671:
	.dbline 1453
; 			else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L677
X179:
	.dbline 1453
	.dbline 1454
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
	.dbline 1455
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
	.dbline 1456
; 			   }
	xjmp L483
L677:
	.dbline 1457
; 			else{
	.dbline 1458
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
	.dbline 1459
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
	.dbline 1460
; 			   }
	.dbline 1461
; 			}
	xjmp L483
L648:
	.dbline 1462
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
	breq X327
	xjmp L687
X327:
X180:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X328
	xjmp L687
X328:
X181:
	.dbline 1462
	.dbline 1463
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1464
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1465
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
	.dbline 1467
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
	.dbline 1468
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
	.dbline 1470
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
	.dbline 1472
; 		 	// value
; 		 	if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L704
X182:
	.dbline 1472
	.dbline 1473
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
	.dbline 1474
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x04;  // N/A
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
	.dbline 1475
; 			   }
	xjmp L483
L704:
	.dbline 1476
; 			else if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L710
X183:
	.dbline 1476
	.dbline 1477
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
	.dbline 1478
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
	.dbline 1479
; 			   }
	xjmp L483
L710:
	.dbline 1480
; 			else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L716
X184:
	.dbline 1480
	.dbline 1481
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
	.dbline 1482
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
	.dbline 1483
; 			   }
	xjmp L483
L716:
	.dbline 1484
; 			else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L722
X185:
	.dbline 1484
	.dbline 1485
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
	.dbline 1486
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
	.dbline 1487
; 			   }
	xjmp L483
L722:
	.dbline 1488
; 			else{
	.dbline 1489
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
	.dbline 1490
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
	.dbline 1491
; 			   }
	.dbline 1492
; 			}
	xjmp L483
L687:
	.dbline 1494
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
	breq X329
	xjmp L732
X329:
X186:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X330
	xjmp L732
X330:
X187:
	.dbline 1494
	.dbline 1495
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1496
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1497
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
	.dbline 1499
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
	.dbline 1500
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
	.dbline 1502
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
	.dbline 1504
; 		 	// value
; 			if (mode == MODE4){ // Dual Aes input Dolby+PCM
	lds R24,_mode
	cpi R24,3
	breq X331
	xjmp L749
X331:
X188:
	.dbline 1504
	.dbline 1505
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L751
X189:
	lds R2,_aes2_lock
	tst R2
	brne L751
X190:
	.dbline 1505
	.dbline 1506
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
	.dbline 1507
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
	.dbline 1508
; 			   	 	}
	xjmp L483
L751:
	.dbline 1509
; 			  else if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L757
X191:
	.dbline 1509
	.dbline 1510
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
	.dbline 1511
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
	.dbline 1512
; 			   	 	}
	xjmp L483
L757:
	.dbline 1513
; 			  else if (aes2_lock >= DOLBY_E){  
	lds R24,_aes2_lock
	cpi R24,3
	brlo L763
X192:
	.dbline 1513
	.dbline 1514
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
	.dbline 1515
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
	.dbline 1516
; 			   	 	}
	xjmp L483
L763:
	.dbline 1517
; 			  else if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L769
X193:
	.dbline 1517
	.dbline 1518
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
	.dbline 1519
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
	.dbline 1520
; 			   	 	}
	xjmp L483
L769:
	.dbline 1521
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L775
X194:
	.dbline 1521
	.dbline 1522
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
	.dbline 1523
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
	.dbline 1524
; 			   	 	}
	xjmp L483
L775:
	.dbline 1525
; 			  else{
	.dbline 1526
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
	.dbline 1527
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
	.dbline 1528
; 			   	 	}
	.dbline 1529
; 				  }
	xjmp L483
L749:
	.dbline 1530
; 			else if (mode == MODE1){  //Single AES input w/ src
	lds R2,_mode
	tst R2
	breq X332
	xjmp L785
X332:
X195:
	.dbline 1530
	.dbline 1531
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L787
X196:
	lds R2,_aes2_lock
	tst R2
	brne L787
X197:
	.dbline 1531
	.dbline 1532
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
	.dbline 1533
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
	.dbline 1534
; 			 	}
	xjmp L483
L787:
	.dbline 1535
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L793
X198:
	.dbline 1535
	.dbline 1536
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
	.dbline 1537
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
	.dbline 1538
; 			   	}
	xjmp L483
L793:
	.dbline 1539
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L799
X199:
	.dbline 1539
	.dbline 1540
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
	.dbline 1541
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
	.dbline 1542
; 			   	}
	xjmp L483
L799:
	.dbline 1543
; 			  else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L805
X200:
	.dbline 1543
	.dbline 1544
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
	.dbline 1545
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
	.dbline 1546
; 			  	}
	xjmp L483
L805:
	.dbline 1547
; 			  else{
	.dbline 1548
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
	.dbline 1549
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
	.dbline 1550
; 			 	}
	.dbline 1551
; 			  }
	xjmp L483
L785:
	.dbline 1552
; 			else if (mode == MODE3){  //single AES input
	lds R24,_mode
	cpi R24,2
	breq X333
	xjmp L815
X333:
X201:
	.dbline 1552
	.dbline 1553
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L817
X202:
	lds R2,_aes2_lock
	tst R2
	brne L817
X203:
	.dbline 1553
	.dbline 1554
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
	.dbline 1555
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
	.dbline 1556
; 			 	}
	xjmp L483
L817:
	.dbline 1557
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L823
X204:
	.dbline 1557
	.dbline 1558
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
	.dbline 1559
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
	.dbline 1560
; 			   	}
	xjmp L483
L823:
	.dbline 1561
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L829
X205:
	.dbline 1561
	.dbline 1562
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
	.dbline 1563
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
	.dbline 1564
; 			   	}
	xjmp L483
L829:
	.dbline 1565
; 			  else{
	.dbline 1566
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
	.dbline 1567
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
	.dbline 1568
; 			 	}
	.dbline 1569
; 			  }
	xjmp L483
L815:
	.dbline 1571
; 			
; 			else{ //dual aes input w/ auto swap
	.dbline 1572
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L839
X206:
	lds R2,_aes2_lock
	tst R2
	brne L839
X207:
	.dbline 1572
	.dbline 1573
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
	.dbline 1574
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
	.dbline 1575
; 			 	}
	xjmp L483
L839:
	.dbline 1576
; 			  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
	lds R2,_active
	tst R2
	brne L845
X208:
	lds R2,_aes1_lock
	tst R2
	brne L845
X209:
	.dbline 1576
	.dbline 1577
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
	.dbline 1578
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
	.dbline 1579
; 			   	 	}
	xjmp L483
L845:
	.dbline 1581
; 			  
; 			  else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
	lds R2,_active
	tst R2
	brne L851
X210:
	lds R24,_aes1_lock
	cpi R24,3
	brsh L851
X211:
	.dbline 1581
	.dbline 1582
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
	.dbline 1583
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
	.dbline 1584
; 			   	 	}
	xjmp L483
L851:
	.dbline 1585
; 			  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
	lds R24,_active
	cpi R24,1
	brne L857
X212:
	lds R2,_aes2_lock
	tst R2
	brne L857
X213:
	.dbline 1585
	.dbline 1586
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
	.dbline 1587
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
	.dbline 1588
; 			   	 	}
	xjmp L483
L857:
	.dbline 1590
; 			  
; 			  else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
	lds R24,_active
	cpi R24,1
	brne L863
X214:
	lds R24,_aes2_lock
	cpi R24,3
	brsh L863
X215:
	.dbline 1590
	.dbline 1591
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
	.dbline 1592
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
	.dbline 1593
; 			   	 	}
	xjmp L483
L863:
	.dbline 1595
; 				  
; 			  else{
	.dbline 1596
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
	.dbline 1597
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
	.dbline 1598
; 			 	}
	.dbline 1599
; 			  }
	.dbline 1600
; 			 }
	xjmp L483
L732:
	.dbline 1637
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
	breq X334
	xjmp L873
X334:
X216:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X335
	xjmp L873
X335:
X217:
	.dbline 1637
	.dbline 1638
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1639
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1640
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
	.dbline 1642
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
	.dbline 1643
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
	.dbline 1645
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
	.dbline 1647
; 		 	// value
; 		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
	lds R24,_Dolby_card_installed
	cpi R24,1
	breq X336
	xjmp L890
X336:
X218:
	.dbline 1647
	.dbline 1648
; 			   if (active == INPUT1){
	lds R2,_active
	tst R2
	breq X337
	xjmp L892
X337:
X219:
	.dbline 1648
	.dbline 1649
; 			   	  	 if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L894
X220:
	.dbline 1649
	.dbline 1650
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
	.dbline 1651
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
	.dbline 1652
; 			   	  	 	}
	xjmp L483
L894:
	.dbline 1653
; 			   		 else{
	.dbline 1654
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
	.dbline 1655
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
	.dbline 1656
; 			   	  	 	}
	.dbline 1657
; 					  }
	xjmp L483
L892:
	.dbline 1658
; 			   	  else if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	breq X338
	xjmp L904
X338:
X221:
	.dbline 1658
	.dbline 1659
; 			   	     if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L906
X222:
	.dbline 1659
	.dbline 1660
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
	.dbline 1661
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
	.dbline 1662
; 			   	  	 	}
	xjmp L483
L906:
	.dbline 1663
; 			   		 else{
	.dbline 1664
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
	.dbline 1665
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
	.dbline 1666
; 						}
	.dbline 1667
; 			   	  	 }
	xjmp L483
L904:
	.dbline 1668
; 			   	  else{
	.dbline 1669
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
	.dbline 1670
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
	.dbline 1671
; 			   	  	 }
	.dbline 1672
; 			   	  }
	xjmp L483
L890:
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
	.dbline 1676
; 			   }
	.dbline 1677
; 			}
	xjmp L483
L873:
	.dbline 1679
; 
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
	breq X339
	xjmp L924
X339:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X340
	xjmp L924
X340:
X224:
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
	.dbline 1690
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // NO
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
	.dbline 1691
; 			}
	xjmp L483
L924:
	.dbline 1692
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
	breq X341
	xjmp L945
X341:
X225:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X342
	xjmp L945
X342:
X226:
	.dbline 1692
	.dbline 1693
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1694
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1695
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
	.dbline 1697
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
	.dbline 1698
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
	.dbline 1700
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
	.dbline 1702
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
	.dbline 1703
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
	.dbline 1704
; 			}
	xjmp L483
L945:
	.dbline 1706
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
	breq X343
	xjmp L966
X343:
X227:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X344
	xjmp L966
X344:
X228:
	.dbline 1706
	.dbline 1707
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1708
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1709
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
	.dbline 1711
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
	.dbline 1712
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
	.dbline 1714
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
	.dbline 1716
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
	.dbline 1717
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
	.dbline 1718
; 			}
	xjmp L483
L966:
	.dbline 1719
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x0C)){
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
	breq X345
	xjmp L987
X345:
X229:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X346
	xjmp L987
X346:
X230:
	.dbline 1719
	.dbline 1720
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1721
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1722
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
	.dbline 1724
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
	.dbline 1725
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
	.dbline 1727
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
	.dbline 1729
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
	.dbline 1730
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
	.dbline 1731
; 			}
	xjmp L483
L987:
	.dbline 1732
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
	breq X347
	xjmp L1008
X347:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X348
	xjmp L1008
X348:
X232:
	.dbline 1732
	.dbline 1733
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1734
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1735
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
	.dbline 1737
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
	.dbline 1738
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
	.dbline 1740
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
	.dbline 1742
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
	.dbline 1743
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
	.dbline 1744
; 			}
	xjmp L483
L1008:
	.dbline 1746
; 		
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x09)){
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
	breq X349
	xjmp L1029
X349:
X233:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X350
	xjmp L1029
X350:
X234:
	.dbline 1746
	.dbline 1747
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1748
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1749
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
	.dbline 1751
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
	.dbline 1752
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
	.dbline 1754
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
	.dbline 1756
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
	.dbline 1757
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
	.dbline 1758
; 			}
	xjmp L483
L1029:
	.dbline 1759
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
	breq X351
	xjmp L1050
X351:
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X352
	xjmp L1050
X352:
X236:
	.dbline 1759
	.dbline 1760
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1761
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1762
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
	.dbline 1764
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
	.dbline 1765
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
	.dbline 1767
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
	.dbline 1769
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
	.dbline 1770
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 105;  // NO
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldi R24,105
	std z+0,R24
	.dbline 1771
; 			}
	xjmp L483
L1050:
	.dbline 1773
; 					 
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){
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
	breq X353
	xjmp L1071
X353:
X237:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X354
	xjmp L1071
X354:
X238:
	.dbline 1773
	.dbline 1774
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1775
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1776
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
	.dbline 1778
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
	.dbline 1779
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
	.dbline 1781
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
	.dbline 1783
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
	.dbline 1784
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
	.dbline 1785
; 			}
	xjmp L483
L1071:
	.dbline 1787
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
	breq X355
	xjmp L1092
X355:
X239:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X356
	xjmp L1092
X356:
X240:
	.dbline 1787
	.dbline 1788
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1789
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1790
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
	.dbline 1792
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
	.dbline 1793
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
	.dbline 1795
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
	.dbline 1797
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
	.dbline 1798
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
	.dbline 1799
; 			}
	xjmp L483
L1092:
	.dbline 1800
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
	breq X357
	xjmp L1113
X357:
X241:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X358
	xjmp L1113
X358:
X242:
	.dbline 1800
	.dbline 1801
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1802
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1803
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
	.dbline 1805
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
	.dbline 1806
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
	.dbline 1808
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
	.dbline 1810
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
	.dbline 1811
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
	.dbline 1812
; 			}
	xjmp L483
L1113:
	.dbline 1813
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
	breq X359
	xjmp L1134
X359:
X243:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X360
	xjmp L1134
X360:
X244:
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
	.dbline 1824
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
	.dbline 1826
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
; 			}
	xjmp L483
L1134:
	.dbline 1827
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
	breq X361
	xjmp L1155
X361:
X245:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X362
	xjmp L1155
X362:
X246:
	.dbline 1827
	.dbline 1828
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1829
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1830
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
	.dbline 1832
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
	.dbline 1833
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
	.dbline 1835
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
	.dbline 1837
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
	.dbline 1838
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
	.dbline 1839
; 			}
	xjmp L483
L1155:
	.dbline 1841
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
	breq X363
	xjmp L1176
X363:
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X364
	xjmp L1176
X364:
X248:
	.dbline 1841
	.dbline 1842
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1843
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1844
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
	.dbline 1846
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
	.dbline 1847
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
	.dbline 1849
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
	.dbline 1851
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
	.dbline 1852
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
	.dbline 1853
; 			}
	xjmp L483
L1176:
	.dbline 1855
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
	breq X365
	xjmp L1197
X365:
X249:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X366
	xjmp L1197
X366:
X250:
	.dbline 1855
	.dbline 1856
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1857
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1858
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
	.dbline 1860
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
	.dbline 1861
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
	.dbline 1863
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
	.dbline 1865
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
	.dbline 1866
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
	.dbline 1867
; 			}
	xjmp L483
L1197:
	.dbline 1869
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
	breq X367
	xjmp L1218
X367:
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X368
	xjmp L1218
X368:
X252:
	.dbline 1869
	.dbline 1870
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1871
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1872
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
	.dbline 1874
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
	.dbline 1875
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
	.dbline 1877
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
	.dbline 1879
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
	.dbline 1880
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
	.dbline 1881
; 			}
	xjmp L483
L1218:
	.dbline 1883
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
	brne L1241
X253:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1241
X254:
	.dbline 1883
	.dbline 1884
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
	.dbline 1885
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1886
; 		 	  }
	xjmp L483
L1241:
	.dbline 1888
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
	brne L1247
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1247
X256:
	.dbline 1888
	.dbline 1889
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
	.dbline 1890
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1891
; 		 	  }
	xjmp L483
L1247:
	.dbline 1893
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
	brne L1253
X257:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1253
X258:
	.dbline 1893
	.dbline 1894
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
	.dbline 1895
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1896
; 		 	  }
	xjmp L483
L1253:
	.dbline 1898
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
	brne L1259
X259:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1259
X260:
	.dbline 1898
	.dbline 1899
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
	.dbline 1900
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1901
; 		 	  }
	xjmp L483
L1259:
	.dbline 1902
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
	brne L1265
X261:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1265
X262:
	.dbline 1902
	.dbline 1903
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
	.dbline 1904
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1905
; 		 	  }
	xjmp L483
L1265:
	.dbline 1906
; 		 else{
	.dbline 1908
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1909
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1911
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
	.dbline 1912
; 		 	 }
	.dbline 1914
; 		 
; 		 break;
	xjmp L483
L1272:
	.dbline 1916
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1917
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
	breq X369
	xjmp L1273
X369:
X263:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X370
	xjmp L1273
X370:
X264:
	.dbline 1917
	.dbline 1918
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1919
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1920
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
	.dbline 1922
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
	.dbline 1923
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
	.dbline 1925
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
	.dbline 1927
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
	.dbline 1928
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
	.dbline 1929
; 			}
	xjmp L483
L1273:
	.dbline 1930
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x0E)){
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
	breq X371
	xjmp L1298
X371:
X265:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X372
	xjmp L1298
X372:
X266:
	.dbline 1930
	.dbline 1931
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1932
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1933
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
	.dbline 1935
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
	.dbline 1936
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
	.dbline 1938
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
	.dbline 1940
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X373
	xjmp L1315
X373:
X267:
	.dbline 1940
	.dbline 1941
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
	.dbline 1942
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
	.dbline 1943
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
	.dbline 1944
; 			   }
	xjmp L483
L1315:
	.dbline 1945
; 			else{
	.dbline 1946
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
	.dbline 1947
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
	.dbline 1948
; 			   }
	.dbline 1949
; 			}
	xjmp L483
L1298:
	.dbline 1950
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
	breq X374
	xjmp L1333
X374:
X268:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X375
	xjmp L1333
X375:
X269:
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
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X376
	xjmp L1350
X376:
X270:
	.dbline 1960
	.dbline 1961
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
	.dbline 1962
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
	.dbline 1963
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
	.dbline 1964
; 			   }
	xjmp L483
L1350:
	.dbline 1965
; 			else{
	.dbline 1966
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
	.dbline 1967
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
	.dbline 1968
; 			   }
	.dbline 1969
; 			}
	xjmp L483
L1333:
	.dbline 1971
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
	breq X377
	xjmp L1368
X377:
X271:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X378
	xjmp L1368
X378:
X272:
	.dbline 1971
	.dbline 1972
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1973
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1974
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
	.dbline 1976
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
	.dbline 1977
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
	.dbline 1979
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
	.dbline 1981
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X379
	xjmp L1385
X379:
X273:
	.dbline 1981
	.dbline 1982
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
	.dbline 1983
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
	.dbline 1984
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
	.dbline 1985
; 			   }
	xjmp L483
L1385:
	.dbline 1986
; 			else{
	.dbline 1987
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
	.dbline 1988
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
	.dbline 1989
; 			   }
	.dbline 1990
; 			}
	xjmp L483
L1368:
	.dbline 1991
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
	breq X380
	xjmp L1403
X380:
X274:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X381
	xjmp L1403
X381:
X275:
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
	.dbline 2002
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
	.dbline 2003
; 			}
	xjmp L483
L1403:
	.dbline 2025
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
	breq X382
	xjmp L1424
X382:
X276:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X383
	xjmp L1424
X383:
X277:
	.dbline 2025
	.dbline 2026
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2027
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2028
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
	.dbline 2030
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
	.dbline 2031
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
	.dbline 2033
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
	.dbline 2035
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X384
	xjmp L1441
X384:
X278:
	.dbline 2035
	.dbline 2036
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
	.dbline 2037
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
	.dbline 2038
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
	.dbline 2039
; 			   }
	xjmp L483
L1441:
	.dbline 2040
; 			else{
	.dbline 2041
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
	.dbline 2042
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
	.dbline 2043
; 			   }
	.dbline 2044
; 			}
	xjmp L483
L1424:
	.dbline 2045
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
	breq X385
	xjmp L1459
X385:
X279:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X386
	xjmp L1459
X386:
X280:
	.dbline 2045
	.dbline 2046
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2047
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2048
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
	.dbline 2050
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
	.dbline 2051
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
	.dbline 2053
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
	.dbline 2055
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
	.dbline 2056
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
	.dbline 2057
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
	.dbline 2058
; 			}
	xjmp L483
L1459:
	.dbline 2059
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
	breq X387
	xjmp L1486
X387:
X281:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X388
	xjmp L1486
X388:
X282:
	.dbline 2059
	.dbline 2060
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2061
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2062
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
	.dbline 2064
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
	.dbline 2065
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
	.dbline 2067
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
	.dbline 2069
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
	.dbline 2070
; 			if (dashboard_enabled){
	lds R2,_dashboard_enabled
	tst R2
	brne X389
	xjmp L1507
X389:
X283:
	.dbline 2070
	.dbline 2071
; 			   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L1509
X284:
	.dbline 2071
	.dbline 2072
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
	.dbline 2073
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
	.dbline 2074
; 			  	  }
	xjmp L483
L1509:
	.dbline 2075
; 			   else{
	.dbline 2076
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
	.dbline 2077
; 			   	  dialnorm_enable = NO;
	sts _dialnorm_enable,R2
	.dbline 2078
; 			   	  }
	.dbline 2079
; 			   }
	xjmp L483
L1507:
	.dbline 2080
; 			else{
	.dbline 2081
; 			   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L1519
X285:
	.dbline 2081
	.dbline 2082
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
	.dbline 2083
; 				  }
	xjmp L483
L1519:
	.dbline 2084
; 			   else{
	.dbline 2085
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
	.dbline 2086
; 			   	  dialnorm_enable = NO;
	sts _dialnorm_enable,R2
	.dbline 2087
; 			   	  }
	.dbline 2088
; 			   }
	.dbline 2089
; 			}
	xjmp L483
L1486:
	.dbline 2091
; 		 
; 		 else{
	.dbline 2093
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2094
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2096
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
	.dbline 2097
; 		 	 }
	.dbline 2099
; 		 
; 		 break;
	xjmp L483
L1526:
	.dbline 2102
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2103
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
	brne L1527
X286:
	.dbline 2103
	.dbline 2104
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
	.dbline 2105
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2106
; 		 	}
	xjmp L483
L1527:
	.dbline 2107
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
	brne L1531
X287:
	.dbline 2107
	.dbline 2108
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
	.dbline 2109
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2110
; 		 	}
	xjmp L483
L1531:
	.dbline 2112
; 		 
; 		 else {
	.dbline 2114
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2115
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2117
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
	.dbline 2118
; 		 	 }
	.dbline 2119
; 		 break;
	xjmp L483
L1536:
	.dbline 2121
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2122
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2123
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2125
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
	brne L1537
X288:
	.dbline 2125
	.dbline 2127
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
	.dbline 2129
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
	.dbline 2132
; 			// submenu count
; 		 	//MOb_buffer[MOB_buffer_free].buffer[2] = 0x02;
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x04;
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
	.dbline 2133
; 			}
	xjmp L483
L1537:
	.dbline 2134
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
	brne L1548
X289:
	.dbline 2134
	.dbline 2136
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
	.dbline 2138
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
	.dbline 2140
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
	.dbline 2141
; 			}
	xjmp L483
L1548:
	.dbline 2143
; 		 
; 		 else {
	.dbline 2145
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2146
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2148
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
	.dbline 2149
; 		 	 }
	.dbline 2150
; 		 break;
	xjmp L483
L1560:
	.dbline 2152
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2153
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
	brne L1561
X290:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1561
X291:
	.dbline 2153
	.dbline 2154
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
	.dbline 2155
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2156
; 		 	}
	xjmp L483
L1561:
	.dbline 2157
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
	brne L1567
X292:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1567
X293:
	.dbline 2157
	.dbline 2158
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
	.dbline 2159
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2160
; 		 	}
	xjmp L483
L1567:
	.dbline 2161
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
	brne L1573
X294:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1573
X295:
	.dbline 2161
	.dbline 2162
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
	.dbline 2163
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2164
; 		 	}
	xjmp L483
L1573:
	.dbline 2165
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
	brne L1579
X296:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1579
X297:
	.dbline 2165
	.dbline 2166
; 		 	frame_count = MultiFrameMessageTransmission(MenuNameDolbyE, MenuNameDolbyE_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuNameDolbyE_Message
	ldi R19,>_MenuNameDolbyE_Message
	ldi R24,<_MenuNameDolbyE
	ldi R25,>_MenuNameDolbyE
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
	.dbline 2167
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2168
; 		 	}
	xjmp L483
L1579:
	.dbline 2169
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	brne L1585
X298:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1585
X299:
	.dbline 2169
	.dbline 2170
; 		 	frame_count = MultiFrameMessageTransmission(MenuNameDolbyAC3, MenuNameDolbyAC3_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuNameDolbyAC3_Message
	ldi R19,>_MenuNameDolbyAC3_Message
	ldi R24,<_MenuNameDolbyAC3
	ldi R25,>_MenuNameDolbyAC3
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
	.dbline 2171
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2172
; 		 	}
	xjmp L483
L1585:
	.dbline 2173
; 		 else{
	.dbline 2175
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2176
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2178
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
	.dbline 2179
; 		 	 }
	.dbline 2180
; 		 break;
	xjmp L483
L1592:
	.dbline 2182
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2183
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
	brne L1593
X300:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1593
X301:
	.dbline 2183
	.dbline 2184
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
	.dbline 2185
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2186
; 		 	}
	xjmp L483
L1593:
	.dbline 2187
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
	brne L1599
X302:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1599
X303:
	.dbline 2187
	.dbline 2188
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
	.dbline 2189
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2190
; 		 	}
	xjmp L483
L1599:
	.dbline 2191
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
	brne L1605
X304:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1605
X305:
	.dbline 2191
	.dbline 2192
; 		 	frame_count = MultiFrameMessageTransmission(MenuDolbyEOID, MenuDolbyEOID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuDolbyEOID_Message
	ldi R19,>_MenuDolbyEOID_Message
	ldi R24,<_MenuDolbyEOID
	ldi R25,>_MenuDolbyEOID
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
	.dbline 2193
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2194
; 		 	}
	xjmp L483
L1605:
	.dbline 2195
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	brne L1611
X306:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1611
X307:
	.dbline 2195
	.dbline 2196
; 		 	frame_count = MultiFrameMessageTransmission(MenuDolbyAC3OID, MenuDolbyAC3OID_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_MenuDolbyAC3OID_Message
	ldi R19,>_MenuDolbyAC3OID_Message
	ldi R24,<_MenuDolbyAC3OID
	ldi R25,>_MenuDolbyAC3OID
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
	.dbline 2197
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2198
; 		 	}
	xjmp L483
L1611:
	.dbline 2199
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
	breq X390
	xjmp L1617
X390:
X308:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X391
	xjmp L1617
X391:
X309:
	.dbline 2199
	.dbline 2200
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L1623
X310:
	.dbline 2200
	.dbline 2201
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
	.dbline 2202
; 			   }
	xjmp L1624
L1623:
	.dbline 2203
; 			else{
	.dbline 2204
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
	.dbline 2205
; 				}
L1624:
	.dbline 2206
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2207
; 		 	}
	xjmp L483
L1617:
	.dbline 2208
; 		 else {
	.dbline 2210
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2211
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2213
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
	.dbline 2214
; 		 	 }
	.dbline 2215
; 		 break;
	xjmp L483
L1626:
	.dbline 2217
; 	case OGP_GET_MENU_STATE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2218
; 		 length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 2219
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2220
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
	.dbline 2222
; 		 	
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ //checking which menu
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
	breq X392
	xjmp L1628
X392:
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X393
	xjmp L1628
X393:
X312:
	.dbline 2222
	.dbline 2224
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
	.dbline 2226
; 			// submenu count
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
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
	.dbline 2228
; 			
; 			if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	brne L1642
X313:
	.dbline 2228
	.dbline 2229
; 			   if (aes2_lock == DOLBY_E)
	lds R24,_aes2_lock
	cpi R24,3
	brne L1644
X314:
	.dbline 2230
; 			   	  MOb_buffer[MOB_buffer_free].buffer[3] = 2;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	xjmp L483
L1644:
	.dbline 2232
; 			   else
; 			   	   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2233
; 			   }
	xjmp L483
L1642:
	.dbline 2234
; 			else{
	.dbline 2235
; 			   if (aes1_lock == DOLBY_E)
	lds R24,_aes1_lock
	cpi R24,3
	brne L1650
X315:
	.dbline 2236
; 			   	  MOb_buffer[MOB_buffer_free].buffer[3] = 2;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	xjmp L483
L1650:
	.dbline 2238
; 			   else
; 			   	   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2239
; 			   }
	.dbline 2240
; 			}
	xjmp L483
L1628:
	.dbline 2241
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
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
	breq X394
	xjmp L1656
X394:
X316:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X395
	xjmp L1656
X395:
X317:
	.dbline 2241
	.dbline 2243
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
	.dbline 2245
; 			// submenu count
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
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
	.dbline 2247
; 			
; 			if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	brne L1670
X318:
	.dbline 2247
	.dbline 2248
; 			   if (aes2_lock == DOLBY_AC3)
	lds R24,_aes2_lock
	cpi R24,2
	brne L1672
X319:
	.dbline 2249
; 			   	  MOb_buffer[MOB_buffer_free].buffer[3] = 2;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	xjmp L483
L1672:
	.dbline 2251
; 			   else
; 			   	   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2252
; 			   }
	xjmp L483
L1670:
	.dbline 2253
; 			else{
	.dbline 2254
; 			   if (aes1_lock == DOLBY_AC3)
	lds R24,_aes1_lock
	cpi R24,2
	brne L1678
X320:
	.dbline 2255
; 			   	  MOb_buffer[MOB_buffer_free].buffer[3] = 2;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	xjmp L483
L1678:
	.dbline 2257
; 			   else
; 			   	   MOb_buffer[MOB_buffer_free].buffer[3] = 0;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2258
; 			   }
	.dbline 2259
; 			}
	xjmp L483
L1656:
	.dbline 2260
; 		else{
	.dbline 2262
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
	.dbline 2264
; 			// submenu count
; 		 	MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2];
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
	.dbline 2266
; 			
; 			MOb_buffer[MOB_buffer_free].buffer[3] = 2;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+3
	ldi R25,>_MOb_buffer+6+3
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 2267
; 			}
	.dbline 2269
; 		
; 		 break;
	xjmp L483
L1694:
	.dbline 2271
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2272
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2273
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2275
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
	.dbline 2276
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 2277
; 		 break;
	xjmp L483
L1696:
	.dbline 2279
; 	case CANMSG_GET_SNMP_BASE: 
;          message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2280
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2281
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2283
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
	.dbline 2284
; 		 break;
	xjmp L483
L1698:
	.dbline 2286
; 	case CANMSG_GET_SNMP_OID: 
;          message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2287
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2288
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2290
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
	.dbline 2291
; 		 break;
	xjmp L483
L1700:
	.dbline 2293
; 	case CANMSG_GET_SNMP_TRAP: 
;          message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2294
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2295
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2297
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
	.dbline 2298
; 		 break;
	xjmp L483
L482:
	.dbline 2302
; 	
; 	default:
; //	 	CASCADE_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2303
;   	    frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2305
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
	.dbline 2306
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2307
; 		}
L483:
	.dbline -2
L481:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 2311
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 2313
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 2315
;  
;  WDR();
	wdr
	.dbline 2317
;  
;  SAVE_DATA(11, mode);    
	lds R18,_mode
	ldi R16,11
	xcall _SAVE_DATA
	.dbline 2319
; 
;  WDR();
	wdr
	.dbline 2321
;  
;  SAVE_DATA(13, downmix_type);    
	lds R18,_downmix_type
	ldi R16,13
	xcall _SAVE_DATA
	.dbline 2323
;  
;  WDR();
	wdr
	.dbline 2325
;  
;  SAVE_DATA(14, dialnorm_enable); 
	lds R18,_dialnorm_enable
	ldi R16,14
	xcall _SAVE_DATA
	.dbline 2327
;  
;  WDR();
	wdr
	.dbline 2329
;  
;  SAVE_DATA(15, reference_sel); 
	lds R18,_reference_sel
	ldi R16,15
	xcall _SAVE_DATA
	.dbline 2331
;  
;  WDR();
	wdr
	.dbline 2333
;  
;  SAVE_DATA(16, auto_swap); 
	lds R18,_auto_swap
	ldi R16,16
	xcall _SAVE_DATA
	.dbline 2335
;  
;  WDR();
	wdr
	.dbline -2
L1704:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 2340
;  
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 2341
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L1706
X396:
	.dbline 2341
	.dbline 2343
;  	
; 	WDR();
	wdr
	.dbline 2344
; 	mode = EEPROMread(11);
	ldi R16,11
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _mode,R16
	.dbline 2345
;  	downmix_type = EEPROMread(13);
	ldi R16,13
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _downmix_type,R10
	.dbline 2346
;  	dialnorm_enable = EEPROMread(14);
	ldi R16,14
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _dialnorm_enable,R10
	.dbline 2347
; 	reference_sel = EEPROMread(15);
	ldi R16,15
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _reference_sel,R10
	.dbline 2348
; 	auto_swap = EEPROMread(16);
	ldi R16,16
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _auto_swap,R10
	.dbline 2349
; 	WDR();
	wdr
	.dbline 2350
; 	}
L1706:
	.dbline -2
L1705:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v101\Dashboard.c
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
_MenuNameDolbyAC3::
	.blkb 4
	.dbsym e MenuNameDolbyAC3 _MenuNameDolbyAC3 S[.1]
_MenuNameDolbyE::
	.blkb 4
	.dbsym e MenuNameDolbyE _MenuNameDolbyE S[.1]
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
_MenuSet::
	.blkb 4
	.dbsym e MenuSet _MenuSet S[.1]
_MenuSet2::
	.blkb 4
	.dbsym e MenuSet2 _MenuSet2 S[.1]
_MenuSet1::
	.blkb 4
	.dbsym e MenuSet1 _MenuSet1 S[.1]
_MenuDolbyAC3OID::
	.blkb 4
	.dbsym e MenuDolbyAC3OID _MenuDolbyAC3OID S[.1]
_MenuDolbyEOID::
	.blkb 4
	.dbsym e MenuDolbyEOID _MenuDolbyEOID S[.1]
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
_Parameter2D::
	.blkb 4
	.dbsym e Parameter2D _Parameter2D S[.1]
_Parameter2C::
	.blkb 4
	.dbsym e Parameter2C _Parameter2C S[.1]
_Parameter2A::
	.blkb 4
	.dbsym e Parameter2A _Parameter2A S[.1]
_Parameter29::
	.blkb 4
	.dbsym e Parameter29 _Parameter29 S[.1]
_Parameter27::
	.blkb 4
	.dbsym e Parameter27 _Parameter27 S[.1]
_Parameter26::
	.blkb 4
	.dbsym e Parameter26 _Parameter26 S[.1]
_Parameter25::
	.blkb 4
	.dbsym e Parameter25 _Parameter25 S[.1]
_Parameter28::
	.blkb 4
	.dbsym e Parameter28 _Parameter28 S[.1]
_Parameter23B::
	.blkb 4
	.dbsym e Parameter23B _Parameter23B S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
_Parameter2B::
	.blkb 4
	.dbsym e Parameter2B _Parameter2B S[.1]
_Parameter24B::
	.blkb 4
	.dbsym e Parameter24B _Parameter24B S[.1]
_Parameter24A::
	.blkb 4
	.dbsym e Parameter24A _Parameter24A S[.1]
_Parameter23A::
	.blkb 4
	.dbsym e Parameter23A _Parameter23A S[.1]
_Parameter22B::
	.blkb 4
	.dbsym e Parameter22B _Parameter22B S[.1]
_Parameter22A::
	.blkb 4
	.dbsym e Parameter22A _Parameter22A S[.1]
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
; 
; }
