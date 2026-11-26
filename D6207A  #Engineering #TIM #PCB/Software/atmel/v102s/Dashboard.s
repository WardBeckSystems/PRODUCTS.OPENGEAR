	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.dbsym e create_message _create_message c
_dashboard_enabled::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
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
	.byte 2,4
	.byte 2,11
	.byte 1,5
	.byte 1,7
	.byte 1,11
	.byte 1,2
	.byte 2,2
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,6
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.blkb 2
	.area idata
	.byte 48,50
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.blkb 2
	.area idata
	.byte 'S,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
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
_Parameter24A_Message::
	.byte 0,2
	.byte 4,238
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
	.byte 218,8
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
	.byte 7,1
	.byte 32,'A
	.byte 'E,'S
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'i
	.byte 's,32
	.byte 'g,'r
	.byte 'e,'a
	.byte 't,'e
	.byte 'r,32
	.byte 't,'h
	.byte 'a,'n
	.byte 32,52
	.byte 56,'k
	.byte 'H,'z
	.byte 0
	.dbsym e Parameter24A_Message _Parameter24A_Message A[243:243]kc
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
_mode::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.dbsym e mode _mode c
_main_audio_sel::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
_reference_sel::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 342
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
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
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
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 15, 2,4, 2, 0x0b, 0x01, 0x05, 0x01, 0x07, 0x01, 0x0B,
; 							0x01, 0x02, 0x02, 0x02, 0x03, 0x0C, 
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
; #ifdef AES2_AVAILABLE
; //SIGNAL STATUS
; const char Parameter24A_Message[] = {0x00, 0x02, 0x04, 238, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 218, 8, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 18, chN, cho, SPACE, chA, chE, chS, SPACE, chA, chu, chd, chi, cho, SPACE, chL, cho, chc, chk, NULL,
; 							0x02, 0x02, 21, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 21, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							0x04, 0x01, 30, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chi, chs, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL, 
; 							0x05, 0x01, 34, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, SPACE, chi, chs, SPACE, chn, cho, cht, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL,
; 							0x06, 0x01, 34, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, SPACE, chi, chs, SPACE, chn, cho, cht, SPACE, cha, SPACE, chD, cho, chl, chb, chy, SPACE, chS, chi, chg, chn, cha, chl, NULL,
; 							0x07, 0x01, 32, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, chi, chs, SPACE, chg, chr, che, cha, cht, che, chr, SPACE, cht, chh, cha, chn, SPACE, NO4, NO8, chk, chH, chz, NULL,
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
; MultiFrameMessage Parameter22A, Parameter22B, Parameter23A, Parameter24A, Parameter24B;
; MultiFrameMessage Parameter2B, Parameter36, Parameter23B;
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
; void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void);
; void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; 
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; void MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB);
; 
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 343
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X22
	xjmp L4
X22:
X0:
	.dbline 343
	.dbline 344
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L6
X1:
	.dbline 344
	.dbline 345
;  	   parameter_refresh = AES1_LOCK;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 346
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 347
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 348
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 349
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 350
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
	.dbline 351
; 	   	  dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 352
; 	   }
	xjmp L7
L6:
	.dbline 354
; #ifdef AES2_AVAILABLE
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L10
X4:
	.dbline 354
	.dbline 355
;  	   parameter_refresh = AES2_LOCK;
	ldi R24,9
	sts _parameter_refresh,R24
	.dbline 356
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 357
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 358
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 359
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 360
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
	.dbline 361
; 	   	  dolby_error_check_complete = NO;
	clr R2
	sts _dolby_error_check_complete,R2
	.dbline 362
; 	   }
	xjmp L11
L10:
	.dbline 412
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
	.dbline 412
	.dbline 413
;  	   parameter_refresh = DIALNORM;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 414
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 415
; 	   pgroup_sel1 = group_sel1;
	lds R2,_group_sel1
	sts _pgroup_sel1,R2
	.dbline 416
; 	   }
	xjmp L15
L14:
	.dbline 417
;  	else if (downmix_type != pdownmix_type){
	lds R2,_pdownmix_type
	lds R3,_downmix_type
	cp R3,R2
	breq L16
X8:
	.dbline 417
	.dbline 418
;  	   parameter_refresh = DOWNMIX_TYPE;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 419
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 420
; 	   pdownmix_type = downmix_type;
	mov R2,R3
	sts _pdownmix_type,R2
	.dbline 421
; 	   }
	xjmp L17
L16:
	.dbline 422
; 	else if (mode != pmode){
	lds R2,_pmode
	lds R3,_mode
	cp R3,R2
	breq L18
X9:
	.dbline 422
	.dbline 423
;  	   parameter_refresh = MODE;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 424
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 425
; 	   pmode = mode;
	mov R2,R3
	sts _pmode,R2
	.dbline 426
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 428
; 	   //descriptor_change2 = YES;
; 	   descriptor_change = YES;
	sts _descriptor_change,R24
	.dbline 429
; 	   pDolby_card_installed = 255;
	ldi R24,255
	sts _pDolby_card_installed,R24
	.dbline 430
; 	   }
	xjmp L19
L18:
	.dbline 431
; 	else if (auto_swap != pauto_swap){
	lds R2,_pauto_swap
	lds R3,_auto_swap
	cp R3,R2
	breq L20
X10:
	.dbline 431
	.dbline 432
;  	   parameter_refresh = AUTO_SWAP;
	ldi R24,8
	sts _parameter_refresh,R24
	.dbline 433
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 434
; 	   pauto_swap = auto_swap;
	mov R2,R3
	sts _pauto_swap,R2
	.dbline 435
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 439
; 	   //descriptor_change3 = YES;
; 	   //menu_change = YES;
; 	   //signal_status_change = YES;
; 	   }
	xjmp L21
L20:
	.dbline 440
; 	else if (reference_sel != preference_sel){
	lds R2,_preference_sel
	lds R3,_reference_sel
	cp R3,R2
	breq L22
X11:
	.dbline 440
	.dbline 441
;  	   parameter_refresh = REFERENCE_SELECTOR;
	ldi R24,6
	sts _parameter_refresh,R24
	.dbline 442
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 443
; 	   preference_sel = reference_sel;
	mov R2,R3
	sts _preference_sel,R2
	.dbline 444
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 445
; 	   }
	xjmp L23
L22:
	.dbline 446
; 	else if (main_audio_sel != pmain_audio_sel){
	lds R2,_pmain_audio_sel
	lds R3,_main_audio_sel
	cp R3,R2
	breq L24
X12:
	.dbline 446
	.dbline 447
;  	   parameter_refresh = MAIN_AUDIO_SELECTOR;
	ldi R24,7
	sts _parameter_refresh,R24
	.dbline 448
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 449
; 	   pmain_audio_sel = main_audio_sel;
	mov R2,R3
	sts _pmain_audio_sel,R2
	.dbline 450
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 451
; 	   }
	xjmp L25
L24:
	.dbline 452
; 	else if (Dolby_card_installed != pDolby_card_installed){
	lds R2,_pDolby_card_installed
	lds R3,_Dolby_card_installed
	cp R3,R2
	breq L26
X13:
	.dbline 452
	.dbline 453
;  	   parameter_refresh = DOLBY_DECODER;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 454
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 455
; 	   pDolby_card_installed = Dolby_card_installed;
	mov R2,R3
	sts _pDolby_card_installed,R2
	.dbline 456
; 	   }
	xjmp L27
L26:
	.dbline 457
;     else if (menu_change == YES){
	lds R24,_menu_change
	cpi R24,1
	brne L28
X14:
	.dbline 457
	.dbline 458
; 	   parameter_refresh = MENU_CHANGE;
	ldi R24,13
	sts _parameter_refresh,R24
	.dbline 459
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 460
; 	   menu_change = NO;
	clr R2
	sts _menu_change,R2
	.dbline 461
; 	   }
	xjmp L29
L28:
	.dbline 462
; 	else if (descriptor_change == YES){
	lds R24,_descriptor_change
	cpi R24,1
	brne L30
X15:
	.dbline 462
	.dbline 463
; 	   parameter_refresh = DESCRIPTOR_CHANGE;
	ldi R24,10
	sts _parameter_refresh,R24
	.dbline 464
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 465
; 	   descriptor_change = NO;
	clr R2
	sts _descriptor_change,R2
	.dbline 466
; 	   }
	xjmp L31
L30:
	.dbline 467
; 	else if (descriptor_change2 == YES){
	lds R24,_descriptor_change2
	cpi R24,1
	brne L32
X16:
	.dbline 467
	.dbline 468
; 	   parameter_refresh = DESCRIPTOR_CHANGE2;
	ldi R24,11
	sts _parameter_refresh,R24
	.dbline 469
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 470
; 	   descriptor_change2 = NO;
	clr R2
	sts _descriptor_change2,R2
	.dbline 471
; 	   }
	xjmp L33
L32:
	.dbline 472
; 	else if (descriptor_change3 == YES){
	lds R24,_descriptor_change3
	cpi R24,1
	brne L34
X17:
	.dbline 472
	.dbline 473
; 	   parameter_refresh = DESCRIPTOR_CHANGE3;
	ldi R24,12
	sts _parameter_refresh,R24
	.dbline 474
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 475
; 	   descriptor_change3 = NO;
	clr R2
	sts _descriptor_change3,R2
	.dbline 476
; 	   }
	xjmp L35
L34:
	.dbline 477
; 	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L36
X18:
	.dbline 477
	.dbline 478
; 	   parameter_refresh = SIGNAL_STATUS;
	clr R2
	sts _parameter_refresh,R2
	.dbline 479
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 480
; 	   signal_status_change = NO;
	sts _signal_status_change,R2
	.dbline 481
; 	   }
	xjmp L37
L36:
	.dbline 482
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L38
X19:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L38
X20:
	.dbline 482
	.dbline 483
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,9
	brlo L40
X21:
	.dbline 484
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L41
L40:
	.dbline 486
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L41:
	.dbline 487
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
	.dbline 488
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
	.dbline 492
; }
; /****************************************************************************/
; void DATA_SETUP(void)
; {
	.dbline 497
;    unsigned char temp;
;    
; //   *(ParamBoardRev_Message+8) = board_revision;
;    
;    WDR();
	wdr
	.dbline 499
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 500
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 501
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
	.dbline 503
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 504
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 505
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
	.dbline 507
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 508
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 509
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
	.dbline 511
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 512
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 513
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
	.dbline 515
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 516
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 517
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
	.dbline 519
; 
;    WDR();
	wdr
	.dbline 521
;    
;    temp = sizeof(Menu0OID_Message);
	ldi R20,14
	.dbline 522
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 523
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
	.dbline 525
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,26
	.dbline 526
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 527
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
	.dbline 529
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,16
	.dbline 530
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 531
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
	.dbline 533
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,14
	.dbline 534
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 535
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
	.dbline 537
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,36
	.dbline 538
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 539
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
	.dbline 541
;    
;    WDR();
	wdr
	.dbline 543
; 
;    temp = sizeof(Parameter22A_Message);
	ldi R20,95
	.dbline 544
;    Parameter22A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22A+1,R3
	sts _Parameter22A,R2
	.dbline 545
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
	.dbline 547
;    
;    temp = sizeof(Parameter22B_Message);
	ldi R20,90
	.dbline 548
;    Parameter22B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22B+1,R3
	sts _Parameter22B,R2
	.dbline 549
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
	.dbline 551
;    
;    temp = sizeof(Parameter23A_Message);
	ldi R20,68
	.dbline 552
;    Parameter23A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23A+1,R3
	sts _Parameter23A,R2
	.dbline 553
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
	.dbline 555
;    
;    temp = sizeof(Parameter23B_Message);
	ldi R20,97
	.dbline 556
;    Parameter23B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23B+1,R3
	sts _Parameter23B,R2
	.dbline 557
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
	.dbline 559
;    
;    temp = sizeof(Parameter24A_Message);
	ldi R20,243
	.dbline 560
;    Parameter24A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24A+1,R3
	sts _Parameter24A,R2
	.dbline 561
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
	.dbline 563
;    
;    temp = sizeof(Parameter24B_Message);
	ldi R20,55
	.dbline 564
;    Parameter24B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24B+1,R3
	sts _Parameter24B,R2
	.dbline 565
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
	.dbline 567
;   
;    temp = sizeof(Parameter2B_Message);
	ldi R20,87
	.dbline 568
;    Parameter2B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2B+1,R3
	sts _Parameter2B,R2
	.dbline 569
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
	.dbline 571
; 
;    temp = sizeof(Parameter31_Message);
	ldi R20,47
	.dbline 572
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 573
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
	.dbline 575
;   
;    temp = sizeof(Parameter32_Message);
	ldi R20,218
	.dbline 576
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 577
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
	.dbline 579
;   
;    temp = sizeof(Parameter33A_Message);
	ldi R20,101
	.dbline 580
;    Parameter33A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33A+1,R3
	sts _Parameter33A,R2
	.dbline 581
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
	.dbline 583
;    
;    temp = sizeof(Parameter33B_Message);
	ldi R20,90
	.dbline 584
;    Parameter33B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter33B+1,R3
	sts _Parameter33B,R2
	.dbline 585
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
	.dbline 587
;    
;    temp = sizeof(Parameter36_Message);
	ldi R20,29
	.dbline 588
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 589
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
	.dbline 591
;   
;    temp = sizeof(Parameter3E_Message);
	ldi R20,43
	.dbline 592
;    Parameter3E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3E+1,R3
	sts _Parameter3E,R2
	.dbline 593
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
	.dbline 595
;   
;    temp = sizeof(Parameter3C_Message);
	ldi R20,31
	.dbline 596
;    Parameter3C.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3C+1,R3
	sts _Parameter3C,R2
	.dbline 597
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
	.dbline 599
;    
;    temp = sizeof(Parameter3D_Message);
	ldi R20,46
	.dbline 600
;    Parameter3D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3D+1,R3
	sts _Parameter3D,R2
	.dbline 601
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
	.dbline 603
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 604
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 605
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
	.dbline 607
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 608
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 609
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
	.dbline 611
;    
;    WDR();
	wdr
	.dbline 613
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 614
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 615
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
	.dbline 617
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 618
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 619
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
	.dbline 621
;    
;    WDR();
	wdr
	.dbline 623
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,18
	.dbline 624
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 625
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
	.dbline 627
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 628
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 629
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
	.dbline 631
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 632
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 633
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
	.dbline 635
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 636
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 637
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
	.dbline 639
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 640
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 641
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
	.dbline 643
;    
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,10
	.dbline 644
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 645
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
	.dbline -1
	.dbline 651
;  	 	   
; }
; 
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 652
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X83
	xjmp L79
X83:
X27:
	.dbline 652
	.dbline 653
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 654
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L81
X28:
	lds R2,_start_parameter_dump
	tst R2
	brne L81
X29:
	.dbline 654
	.dbline 656
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 657
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 659
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 660
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 661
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
	.dbline 663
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
	.dbline 666
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 667
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 668
; 	   	  }
	xjmp L80
L81:
	.dbline 669
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X84
	xjmp L84
X84:
X30:
	.dbline 669
	.dbline 672
; //    		COM_ACTIVITY_LED_ON;
; //			CASCADE_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 674
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 676
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X85
	xjmp L86
X85:
X31:
	.dbline 676
	.dbline 677
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 679
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 680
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
	.dbline 682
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
	.dbline 683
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
	.dbline 685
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
	.dbline 687
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L95
X32:
	.dbline 687
	.dbline 688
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
	.dbline 689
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
	.dbline 690
; 			   	  }
	xjmp L87
L95:
	.dbline 691
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L101
X33:
	.dbline 691
	.dbline 692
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
	.dbline 693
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
	.dbline 694
; 			   	  }
	xjmp L87
L101:
	.dbline 695
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L107
X34:
	.dbline 695
	.dbline 696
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
	.dbline 697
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
	.dbline 698
; 			   	  }
	xjmp L87
L107:
	.dbline 699
; 			   else{
	.dbline 700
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
	.dbline 701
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
	.dbline 702
; 			   	  }
	.dbline 703
; 			   }
	xjmp L87
L86:
	.dbline 705
; #ifdef AES2_AVAILABLE
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,9
	breq X86
	xjmp L117
X86:
X35:
	.dbline 705
	.dbline 706
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 707
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 708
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
	.dbline 710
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
	.dbline 711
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
	.dbline 713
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
	.dbline 715
; 		 	   // value
; 		 	   if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L126
X36:
	.dbline 715
	.dbline 716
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
	.dbline 717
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
	.dbline 718
; 			   	  }
	xjmp L118
L126:
	.dbline 719
; 			   else if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L132
X37:
	.dbline 719
	.dbline 720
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
	.dbline 721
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
	.dbline 722
; 			   	  }
	xjmp L118
L132:
	.dbline 723
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L138
X38:
	.dbline 723
	.dbline 724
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
	.dbline 725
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
	.dbline 726
; 			   	  }
	xjmp L118
L138:
	.dbline 727
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L144
X39:
	.dbline 727
	.dbline 728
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
	.dbline 729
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
	.dbline 730
; 			   	  }
	xjmp L118
L144:
	.dbline 731
; 			   else{
	.dbline 732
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
	.dbline 733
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
	.dbline 734
; 			   	  }
	.dbline 735
; 			   }
	xjmp L118
L117:
	.dbline 737
; #endif
; 			else if (parameter_refresh == DOLBY_DECODER){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X87
	xjmp L154
X87:
X40:
	.dbline 737
	.dbline 738
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 739
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 740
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
	.dbline 742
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
	.dbline 743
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
	.dbline 745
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
	.dbline 747
; 		 	   // value
; 		 	   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	breq X88
	xjmp L163
X88:
X41:
	.dbline 747
	.dbline 748
; 		   	   	  if (active == INPUT1){
	lds R2,_active
	tst R2
	breq X89
	xjmp L165
X89:
X42:
	.dbline 748
	.dbline 749
; 			   	  	 if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L167
X43:
	.dbline 749
	.dbline 750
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
	.dbline 751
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
	.dbline 752
; 			   	  	 	}
	xjmp L155
L167:
	.dbline 753
; 			   		 else{
	.dbline 754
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
	.dbline 755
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
	.dbline 756
; 			   	  	 	}
	.dbline 757
; 					  }
	xjmp L155
L165:
	.dbline 758
; 			   	  else if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	breq X90
	xjmp L177
X90:
X44:
	.dbline 758
	.dbline 759
; 			   	     if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L179
X45:
	.dbline 759
	.dbline 760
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
	.dbline 761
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
	.dbline 762
; 			   	  	 	}
	xjmp L155
L179:
	.dbline 763
; 			   		 else{
	.dbline 764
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
	.dbline 765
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
	.dbline 766
; 						}
	.dbline 767
; 			   	  	 }
	xjmp L155
L177:
	.dbline 768
; 			   	  else{
	.dbline 769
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
	.dbline 770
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
	.dbline 771
; 			   	  	 }
	.dbline 772
; 			   	  }
	xjmp L155
L163:
	.dbline 773
; 			   else{
	.dbline 774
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
	.dbline 775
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
	.dbline 776
; 			   	  }
	.dbline 777
; 			   }
	xjmp L155
L154:
	.dbline 778
;             else if (parameter_refresh == DIALNORM){ 
	lds R24,_parameter_refresh
	cpi R24,3
	breq X91
	xjmp L197
X91:
X46:
	.dbline 778
	.dbline 779
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 781
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 782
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
	.dbline 784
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
	.dbline 785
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
	.dbline 787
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
	.dbline 789
; 		 	   // value
; 		 	   if (dialnorm_enable == YES){
	lds R24,_dialnorm_enable
	cpi R24,1
	brne L206
X47:
	.dbline 789
	.dbline 790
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
	.dbline 791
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
	.dbline 792
; 			   	  }
	xjmp L198
L206:
	.dbline 793
; 			   else{
	.dbline 794
; 			      dialnorm_enable = NO;
	clr R2
	sts _dialnorm_enable,R2
	.dbline 795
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
	.dbline 796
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
	.dbline 797
; 			   	  }
	.dbline 798
; 			   }
	xjmp L198
L197:
	.dbline 799
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE){ 
	lds R24,_parameter_refresh
	cpi R24,10
	breq X92
	xjmp L216
X92:
X48:
	.dbline 799
	.dbline 801
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 802
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 803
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
	.dbline 805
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
	.dbline 806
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
	.dbline 808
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
	.dbline 809
; 		 	   }
	xjmp L217
L216:
	.dbline 811
; 			
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE3){ 
	lds R24,_parameter_refresh
	cpi R24,12
	breq X93
	xjmp L225
X93:
X49:
	.dbline 811
	.dbline 813
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 814
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 815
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
	.dbline 817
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
	.dbline 818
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
	.dbline 820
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
	.dbline 821
; 		 	   }
	xjmp L226
L225:
	.dbline 822
; 			else if (parameter_refresh == MENU_CHANGE){ 
	lds R24,_parameter_refresh
	cpi R24,13
	breq X94
	xjmp L234
X94:
X50:
	.dbline 822
	.dbline 824
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 825
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 826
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
	.dbline 828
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
	.dbline 829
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
	.dbline 831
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
	.dbline 832
; 		 	   }
	xjmp L235
L234:
	.dbline 834
; 			
; 			else if (parameter_refresh == DESCRIPTOR_CHANGE2){ 
	lds R24,_parameter_refresh
	cpi R24,11
	breq X95
	xjmp L243
X95:
X51:
	.dbline 834
	.dbline 836
; 			   //message_type_response = CANMSG_REPORT_PARAM;
; 	   		   message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 837
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 838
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
	.dbline 840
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
	.dbline 841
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
	.dbline 843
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
	.dbline 845
; 			   //paes1_lock = 255;
; 		 	   }
	xjmp L244
L243:
	.dbline 861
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
	breq X96
	xjmp L252
X96:
X52:
	.dbline 861
	.dbline 862
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 864
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 865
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
	.dbline 867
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
	.dbline 868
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
	.dbline 870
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
	.dbline 872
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
	.dbline 873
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
	.dbline 874
; 			   }
	xjmp L253
L252:
	.dbline 875
; 			else if (parameter_refresh == AUTO_SWAP){ 
	lds R24,_parameter_refresh
	cpi R24,8
	breq X97
	xjmp L265
X97:
X53:
	.dbline 875
	.dbline 876
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 878
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 879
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
	.dbline 881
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
	.dbline 882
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
	.dbline 884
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
	.dbline 886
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
	.dbline 887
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
	.dbline 888
; 			   }
	xjmp L266
L265:
	.dbline 890
; 			
; 			else if (parameter_refresh == REFERENCE_SELECTOR){ 
	lds R24,_parameter_refresh
	cpi R24,6
	breq X98
	xjmp L278
X98:
X54:
	.dbline 890
	.dbline 891
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 893
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 894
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
	.dbline 896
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
	.dbline 897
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
	.dbline 899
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
	.dbline 901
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
	.dbline 902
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
	.dbline 903
; 			   }
	xjmp L279
L278:
	.dbline 905
; 
; 			else if (parameter_refresh == DOWNMIX_TYPE){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X99
	xjmp L291
X99:
X55:
	.dbline 905
	.dbline 906
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 908
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 909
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
	.dbline 911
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
	.dbline 912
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
	.dbline 914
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
	.dbline 916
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
	.dbline 917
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
	.dbline 918
; 			   }
	xjmp L292
L291:
	.dbline 921
; 			
; #ifdef AES2_AVAILABLE
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X100
	xjmp L304
X100:
X56:
	.dbline 921
	.dbline 922
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 923
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 924
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 925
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
	.dbline 927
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
	.dbline 928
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
	.dbline 930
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
	.dbline 933
; 		 		 // value
; 		 		 //if (auto_swap == DISABLED){
; 				 if (mode == MODE4){  //dual aes input dolby+pcm
	lds R24,_mode
	cpi R24,3
	breq X101
	xjmp L313
X101:
X57:
	.dbline 933
	.dbline 934
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L315
X58:
	lds R2,_aes2_lock
	tst R2
	brne L315
X59:
	.dbline 934
	.dbline 935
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
	.dbline 936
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
	.dbline 937
; 			   	 	}
	xjmp L314
L315:
	.dbline 938
; 				  else if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L321
X60:
	.dbline 938
	.dbline 939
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
	.dbline 940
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
	.dbline 941
; 			   	 	}
	xjmp L314
L321:
	.dbline 942
; 				  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L327
X61:
	.dbline 942
	.dbline 943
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
	.dbline 944
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT7;  // AES1 GREATER THAN 48kHz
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
	.dbline 945
; 			   	 	}
	xjmp L314
L327:
	.dbline 946
; 				  else if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L333
X62:
	.dbline 946
	.dbline 947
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
	.dbline 948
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
	.dbline 949
; 			   	 	}
	xjmp L314
L333:
	.dbline 950
; 				  else if (aes2_lock >= DOLBY_E){  
	lds R24,_aes2_lock
	cpi R24,3
	brlo L339
X63:
	.dbline 950
	.dbline 951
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
	.dbline 952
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
	.dbline 953
; 			   	 	}
	xjmp L314
L339:
	.dbline 954
; 				  else{
	.dbline 955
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
	.dbline 956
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
	.dbline 957
; 			   	 	}
	.dbline 958
; 				  }
	xjmp L314
L313:
	.dbline 959
; 				 else if (mode == MODE1){  //single aes input w/ src
	lds R2,_mode
	tst R2
	breq X102
	xjmp L349
X102:
X64:
	.dbline 959
	.dbline 960
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L351
X65:
	lds R2,_aes2_lock
	tst R2
	brne L351
X66:
	.dbline 960
	.dbline 961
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
	.dbline 962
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
	.dbline 963
; 			   	 	}
	xjmp L350
L351:
	.dbline 964
; 				  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L357
X67:
	.dbline 964
	.dbline 965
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
	.dbline 966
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
	.dbline 967
; 			   	 	}
	xjmp L350
L357:
	.dbline 968
; 				  else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L363
X68:
	.dbline 968
	.dbline 969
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
	.dbline 970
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
	.dbline 971
; 			   	 	}
	xjmp L350
L363:
	.dbline 972
; 				  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L369
X69:
	.dbline 972
	.dbline 973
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
	.dbline 974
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
	.dbline 975
; 			   	 	}
	xjmp L350
L369:
	.dbline 976
; 				  else{
	.dbline 977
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
	.dbline 978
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
	.dbline 979
; 			   	 	}
	.dbline 980
; 				  }
	xjmp L350
L349:
	.dbline 981
; 			     else if (mode == MODE3){  //single aes input
	lds R24,_mode
	cpi R24,2
	breq X103
	xjmp L379
X103:
X70:
	.dbline 981
	.dbline 982
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L381
X71:
	lds R2,_aes2_lock
	tst R2
	brne L381
X72:
	.dbline 982
	.dbline 983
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
	.dbline 984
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
	.dbline 985
; 			   	 	}
	xjmp L380
L381:
	.dbline 986
; 				  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L387
X73:
	.dbline 986
	.dbline 987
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
	.dbline 988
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
	.dbline 989
; 			   	 	}
	xjmp L380
L387:
	.dbline 990
; 				  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L393
X74:
	.dbline 990
	.dbline 991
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
	.dbline 992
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
	.dbline 993
; 			   	 	}
	xjmp L380
L393:
	.dbline 1003
; 				  
; /*				  else if (aes1_lock < DOLBY_E){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
; 			   	 	}
; /*				  else if (aes2_lock == NO_LOCK){  
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // aes2 no lock
; 			   	 	}*/
; 				  else{
	.dbline 1004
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
	.dbline 1005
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
	.dbline 1006
; 			   	 	}
	.dbline 1007
; 				  }
	xjmp L380
L379:
	.dbline 1008
; 			     else{  //dual aes input w/ auto swap
	.dbline 1009
; 				  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L403
X75:
	lds R2,_aes2_lock
	tst R2
	brne L403
X76:
	.dbline 1009
	.dbline 1010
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
	.dbline 1011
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
	.dbline 1012
; 			   	 	}
	xjmp L404
L403:
	.dbline 1013
; 				  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
	lds R2,_active
	tst R2
	brne L409
X77:
	lds R2,_aes1_lock
	tst R2
	brne L409
X78:
	.dbline 1013
	.dbline 1014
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
	.dbline 1015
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
	.dbline 1016
; 			   	 	}
	xjmp L410
L409:
	.dbline 1021
; /*			      else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT5;  // aes2 no lock
; 			   	 	}*/
; 				  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
	lds R24,_active
	cpi R24,1
	brne L415
X79:
	lds R2,_aes2_lock
	tst R2
	brne L415
X80:
	.dbline 1021
	.dbline 1022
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
	.dbline 1023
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
	.dbline 1024
; 			   	 	}
	xjmp L416
L415:
	.dbline 1029
; /*			      else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
; 				    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = BIT6;  // aes2 no lock
; 			   	 	}*/
; 				  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L421
X81:
	.dbline 1029
	.dbline 1030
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
	.dbline 1031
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
	.dbline 1032
; 			   	 	}
	xjmp L422
L421:
	.dbline 1033
; 				  else{
	.dbline 1034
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
	.dbline 1035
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
	.dbline 1036
; 			   	 	}
L422:
L416:
L410:
L404:
	.dbline 1046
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
L380:
L350:
L314:
	.dbline 1047
; 				 }
L304:
L292:
L279:
L266:
L253:
L244:
L235:
L226:
L217:
L198:
L155:
L118:
L87:
	.dbline 1080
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
	.dbline 1081
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1083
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
	.dbline 1085
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1086
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1088
; 	   
; 	   		}
	xjmp L80
L84:
	.dbline 1089
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L80
X82:
	.dbline 1089
	.dbline 1090
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1093
; 			
; 			//CANTX(9);
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1094
; 		  	time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1096
; 	   
; 			}
	.dbline 1097
; 	}
	xjmp L80
L79:
	.dbline 1098
;  else{
	.dbline 1099
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1101
; //	 COM_ACTIVITY_LED_OFF;
; 	 }
L80:
	.dbline -2
L78:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L1545:
	.word `L1363
	.word `L434
	.word `L437
	.word `L444
	.word `L452
	.word `L434
	.word `L552
	.word `L1033
	.word `L434
	.word `L434
	.word `L434
	.word `L434
	.word `L434
	.word `L1287
	.word `L1297
	.word `L1321
	.word `L1341
	.word `L434
	.word `L434
	.word `L1365
	.word `L1370
	.word `L1506
	.area text(rom, con, rel)
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,9
	.dbline -1
	.dbline 1105
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1106
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1107
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X304
	xjmp L434
X304:
X104:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X305
	xjmp L434
X305:
X105:
	ldi R24,<L1545
	ldi R25,>L1545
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
X106:
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
	.dbline 1107
L437:
	.dbline 1109
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1110
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1111
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1112
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1115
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
	.dbline 1117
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
	.dbline 1118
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
	.dbline 1121
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L435
L444:
	.dbline 1123
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1125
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
	brne L445
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L445
X108:
	.dbline 1125
	.dbline 1126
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
	.dbline 1127
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1128
; 			}
	xjmp L435
L445:
	.dbline 1129
; 		 else{
	.dbline 1131
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1132
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1134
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
	.dbline 1135
; 		 	 }
	.dbline 1137
; 		 
; 		 break;
	xjmp L435
L452:
	.dbline 1139
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1140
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
	brne L453
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L453
X110:
	.dbline 1140
	.dbline 1147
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
	.dbline 1148
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1150
; 			   //}
; 		 	}
	xjmp L435
L453:
	.dbline 1151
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
	breq X306
	xjmp L459
X306:
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X307
	xjmp L459
X307:
X112:
	.dbline 1151
	.dbline 1152
; 		 	if (mode == MODE1){
	lds R2,_mode
	tst R2
	brne L465
X113:
	.dbline 1152
	.dbline 1153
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
	.dbline 1154
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1155
; 			   }
	xjmp L435
L465:
	.dbline 1156
; 			else{
	.dbline 1158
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
	.dbline 1159
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1160
; 			   }
	.dbline 1161
; 			}
	xjmp L435
L459:
	.dbline 1162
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
	brne L467
X114:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L467
X115:
	.dbline 1162
	.dbline 1169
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
	.dbline 1170
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1172
; 			   //}
; 		 	}
	xjmp L435
L467:
	.dbline 1173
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
	brne L473
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L473
X117:
	.dbline 1173
	.dbline 1174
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
	.dbline 1175
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1176
; 		 	}
	xjmp L435
L473:
	.dbline 1177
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
	brne L479
X118:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L479
X119:
	.dbline 1177
	.dbline 1178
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
	.dbline 1179
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1180
; 		 	}
	xjmp L435
L479:
	.dbline 1181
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
	brne L485
X120:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L485
X121:
	.dbline 1181
	.dbline 1182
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
	.dbline 1183
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1184
; 		 	}
	xjmp L435
L485:
	.dbline 1185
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
	brne L491
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L491
X123:
	.dbline 1185
	.dbline 1186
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
	.dbline 1187
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1188
; 		 	}
	xjmp L435
L491:
	.dbline 1189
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
	brne L497
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L497
X125:
	.dbline 1189
	.dbline 1190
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
	.dbline 1191
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1192
; 		 	}
	xjmp L435
L497:
	.dbline 1193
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
	brne L503
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L503
X127:
	.dbline 1193
	.dbline 1194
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
	.dbline 1195
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1196
; 		 	}
	xjmp L435
L503:
	.dbline 1197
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
	brne L509
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L509
X129:
	.dbline 1197
	.dbline 1198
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
	.dbline 1199
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1200
; 		 	}
	xjmp L435
L509:
	.dbline 1201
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
	brne L515
X130:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L515
X131:
	.dbline 1201
	.dbline 1202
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
	.dbline 1203
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1204
; 		 	}
	xjmp L435
L515:
	.dbline 1205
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
	brne L521
X132:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L521
X133:
	.dbline 1205
	.dbline 1206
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
	.dbline 1207
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1208
; 			}
	xjmp L435
L521:
	.dbline 1209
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
	brne L527
X134:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L527
X135:
	.dbline 1209
	.dbline 1210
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
	.dbline 1211
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1212
; 		 	}
	xjmp L435
L527:
	.dbline 1213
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
	brne L533
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L533
X137:
	.dbline 1213
	.dbline 1214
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
	.dbline 1215
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1216
; 		 	}
	xjmp L435
L533:
	.dbline 1217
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
	brne L539
X138:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	brne L539
X139:
	.dbline 1217
	.dbline 1218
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
	.dbline 1219
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1220
; 		 	}
	xjmp L435
L539:
	.dbline 1221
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
	brne L545
X140:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L545
X141:
	.dbline 1221
	.dbline 1222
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
	.dbline 1223
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1224
; 		 	}
	xjmp L435
L545:
	.dbline 1225
; 		 else{
	.dbline 1227
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1228
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1230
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
	.dbline 1231
; 		 	 }
	.dbline 1234
; 		 
; 			 
; 		 break;
	xjmp L435
L552:
	.dbline 1236
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1237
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
	breq X308
	xjmp L553
X308:
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X309
	xjmp L553
X309:
X143:
	.dbline 1237
	.dbline 1238
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1239
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1240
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
	.dbline 1242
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
	.dbline 1243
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
	.dbline 1245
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
	.dbline 1247
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L570
X144:
	.dbline 1247
	.dbline 1248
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
	.dbline 1249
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
	.dbline 1250
; 			   }
	xjmp L435
L570:
	.dbline 1251
; 			else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L576
X145:
	.dbline 1251
	.dbline 1252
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
	.dbline 1253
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
	.dbline 1254
; 			   }
	xjmp L435
L576:
	.dbline 1255
; 			else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L582
X146:
	.dbline 1255
	.dbline 1256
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
	.dbline 1257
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
	.dbline 1258
; 			   }
	xjmp L435
L582:
	.dbline 1259
; 			else{
	.dbline 1260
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
	.dbline 1261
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
	.dbline 1262
; 			   }
	.dbline 1263
; 			}
	xjmp L435
L553:
	.dbline 1264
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
	breq X310
	xjmp L592
X310:
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X311
	xjmp L592
X311:
X148:
	.dbline 1264
	.dbline 1265
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1266
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1267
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
	.dbline 1269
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
	.dbline 1270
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
	.dbline 1272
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
	.dbline 1274
; 		 	// value
; 		 	if (mode == MODE3){
	lds R24,_mode
	cpi R24,2
	brne L609
X149:
	.dbline 1274
	.dbline 1275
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
	.dbline 1276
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
	.dbline 1277
; 			   }
	xjmp L435
L609:
	.dbline 1278
; 			else if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L615
X150:
	.dbline 1278
	.dbline 1279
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
	.dbline 1280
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
	.dbline 1281
; 			   }
	xjmp L435
L615:
	.dbline 1282
; 			else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L621
X151:
	.dbline 1282
	.dbline 1283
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
	.dbline 1284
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
	.dbline 1285
; 			   }
	xjmp L435
L621:
	.dbline 1286
; 			else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L627
X152:
	.dbline 1286
	.dbline 1287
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
	.dbline 1288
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
	.dbline 1289
; 			   }
	xjmp L435
L627:
	.dbline 1290
; 			else{
	.dbline 1291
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
	.dbline 1292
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
	.dbline 1293
; 			   }
	.dbline 1294
; 			}
	xjmp L435
L592:
	.dbline 1296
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
	breq X312
	xjmp L637
X312:
X153:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X313
	xjmp L637
X313:
X154:
	.dbline 1296
	.dbline 1297
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1298
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1299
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
	.dbline 1301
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
	.dbline 1302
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
	.dbline 1304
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
	.dbline 1306
; 		 	// value
; 			if (mode == MODE4){ // Dual Aes input Dolby+PCM
	lds R24,_mode
	cpi R24,3
	breq X314
	xjmp L654
X314:
X155:
	.dbline 1306
	.dbline 1307
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L656
X156:
	lds R2,_aes2_lock
	tst R2
	brne L656
X157:
	.dbline 1307
	.dbline 1308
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
	.dbline 1309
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
	.dbline 1310
; 			   	 	}
	xjmp L435
L656:
	.dbline 1311
; 			  else if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L662
X158:
	.dbline 1311
	.dbline 1312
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
	.dbline 1313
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
	.dbline 1314
; 			   	 	}
	xjmp L435
L662:
	.dbline 1315
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L668
X159:
	.dbline 1315
	.dbline 1316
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
	.dbline 1317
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
	.dbline 1318
; 			   	 	}
	xjmp L435
L668:
	.dbline 1319
; 			  else if (aes2_lock >= DOLBY_E){  
	lds R24,_aes2_lock
	cpi R24,3
	brlo L674
X160:
	.dbline 1319
	.dbline 1320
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
	.dbline 1321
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
	.dbline 1322
; 			   	 	}
	xjmp L435
L674:
	.dbline 1323
; 			  else if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L680
X161:
	.dbline 1323
	.dbline 1324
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
	.dbline 1325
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
	.dbline 1326
; 			   	 	}
	xjmp L435
L680:
	.dbline 1327
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L686
X162:
	.dbline 1327
	.dbline 1328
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
	.dbline 1329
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
	.dbline 1330
; 			   	 	}
	xjmp L435
L686:
	.dbline 1331
; 			  else{
	.dbline 1332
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
	.dbline 1333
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
	.dbline 1334
; 			   	 	}
	.dbline 1335
; 				  }
	xjmp L435
L654:
	.dbline 1336
; 			else if (mode == MODE1){  //Single AES input w/ src
	lds R2,_mode
	tst R2
	breq X315
	xjmp L696
X315:
X163:
	.dbline 1336
	.dbline 1337
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L698
X164:
	lds R2,_aes2_lock
	tst R2
	brne L698
X165:
	.dbline 1337
	.dbline 1338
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
	.dbline 1339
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
	.dbline 1340
; 			 	}
	xjmp L435
L698:
	.dbline 1341
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L704
X166:
	.dbline 1341
	.dbline 1342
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
	.dbline 1343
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
	.dbline 1344
; 			   	}
	xjmp L435
L704:
	.dbline 1345
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L710
X167:
	.dbline 1345
	.dbline 1346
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
	.dbline 1347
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
	.dbline 1348
; 			   	}
	xjmp L435
L710:
	.dbline 1349
; 			  else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L716
X168:
	.dbline 1349
	.dbline 1350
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
	.dbline 1351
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
	.dbline 1352
; 			  	}
	xjmp L435
L716:
	.dbline 1353
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L722
X169:
	.dbline 1353
	.dbline 1354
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
	.dbline 1355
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
	.dbline 1356
; 			   	}
	xjmp L435
L722:
	.dbline 1357
; 			  else{
	.dbline 1358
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
	.dbline 1359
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
	.dbline 1360
; 			 	}
	.dbline 1361
; 			  }
	xjmp L435
L696:
	.dbline 1362
; 			else if (mode == MODE3){  //single AES input
	lds R24,_mode
	cpi R24,2
	breq X316
	xjmp L732
X316:
X170:
	.dbline 1362
	.dbline 1363
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L734
X171:
	lds R2,_aes2_lock
	tst R2
	brne L734
X172:
	.dbline 1363
	.dbline 1364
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
	.dbline 1365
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
	.dbline 1366
; 			 	}
	xjmp L435
L734:
	.dbline 1367
; 			  else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L740
X173:
	.dbline 1367
	.dbline 1368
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
	.dbline 1369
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
	.dbline 1370
; 			   	}
	xjmp L435
L740:
	.dbline 1371
; 			  else if (aes1_lock < DOLBY_E){  
	lds R24,_aes1_lock
	cpi R24,3
	brsh L746
X174:
	.dbline 1371
	.dbline 1372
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
	.dbline 1373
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
	.dbline 1374
; 			   	}
	xjmp L435
L746:
	.dbline 1375
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L752
X175:
	.dbline 1375
	.dbline 1376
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
	.dbline 1377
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
	.dbline 1378
; 			   	}
	xjmp L435
L752:
	.dbline 1379
; 			  else{
	.dbline 1380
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
	.dbline 1381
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
	.dbline 1382
; 			 	}
	.dbline 1383
; 			  }
	xjmp L435
L732:
	.dbline 1385
; 			
; 			else{ //dual aes input w/ auto swap
	.dbline 1386
; 			  if ((aes1_lock == NO_LOCK) && (aes2_lock == NO_LOCK)){
	lds R2,_aes1_lock
	tst R2
	brne L762
X176:
	lds R2,_aes2_lock
	tst R2
	brne L762
X177:
	.dbline 1386
	.dbline 1387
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
	.dbline 1388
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
	.dbline 1389
; 			 	}
	xjmp L435
L762:
	.dbline 1390
; 			  else if ((active == INPUT1) && (aes1_lock == NO_LOCK)){
	lds R2,_active
	tst R2
	brne L768
X178:
	lds R2,_aes1_lock
	tst R2
	brne L768
X179:
	.dbline 1390
	.dbline 1391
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
	.dbline 1392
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
	.dbline 1393
; 			   	 	}
	xjmp L435
L768:
	.dbline 1395
; 			  
; 			  else if ((active == INPUT1) && (aes1_lock < DOLBY_E)){
	lds R2,_active
	tst R2
	brne L774
X180:
	lds R24,_aes1_lock
	cpi R24,3
	brsh L774
X181:
	.dbline 1395
	.dbline 1396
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
	.dbline 1397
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
	.dbline 1398
; 			   	 	}
	xjmp L435
L774:
	.dbline 1399
; 			  else if ((active == INPUT2) && (aes2_lock == NO_LOCK)){
	lds R24,_active
	cpi R24,1
	brne L780
X182:
	lds R2,_aes2_lock
	tst R2
	brne L780
X183:
	.dbline 1399
	.dbline 1400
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
	.dbline 1401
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
	.dbline 1402
; 			   	 	}
	xjmp L435
L780:
	.dbline 1404
; 			  
; 			  else if ((active == INPUT2) && (aes2_lock < DOLBY_E)){
	lds R24,_active
	cpi R24,1
	brne L786
X184:
	lds R24,_aes2_lock
	cpi R24,3
	brsh L786
X185:
	.dbline 1404
	.dbline 1405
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
	.dbline 1406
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
	.dbline 1407
; 			   	 	}
	xjmp L435
L786:
	.dbline 1408
; 			  else if (ref_error == YES){  
	lds R24,_ref_error
	cpi R24,1
	brne L792
X186:
	.dbline 1408
	.dbline 1409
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
	.dbline 1410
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
	.dbline 1411
; 			   	 	}
	xjmp L435
L792:
	.dbline 1413
; 				    
; 			  else{
	.dbline 1414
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
	.dbline 1415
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
	.dbline 1416
; 			 	}
	.dbline 1417
; 			  }
	.dbline 1418
; 			 }
	xjmp L435
L637:
	.dbline 1455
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
	breq X317
	xjmp L802
X317:
X187:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X318
	xjmp L802
X318:
X188:
	.dbline 1455
	.dbline 1456
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1457
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1458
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
	.dbline 1460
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
	.dbline 1461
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
	.dbline 1463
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
	.dbline 1465
; 		 	// value
; 		 	if (Dolby_card_installed == YES){  // DOLBY DECODER
	lds R24,_Dolby_card_installed
	cpi R24,1
	breq X319
	xjmp L819
X319:
X189:
	.dbline 1465
	.dbline 1466
; 			   if (active == INPUT1){
	lds R2,_active
	tst R2
	breq X320
	xjmp L821
X320:
X190:
	.dbline 1466
	.dbline 1467
; 			   	  	 if (aes1_lock == NO_LOCK){
	lds R2,_aes1_lock
	tst R2
	brne L823
X191:
	.dbline 1467
	.dbline 1468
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
	.dbline 1469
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
	.dbline 1470
; 			   	  	 	}
	xjmp L435
L823:
	.dbline 1471
; 			   		 else{
	.dbline 1472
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
	.dbline 1473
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
	.dbline 1474
; 			   	  	 	}
	.dbline 1475
; 					  }
	xjmp L435
L821:
	.dbline 1476
; 			   	  else if (active == INPUT2){
	lds R24,_active
	cpi R24,1
	breq X321
	xjmp L833
X321:
X192:
	.dbline 1476
	.dbline 1477
; 			   	     if (aes2_lock == NO_LOCK){
	lds R2,_aes2_lock
	tst R2
	brne L835
X193:
	.dbline 1477
	.dbline 1478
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
	.dbline 1479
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
	.dbline 1480
; 			   	  	 	}
	xjmp L435
L835:
	.dbline 1481
; 			   		 else{
	.dbline 1482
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
	.dbline 1483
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
	.dbline 1484
; 						}
	.dbline 1485
; 			   	  	 }
	xjmp L435
L833:
	.dbline 1486
; 			   	  else{
	.dbline 1487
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
	.dbline 1488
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
	.dbline 1489
; 			   	  	 }
	.dbline 1490
; 			   	  }
	xjmp L435
L819:
	.dbline 1491
; 			else{
	.dbline 1492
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
	.dbline 1493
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
	.dbline 1494
; 			   }
	.dbline 1495
; 			}
	xjmp L435
L802:
	.dbline 1497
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
	breq X322
	xjmp L853
X322:
X194:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X323
	xjmp L853
X323:
X195:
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
	.dbline 1508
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
	.dbline 1509
; 			}
	xjmp L435
L853:
	.dbline 1510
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
	breq X324
	xjmp L874
X324:
X196:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X325
	xjmp L874
X325:
X197:
	.dbline 1510
	.dbline 1511
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1512
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1513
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
	.dbline 1515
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
	.dbline 1516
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
	.dbline 1518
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
	.dbline 1520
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
	.dbline 1521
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
	.dbline 1522
; 			}
	xjmp L435
L874:
	.dbline 1523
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
	breq X326
	xjmp L895
X326:
X198:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X327
	xjmp L895
X327:
X199:
	.dbline 1523
	.dbline 1524
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1525
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1526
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
	.dbline 1528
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
	.dbline 1529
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
	.dbline 1531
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
	.dbline 1533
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
	.dbline 1534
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
	.dbline 1536
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = main_audio_sel;  
; 			}
	xjmp L435
L895:
	.dbline 1537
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
	breq X328
	xjmp L916
X328:
X200:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X329
	xjmp L916
X329:
X201:
	.dbline 1537
	.dbline 1538
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1539
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1540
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
	.dbline 1542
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
	.dbline 1543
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
	.dbline 1545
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
	.dbline 1547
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
	.dbline 1548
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
	.dbline 1549
; 			}
	xjmp L435
L916:
	.dbline 1551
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
	breq X330
	xjmp L937
X330:
X202:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X331
	xjmp L937
X331:
X203:
	.dbline 1551
	.dbline 1552
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1553
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1554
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
	.dbline 1556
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
	.dbline 1557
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
	.dbline 1559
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
	.dbline 1561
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
	.dbline 1562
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
	.dbline 1563
; 			}
	xjmp L435
L937:
	.dbline 1565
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
	breq X332
	xjmp L958
X332:
X204:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X333
	xjmp L958
X333:
X205:
	.dbline 1565
	.dbline 1566
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1567
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1568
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
	.dbline 1570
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
	.dbline 1571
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
	.dbline 1573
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
	.dbline 1575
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
	.dbline 1576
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
	.dbline 1577
; 			}
	xjmp L435
L958:
	.dbline 1579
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
	breq X334
	xjmp L979
X334:
X206:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X335
	xjmp L979
X335:
X207:
	.dbline 1579
	.dbline 1580
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1581
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1582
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
	.dbline 1584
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
	.dbline 1585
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
	.dbline 1587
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
	.dbline 1589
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
	.dbline 1590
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
	.dbline 1591
; 			}
	xjmp L435
L979:
	.dbline 1593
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
	brne L1002
X208:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1002
X209:
	.dbline 1593
	.dbline 1594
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
	.dbline 1595
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1596
; 		 	  }
	xjmp L435
L1002:
	.dbline 1598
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
	brne L1008
X210:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1008
X211:
	.dbline 1598
	.dbline 1599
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
	.dbline 1600
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1601
; 		 	  }
	xjmp L435
L1008:
	.dbline 1603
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
	brne L1014
X212:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1014
X213:
	.dbline 1603
	.dbline 1604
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
	.dbline 1605
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1606
; 		 	  }
	xjmp L435
L1014:
	.dbline 1608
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
	brne L1020
X214:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1020
X215:
	.dbline 1608
	.dbline 1609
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
	.dbline 1610
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1611
; 		 	  }
	xjmp L435
L1020:
	.dbline 1612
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
	brne L1026
X216:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L1026
X217:
	.dbline 1612
	.dbline 1613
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
	.dbline 1614
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1615
; 		 	  }
	xjmp L435
L1026:
	.dbline 1616
; 		 else{
	.dbline 1618
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1619
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1621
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
	.dbline 1622
; 		 	 }
	.dbline 1624
; 		 
; 		 break;
	xjmp L435
L1033:
	.dbline 1626
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1627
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
	breq X336
	xjmp L1034
X336:
X218:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X337
	xjmp L1034
X337:
X219:
	.dbline 1627
	.dbline 1628
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1629
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1630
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
	.dbline 1632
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
	.dbline 1633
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
	.dbline 1635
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
	.dbline 1637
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
	.dbline 1638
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
	.dbline 1639
; 			}
	xjmp L435
L1034:
	.dbline 1640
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
	breq X338
	xjmp L1059
X338:
X220:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X339
	xjmp L1059
X339:
X221:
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
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X340
	xjmp L1076
X340:
X222:
	.dbline 1650
	.dbline 1651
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
	.dbline 1652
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
	.dbline 1653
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
	.dbline 1654
; 			   }
	xjmp L435
L1076:
	.dbline 1655
; 			else{
	.dbline 1656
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
	.dbline 1657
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
	.dbline 1658
; 			   }
	.dbline 1659
; 			}
	xjmp L435
L1059:
	.dbline 1660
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
	breq X341
	xjmp L1094
X341:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X342
	xjmp L1094
X342:
X224:
	.dbline 1660
	.dbline 1661
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1662
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1663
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
	.dbline 1665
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
	.dbline 1666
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
	.dbline 1668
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
	.dbline 1670
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X343
	xjmp L1111
X343:
X225:
	.dbline 1670
	.dbline 1671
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
	.dbline 1672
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
	.dbline 1673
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
	.dbline 1674
; 			   }
	xjmp L435
L1111:
	.dbline 1675
; 			else{
	.dbline 1676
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
	.dbline 1677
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
	.dbline 1678
; 			   }
	.dbline 1679
; 			}
	xjmp L435
L1094:
	.dbline 1681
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
	breq X344
	xjmp L1129
X344:
X226:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X345
	xjmp L1129
X345:
X227:
	.dbline 1681
	.dbline 1682
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1683
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1684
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
	.dbline 1686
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
	.dbline 1687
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
	.dbline 1689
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
	.dbline 1691
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X346
	xjmp L1146
X346:
X228:
	.dbline 1691
	.dbline 1692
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
	.dbline 1693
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
	.dbline 1694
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
	.dbline 1695
; 			   }
	xjmp L435
L1146:
	.dbline 1696
; 			else{
	.dbline 1697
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
	.dbline 1698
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
	.dbline 1699
; 			   }
	.dbline 1700
; 			}
	xjmp L435
L1129:
	.dbline 1701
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
	breq X347
	xjmp L1164
X347:
X229:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X348
	xjmp L1164
X348:
X230:
	.dbline 1701
	.dbline 1702
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1703
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1704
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
	.dbline 1706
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
	.dbline 1707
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
	.dbline 1709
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
	.dbline 1711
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
	.dbline 1712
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
	.dbline 1713
; 			}
	xjmp L435
L1164:
	.dbline 1735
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
	breq X349
	xjmp L1185
X349:
X231:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X350
	xjmp L1185
X350:
X232:
	.dbline 1735
	.dbline 1736
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1737
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1738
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
	.dbline 1740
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
	.dbline 1741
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
	.dbline 1743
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
	.dbline 1745
; 		 	// value
; 			if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	breq X351
	xjmp L1202
X351:
X233:
	.dbline 1745
	.dbline 1746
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
	.dbline 1747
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
	.dbline 1748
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
	.dbline 1749
; 			   }
	xjmp L435
L1202:
	.dbline 1750
; 			else{
	.dbline 1751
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
	.dbline 1752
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
	.dbline 1753
; 			   }
	.dbline 1754
; 			}
	xjmp L435
L1185:
	.dbline 1755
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
	breq X352
	xjmp L1220
X352:
X234:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X353
	xjmp L1220
X353:
X235:
	.dbline 1755
	.dbline 1756
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1757
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1758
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
	.dbline 1760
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
	.dbline 1761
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
	.dbline 1763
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
	.dbline 1765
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
	.dbline 1766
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
	.dbline 1767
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
	.dbline 1768
; 			}
	xjmp L435
L1220:
	.dbline 1769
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
	breq X354
	xjmp L1247
X354:
X236:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X355
	xjmp L1247
X355:
X237:
	.dbline 1769
	.dbline 1770
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1771
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1772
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
	.dbline 1774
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
	.dbline 1775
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
	.dbline 1777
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
	.dbline 1779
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
	.dbline 1780
; 			if (dashboard_enabled){
	lds R2,_dashboard_enabled
	tst R2
	brne X356
	xjmp L1268
X356:
X238:
	.dbline 1780
	.dbline 1781
; 			   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L1270
X239:
	.dbline 1781
	.dbline 1782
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
	.dbline 1783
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
	.dbline 1784
; 			  	  }
	xjmp L435
L1270:
	.dbline 1785
; 			   else{
	.dbline 1786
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
	.dbline 1787
; 			   	  dialnorm_enable = NO;
	sts _dialnorm_enable,R2
	.dbline 1788
; 			   	  }
	.dbline 1789
; 			   }
	xjmp L435
L1268:
	.dbline 1790
; 			else{
	.dbline 1791
; 			   if (Dolby_card_installed == YES){
	lds R24,_Dolby_card_installed
	cpi R24,1
	brne L1280
X240:
	.dbline 1791
	.dbline 1792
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
	.dbline 1793
; 				  }
	xjmp L435
L1280:
	.dbline 1794
; 			   else{
	.dbline 1795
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
	.dbline 1796
; 			   	  dialnorm_enable = NO;
	sts _dialnorm_enable,R2
	.dbline 1797
; 			   	  }
	.dbline 1798
; 			   }
	.dbline 1799
; 			}
	xjmp L435
L1247:
	.dbline 1801
; 		 
; 		 else{
	.dbline 1803
; //		 	 CASCADE_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1804
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1806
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
	.dbline 1807
; 		 	 }
	.dbline 1809
; 		 
; 		 break;
	xjmp L435
L1287:
	.dbline 1812
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1813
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
	brne L1288
X241:
	.dbline 1813
	.dbline 1814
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
	.dbline 1815
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1816
; 		 	}
	xjmp L435
L1288:
	.dbline 1817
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
	brne L1292
X242:
	.dbline 1817
	.dbline 1818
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
	.dbline 1819
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1820
; 		 	}
	xjmp L435
L1292:
	.dbline 1822
; 		 
; 		 else {
	.dbline 1824
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1825
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1827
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
	.dbline 1828
; 		 	 }
	.dbline 1829
; 		 break;
	xjmp L435
L1297:
	.dbline 1831
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1832
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1833
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1835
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
	brne L1298
X243:
	.dbline 1835
	.dbline 1837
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
	.dbline 1839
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
	.dbline 1841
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
	.dbline 1842
; 			}
	xjmp L435
L1298:
	.dbline 1843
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
	brne L1309
X244:
	.dbline 1843
	.dbline 1845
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
	.dbline 1847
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
	.dbline 1849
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
	.dbline 1850
; 			}
	xjmp L435
L1309:
	.dbline 1852
; 		 
; 		 else {
	.dbline 1854
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1855
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1857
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
	.dbline 1858
; 		 	 }
	.dbline 1859
; 		 break;
	xjmp L435
L1321:
	.dbline 1861
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1862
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
	brne L1322
X245:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1322
X246:
	.dbline 1862
	.dbline 1863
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
	.dbline 1864
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1865
; 		 	}
	xjmp L435
L1322:
	.dbline 1866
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
	brne L1328
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1328
X248:
	.dbline 1866
	.dbline 1867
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
	.dbline 1868
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1869
; 		 	}
	xjmp L435
L1328:
	.dbline 1870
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
	brne L1334
X249:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1334
X250:
	.dbline 1870
	.dbline 1871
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
	.dbline 1872
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1873
; 		 	}
	xjmp L435
L1334:
	.dbline 1874
; 		 else{
	.dbline 1876
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1877
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1879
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
	.dbline 1880
; 		 	 }
	.dbline 1881
; 		 break;
	xjmp L435
L1341:
	.dbline 1883
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1884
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
	brne L1342
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L1342
X252:
	.dbline 1884
	.dbline 1885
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
	.dbline 1886
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1887
; 		 	}
	xjmp L435
L1342:
	.dbline 1888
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
	brne L1348
X253:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1348
X254:
	.dbline 1888
	.dbline 1889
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
	.dbline 1890
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1891
; 		 	}
	xjmp L435
L1348:
	.dbline 1892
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
	breq X357
	xjmp L1354
X357:
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X358
	xjmp L1354
X358:
X256:
	.dbline 1892
	.dbline 1893
; 		 	if (dashboard_enabled == YES){
	lds R24,_dashboard_enabled
	cpi R24,1
	brne L1360
X257:
	.dbline 1893
	.dbline 1894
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
	.dbline 1895
; 			   }
	xjmp L1361
L1360:
	.dbline 1896
; 			else{
	.dbline 1897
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
	.dbline 1898
; 				}
L1361:
	.dbline 1899
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1900
; 		 	}
	xjmp L435
L1354:
	.dbline 1901
; 		 else {
	.dbline 1903
; //		 	  CASCADE_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1904
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1906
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
	.dbline 1907
; 		 	 }
	.dbline 1908
; 		 break;
	xjmp L435
L1363:
	.dbline 1910
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1911
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1912
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1914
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
	.dbline 1915
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1916
; 		 break;
	xjmp L435
L1365:
	.dbline 1918
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1924
; 		 //length = 1;
; 		 //frame_count = 0;  // reset count
; 		 // return code
; 		 //MOb_buffer[MOB_buffer_free].buffer[0] = CANRESP_UNSUPPORTED;
; 		 
; 		 if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1366
X258:
	.dbline 1924
	.dbline 1925
; 			MESSAGE_CREATOR_SNMP_BASE_RESPONSE();
	xcall _MESSAGE_CREATOR_SNMP_BASE_RESPONSE
	.dbline 1926
; 			create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1927
; 			}
L1366:
	.dbline 1929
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
	.dbline 1930
; 		 mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1932
; 			  
; 		 if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X359
	xjmp L435
X359:
X259:
	.dbline 1933
; 			create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1934
; 		 break;
	xjmp L435
L1370:
	.dbline 1936
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1937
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
	breq X360
	xjmp L1371
X360:
X260:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X361
	xjmp L1371
X361:
X261:
	.dbline 1937
	.dbline 1938
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1377
X262:
	.dbline 1938
	.dbline 1939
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
	.dbline 1940
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1941
; 			   }
L1377:
	.dbline 1943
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
	.dbline 1944
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1946
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X362
	xjmp L435
X362:
X263:
	.dbline 1947
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1948
; 		    }
	xjmp L435
L1371:
	.dbline 1951
; 		 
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
	breq X363
	xjmp L1385
X363:
X264:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X364
	xjmp L1385
X364:
X265:
	.dbline 1951
	.dbline 1952
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1391
X266:
	.dbline 1952
	.dbline 1953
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
	.dbline 1954
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1955
; 			   }
L1391:
	.dbline 1957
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
	.dbline 1958
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1960
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X365
	xjmp L435
X365:
X267:
	.dbline 1961
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1962
; 		    }
	xjmp L435
L1385:
	.dbline 1965
; #endif
; 		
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
	breq X366
	xjmp L1399
X366:
X268:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X367
	xjmp L1399
X367:
X269:
	.dbline 1965
	.dbline 1966
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1405
X270:
	.dbline 1966
	.dbline 1967
; 			   MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE
	.dbline 1968
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1969
; 			   }
L1405:
	.dbline 1971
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
	.dbline 1972
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1974
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X368
	xjmp L435
X368:
X271:
	.dbline 1975
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1976
; 		    }
	xjmp L435
L1399:
	.dbline 1977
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
	breq X369
	xjmp L1413
X369:
X272:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X370
	xjmp L1413
X370:
X273:
	.dbline 1977
	.dbline 1978
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1419
X274:
	.dbline 1978
	.dbline 1979
; 			   MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE
	.dbline 1980
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1981
; 			   }
L1419:
	.dbline 1983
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
	.dbline 1984
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1986
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X371
	xjmp L435
X371:
X275:
	.dbline 1987
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 1988
; 		    }
	xjmp L435
L1413:
	.dbline 1989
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
	breq X372
	xjmp L1427
X372:
X276:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X373
	xjmp L1427
X373:
X277:
	.dbline 1989
	.dbline 1990
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1433
X278:
	.dbline 1990
	.dbline 1991
; 			   MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE
	.dbline 1992
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 1993
; 			   }
L1433:
	.dbline 1995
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
	.dbline 1996
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1998
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X374
	xjmp L435
X374:
X279:
	.dbline 1999
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2000
; 		    }
	xjmp L435
L1427:
	.dbline 2001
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
	breq X375
	xjmp L1441
X375:
X280:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X376
	xjmp L1441
X376:
X281:
	.dbline 2001
	.dbline 2002
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1447
X282:
	.dbline 2002
	.dbline 2003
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
	.dbline 2004
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2005
; 			   }
L1447:
	.dbline 2007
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
	.dbline 2008
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2010
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X377
	xjmp L435
X377:
X283:
	.dbline 2011
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2012
; 		    }
	xjmp L435
L1441:
	.dbline 2013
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
	breq X378
	xjmp L1455
X378:
X284:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X379
	xjmp L1455
X379:
X285:
	.dbline 2013
	.dbline 2014
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1461
X286:
	.dbline 2014
	.dbline 2015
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
	.dbline 2016
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2017
; 			   }
L1461:
	.dbline 2019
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
	.dbline 2020
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2022
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X380
	xjmp L435
X380:
X287:
	.dbline 2023
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2024
; 		    }
	xjmp L435
L1455:
	.dbline 2025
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
	breq X381
	xjmp L1469
X381:
X288:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X382
	xjmp L1469
X382:
X289:
	.dbline 2025
	.dbline 2026
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1475
X290:
	.dbline 2026
	.dbline 2027
; 			   MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE
	.dbline 2028
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2029
; 			   }
L1475:
	.dbline 2031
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
	.dbline 2032
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2034
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X383
	xjmp L435
X383:
X291:
	.dbline 2035
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2036
; 		    }
	xjmp L435
L1469:
	.dbline 2037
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
	breq X384
	xjmp L1483
X384:
X292:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X385
	xjmp L1483
X385:
X293:
	.dbline 2037
	.dbline 2038
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1489
X294:
	.dbline 2038
	.dbline 2039
; 			   MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE
	.dbline 2040
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2041
; 			   }
L1489:
	.dbline 2043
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
	.dbline 2044
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2046
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X386
	xjmp L435
X386:
X295:
	.dbline 2047
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2048
; 		    }
	xjmp L435
L1483:
	.dbline 2049
; 		 else{
	.dbline 2050
; 		    length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2051
; 		 	frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2053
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
	.dbline 2054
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
	.dbline 2055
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
	.dbline 2057
; 			
; 			}
	.dbline 2058
; 		 break;
	xjmp L435
L1506:
	.dbline 2060
; 	 case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2061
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
	breq X387
	xjmp L1507
X387:
X296:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X388
	xjmp L1507
X388:
X297:
	.dbline 2061
	.dbline 2062
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1513
X298:
	.dbline 2062
	.dbline 2063
; 			   MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE
	.dbline 2064
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2065
; 			   }
L1513:
	.dbline 2067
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
	.dbline 2068
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2070
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X389
	xjmp L435
X389:
X299:
	.dbline 2071
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2072
; 		    }
	xjmp L435
L1507:
	.dbline 2073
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
	breq X390
	xjmp L1521
X390:
X300:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X391
	xjmp L1521
X391:
X301:
	.dbline 2073
	.dbline 2074
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L1527
X302:
	.dbline 2074
	.dbline 2075
; 			   MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE(MOb_buffer[MOB_index].buffer[1], MOb_buffer[MOB_index].buffer[2]);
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
	xcall _MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE
	.dbline 2076
; 			   create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 2077
; 			   }
L1527:
	.dbline 2079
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
	.dbline 2080
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2082
; 			  
; 		 	if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X392
	xjmp L435
X392:
X303:
	.dbline 2083
; 			   create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 2084
; 		    }
	xjmp L435
L1521:
	.dbline 2085
; 		 else{
	.dbline 2086
; 		 	length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2087
; 		 	frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2089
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
	.dbline 2090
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
	.dbline 2091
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
	.dbline 2092
; 			}
	.dbline 2093
; 		 break;
	xjmp L435
L434:
	.dbline 2097
; 
; 	default:
; //	 	CASCADE_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2098
;   	    frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2100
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
	.dbline 2101
; 		message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2102
; 		}
L435:
	.dbline -2
L433:
	.dbline 0 ; func end
	adiw R28,9
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
	.dbend
	.dbfunc e SAVE_INFORMATION_EEPROM _SAVE_INFORMATION_EEPROM fV
	.even
_SAVE_INFORMATION_EEPROM::
	.dbline -1
	.dbline 2106
; }
; /****************************************************************************/
; void SAVE_INFORMATION_EEPROM(void)
; {
	.dbline 2108
; 	
;  SAVE_DATA(10, 0xAA);
	ldi R18,170
	ldi R16,10
	xcall _SAVE_DATA
	.dbline 2110
;  
;  WDR();
	wdr
	.dbline 2112
;  
;  SAVE_DATA(11, mode);    
	lds R18,_mode
	ldi R16,11
	xcall _SAVE_DATA
	.dbline 2114
; 
;  WDR();
	wdr
	.dbline 2116
;  
;  SAVE_DATA(13, downmix_type);    
	lds R18,_downmix_type
	ldi R16,13
	xcall _SAVE_DATA
	.dbline 2118
;  
;  WDR();
	wdr
	.dbline 2120
;  
;  SAVE_DATA(14, dialnorm_enable); 
	lds R18,_dialnorm_enable
	ldi R16,14
	xcall _SAVE_DATA
	.dbline 2122
;  
;  WDR();
	wdr
	.dbline 2124
;  
;  SAVE_DATA(15, reference_sel); 
	lds R18,_reference_sel
	ldi R16,15
	xcall _SAVE_DATA
	.dbline 2126
;  
;  WDR();
	wdr
	.dbline -2
L1546:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESTORE_INFORMATION_EEPROM _RESTORE_INFORMATION_EEPROM fV
	.even
_RESTORE_INFORMATION_EEPROM::
	st -y,R10
	.dbline -1
	.dbline 2132
;  
;  
;  }
; /*************************************************************************/
; void RESTORE_INFORMATION_EEPROM(void)
; {
	.dbline 2133
;  if (EEPROMread(10) == 0xAA){
	ldi R16,10
	ldi R17,0
	xcall _EEPROMread_extIO
	cpi R16,170
	brne L1548
X393:
	.dbline 2133
	.dbline 2135
;  	
; 	WDR();
	wdr
	.dbline 2136
; 	mode = EEPROMread(11);
	ldi R16,11
	ldi R17,0
	xcall _EEPROMread_extIO
	sts _mode,R16
	.dbline 2137
;  	downmix_type = EEPROMread(13);
	ldi R16,13
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _downmix_type,R10
	.dbline 2138
;  	dialnorm_enable = EEPROMread(14);
	ldi R16,14
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _dialnorm_enable,R10
	.dbline 2139
; 	reference_sel = EEPROMread(15);
	ldi R16,15
	ldi R17,0
	xcall _EEPROMread_extIO
	mov R10,R16
	sts _reference_sel,R10
	.dbline 2140
; 	WDR();
	wdr
	.dbline 2141
; 	}
L1548:
	.dbline -2
L1547:
	.dbline 0 ; func end
	ld R10,y+
	ret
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
	.dbline 2146
; 
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_SNMP_BASE_RESPONSE(void)
; {
	.dbline 2147
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2153
; #ifdef ROSS_VIDEO
;  char *p = "27399.1.1.11";
; #endif
; 
; #ifdef WARD_BECK
;  char *p = "25030.1.1.11";
	ldi R24,<L1551
	ldi R25,>L1551
	movw R10,R24
	.dbline 2158
; #endif
;  
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2160
;  
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2161
;  *(Current_Message + 1) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+1,R24
	xjmp L1554
L1553:
	.dbline 2163
;  
;  while (i < string_length){
	.dbline 2164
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
	.dbline 2165
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2166
; 	   }
L1554:
	.dbline 2163
	cp R22,R20
	cpc R23,R21
	brlt L1553
X394:
	.dbline 2167
;  *(Current_Message + 2 + string_length) = NULL;
	ldi R24,<_Current_Message+2
	ldi R25,>_Current_Message+2
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2169
;  
;  Current_Message_Parameter.length = *(Current_Message + 1) + 2;
	lds R24,_Current_Message+1
	clr R25
	adiw R24,2
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2170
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
L1550:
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
	.dbline 2175
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_22_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2176
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2178
; // char *p = "0.1";
;  char *p = "1.4.1.2";
	ldi R24,<L1561
	ldi R25,>L1561
	movw R10,R24
	.dbline 2181
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2182
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2183
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2184
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2185
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1566
L1565:
	.dbline 2187
;  
;  while (i < string_length){
	.dbline 2188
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
	.dbline 2189
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2190
; 	   }
L1566:
	.dbline 2187
	cp R22,R20
	cpc R23,R21
	brlt L1565
X395:
	.dbline 2191
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2193
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2194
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
L1560:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2199
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2200
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2202
; // char *p = "0.1";
;  char *p = "1.4.1.1";
	ldi R24,<L1573
	ldi R25,>L1573
	movw R10,R24
	.dbline 2205
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2206
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2207
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2208
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2209
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1578
L1577:
	.dbline 2211
;  
;  while (i < string_length){
	.dbline 2212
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
	.dbline 2213
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2214
; 	   }
L1578:
	.dbline 2211
	cp R22,R20
	cpc R23,R21
	brlt L1577
X396:
	.dbline 2215
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2217
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2218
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
L1572:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2223
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2224
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2226
; // char *p = "0.1";
;  char *p = "1.4.1.3";
	ldi R24,<L1585
	ldi R25,>L1585
	movw R10,R24
	.dbline 2229
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2230
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2231
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2232
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2233
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1590
L1589:
	.dbline 2235
;  
;  while (i < string_length){
	.dbline 2236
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
	.dbline 2237
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2238
; 	   }
L1590:
	.dbline 2235
	cp R22,R20
	cpc R23,R21
	brlt L1589
X397:
	.dbline 2239
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2241
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2242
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
L1584:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2247
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2248
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2250
; // char *p = "0.1";
;  char *p = "1.4.1.4";
	ldi R24,<L1597
	ldi R25,>L1597
	movw R10,R24
	.dbline 2253
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2254
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2255
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2256
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2257
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1602
L1601:
	.dbline 2259
;  
;  while (i < string_length){
	.dbline 2260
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
	.dbline 2261
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2262
; 	   }
L1602:
	.dbline 2259
	cp R22,R20
	cpc R23,R21
	brlt L1601
X398:
	.dbline 2263
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2265
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2266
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
L1596:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE _MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2271
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_24_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2272
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2273
;  char *p = "0.1";
	ldi R24,<L1609
	ldi R25,>L1609
	movw R10,R24
	.dbline 2277
; // char *p = "1.4.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2278
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2279
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2280
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2281
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1614
L1613:
	.dbline 2283
;  
;  while (i < string_length){
	.dbline 2284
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
	.dbline 2285
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2286
; 	   }
L1614:
	.dbline 2283
	cp R22,R20
	cpc R23,R21
	brlt L1613
X399:
	.dbline 2287
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2289
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2290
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
L1608:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE _MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2295
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_2B_SNMP_TRAP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2296
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2297
;  char *p = "0.2";
	ldi R24,<L1621
	ldi R25,>L1621
	movw R10,R24
	.dbline 2301
; // char *p = "1.4.1.1";
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2302
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2303
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2304
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2305
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1626
L1625:
	.dbline 2307
;  
;  while (i < string_length){
	.dbline 2308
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
	.dbline 2309
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2310
; 	   }
L1626:
	.dbline 2307
	cp R22,R20
	cpc R23,R21
	brlt L1625
X400:
	.dbline 2311
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2313
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2314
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
L1620:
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
	.dbline 2319
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_14_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2320
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2321
;  char *p = "1.2.1.8";
	ldi R24,<L1633
	ldi R25,>L1633
	movw R10,R24
	.dbline 2324
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2325
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2326
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2327
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2328
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1638
L1637:
	.dbline 2330
;  
;  while (i < string_length){
	.dbline 2331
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
	.dbline 2332
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2333
; 	   }
L1638:
	.dbline 2330
	cp R22,R20
	cpc R23,R21
	brlt L1637
X401:
	.dbline 2334
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2336
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2337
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
L1632:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2342
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_3D_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2343
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2344
;  char *p = "1.3.1.3";
	ldi R24,<L1645
	ldi R25,>L1645
	movw R10,R24
	.dbline 2347
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2348
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2349
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2350
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2351
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1650
L1649:
	.dbline 2353
;  
;  while (i < string_length){
	.dbline 2354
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
	.dbline 2355
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2356
; 	   }
L1650:
	.dbline 2353
	cp R22,R20
	cpc R23,R21
	brlt L1649
X402:
	.dbline 2357
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2359
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2360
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
L1644:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF0FC
	.dbsym r p 10 pc
	.dbsym r string_length 20 I
	.dbsym r i 22 I
	.dbsym r openGearOID_LSB 12 c
	.dbsym r openGearOID_MSB 14 c
	.dbend
	.dbfunc e MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE _MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE fV
;              p -> R10,R11
;  string_length -> R20,R21
;              i -> R22,R23
; openGearOID_LSB -> R12
; openGearOID_MSB -> R14
	.even
_MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE::
	xcall push_xgsetF0FC
	mov R12,R18
	mov R14,R16
	sbiw R28,2
	.dbline -1
	.dbline 2365
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_3E_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2366
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2367
;  char *p = "1.3.1.4";
	ldi R24,<L1657
	ldi R25,>L1657
	movw R10,R24
	.dbline 2370
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2371
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2372
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2373
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2374
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1662
L1661:
	.dbline 2376
;  
;  while (i < string_length){
	.dbline 2377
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
	.dbline 2378
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2379
; 	   }
L1662:
	.dbline 2376
	cp R22,R20
	cpc R23,R21
	brlt L1661
X403:
	.dbline 2380
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2382
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2383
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
L1656:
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
	.dbline 2434
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_23_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "1.4.1.3";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************
; void MESSAGE_CREATOR_PARAMETER_2B_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
;  int string_length, i = 0;
;  char *p = "1.4.1.4";
;  
;  
;  *(Current_Message + 0) = 0x00;
;  *(Current_Message + 1) = openGearOID_MSB;
;  *(Current_Message + 2) = openGearOID_LSB;
;  string_length = strlen(p);
;  *(Current_Message + 3) = string_length + 1;
;  
;  while (i < string_length){
;  	   *(Current_Message + 4 + i) = *(p+i);
; 	   i++;
; 	   }
;  *(Current_Message + 4 + string_length) = NULL;
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
;  Current_Message_Parameter.CRC = getMessageCrc1(Current_Message, Current_Message_Parameter.length, 0);
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_31_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2435
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2436
;  char *p = "1.3.1.3";
	ldi R24,<L1645
	ldi R25,>L1645
	movw R10,R24
	.dbline 2439
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2440
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2441
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2442
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2443
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1673
L1672:
	.dbline 2445
;  
;  while (i < string_length){
	.dbline 2446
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
	.dbline 2447
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2448
; 	   }
L1673:
	.dbline 2445
	cp R22,R20
	cpc R23,R21
	brlt L1672
X404:
	.dbline 2449
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2451
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2452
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
L1668:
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
	.dbline 2457
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_32_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2458
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2459
;  char *p = "1.3.1.1";
	ldi R24,<L1680
	ldi R25,>L1680
	movw R10,R24
	.dbline 2462
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2463
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2464
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2465
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2466
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1685
L1684:
	.dbline 2468
;  
;  while (i < string_length){
	.dbline 2469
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
	.dbline 2470
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2471
; 	   }
L1685:
	.dbline 2468
	cp R22,R20
	cpc R23,R21
	brlt L1684
X405:
	.dbline 2472
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2474
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2475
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
L1679:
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
	.dbline 2480
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_PARAMETER_33_SNMP_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2481
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2482
;  char *p = "1.3.1.2";
	ldi R24,<L1692
	ldi R25,>L1692
	movw R10,R24
	.dbline 2485
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2486
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2487
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2488
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2489
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1697
L1696:
	.dbline 2491
;  
;  while (i < string_length){
	.dbline 2492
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
	.dbline 2493
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2494
; 	   }
L1697:
	.dbline 2491
	cp R22,R20
	cpc R23,R21
	brlt L1696
X406:
	.dbline 2495
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2497
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2498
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
L1691:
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
	.dbline 2503
;  
; }
; /*****************************************************************************/
; void MESSAGE_CREATOR_SNMP_OID_RESPONSE(unsigned char openGearOID_MSB, unsigned char openGearOID_LSB)
; {
	.dbline 2504
;  int string_length, i = 0;
	clr R22
	clr R23
	.dbline 2505
;  char *p = "1.1";
	ldi R24,<L1704
	ldi R25,>L1704
	movw R10,R24
	.dbline 2508
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 2509
;  *(Current_Message + 1) = openGearOID_MSB;
	sts _Current_Message+1,R14
	.dbline 2510
;  *(Current_Message + 2) = openGearOID_LSB;
	sts _Current_Message+2,R12
	.dbline 2511
;  string_length = strlen(p);
	movw R16,R24
	xcall _strlen
	movw R20,R16
	.dbline 2512
;  *(Current_Message + 3) = string_length + 1;
	movw R24,R20
	adiw R24,1
	sts _Current_Message+3,R24
	xjmp L1709
L1708:
	.dbline 2514
;  
;  while (i < string_length){
	.dbline 2515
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
	.dbline 2516
; 	   i++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 2517
; 	   }
L1709:
	.dbline 2514
	cp R22,R20
	cpc R23,R21
	brlt L1708
X407:
	.dbline 2518
;  *(Current_Message + 4 + string_length) = NULL;
	ldi R24,<_Current_Message+4
	ldi R25,>_Current_Message+4
	movw R30,R20
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 2520
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) + 4;
	lds R24,_Current_Message+3
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 2521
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
L1703:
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
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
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
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1704:
	.blkb 4
	.area idata
	.byte 49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1692:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1680:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1657:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,52,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1645:
	.blkb 8
	.area idata
	.byte 49,46,51,46,49,46,51,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1633:
	.blkb 8
	.area idata
	.byte 49,46,50,46,49,46,56,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1621:
	.blkb 4
	.area idata
	.byte 48,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1609:
	.blkb 4
	.area idata
	.byte 48,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1597:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,52,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1585:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,51,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1573:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1561:
	.blkb 8
	.area idata
	.byte 49,46,52,46,49,46,50,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
L1551:
	.blkb 13
	.area idata
	.byte 50,53,48,51,48,46,49,46,49,46,49,49,0
	.area data(ram, con, rel)
	.dbfile C:\Ward-Beck\Products\OPENGE~1\D62XX\D6207A\Software\atmel\v102s\Dashboard.c
;  
; }
; 		
