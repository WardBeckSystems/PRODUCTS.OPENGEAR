	.module Dashboard.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
_create_message::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e create_message _create_message c
_restore_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e restore_start _restore_start c
_restart_sent::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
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
	.byte 0,1
	.byte 4,0
	.dbsym e Menu2OID_Message _Menu2OID_Message A[6:6]kc
_Menu1OID_Message::
	.byte 0,0
	.byte 1,3
	.byte 2,1
	.byte 2,4
	.byte 2,2
	.dbsym e Menu1OID_Message _Menu1OID_Message A[10:10]kc
_Menu0OID_Message::
	.byte 0,0
	.byte 0,6
	.byte 1,5
	.byte 1,6
	.byte 1,2
	.byte 1,7
	.byte 1,11
	.byte 1,4
	.dbsym e Menu0OID_Message _Menu0OID_Message A[16:16]kc
_MenuName2_Message::
	.byte 0,0
	.byte 2,17
	.byte 'V,'o
	.byte 'i,'c
	.byte 'e,'o
	.byte 'v,'e
	.byte 'r,32
	.byte 'S,'t
	.byte 'a,'t
	.byte 'u,'s
	.byte 0
	.dbsym e MenuName2_Message _MenuName2_Message A[21:21]kc
_MenuName3_Message::
	.byte 0,1
	.byte 1,19
	.byte 'V,'o
	.byte 'i,'c
	.byte 'e,'o
	.byte 'v,'e
	.byte 'r,32
	.byte 'S,'e
	.byte 't,'t
	.byte 'i,'n
	.byte 'g,'s
	.byte 0
	.dbsym e MenuName3_Message _MenuName3_Message A[23:23]kc
_Menu3OID_Message::
	.byte 0,0
	.byte 2,3
	.byte 2,7
	.byte 2,9
	.dbsym e Menu3OID_Message _Menu3OID_Message A[8:8]kc
_Menu4OID_Message::
	.byte 0,1
	.byte 1,3
	.byte 3,3
	.byte 3,6
	.byte 3,7
	.dbsym e Menu4OID_Message _Menu4OID_Message A[10:10]kc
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
	.byte 4,0
	.byte 2,1
	.byte 2,2
	.byte 2,4
	.byte 1,5
	.byte 1,6
	.byte 1,2
	.byte 1,11
	.byte 1,4
	.byte 1,7
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[24:24]kc
_ParamProductName_Message::
	.byte 0,1
	.byte 5,2
	.byte 45,0
	.dbsym e ParamProductName_Message _ParamProductName_Message A[6:6]kc
_ParamName_Message::
	.byte 0,1
	.byte 6,42
	.byte 'M,'D
	.byte 45,'S
	.byte 'D,'I
	.byte 32,'R
	.byte 'e,45
	.byte 'C,'l
	.byte 'o,'c
	.byte 'k,'i
	.byte 'n,'g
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
	.dbsym e ParamName_Message _ParamName_Message A[46:46]kc
_ParamManuName_Message::
	.byte 0,1
	.byte 2,2
	.byte 45,0
	.dbsym e ParamManuName_Message _ParamManuName_Message A[6:6]kc
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 7,6
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'I,'s
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 's,46
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e ParamBoardRev_Message _ParamBoardRev_Message A[10:10]c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,2
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 45,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e ParamSoftwareRev_Message _ParamSoftwareRev_Message A[6:6]c
	.area lit(rom, con, rel)
_ParamWebsite_Message::
	.byte 0,1
	.byte 4,2
	.byte 45,0
	.dbsym e ParamWebsite_Message _ParamWebsite_Message A[6:6]kc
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
	.byte 6,14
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
	.byte 0,7
	.byte 13,'M
	.byte 'a,'n
	.byte 'u,'f
	.byte 'a,'c
	.byte 't,'u
	.byte 'r,'e
	.byte 'r,0
	.byte 0,0
	.dbsym e ParameterManu_Message _ParameterManu_Message A[26:26]kc
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
_ParameterBoard_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 7,20
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 10,'B
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'o,'a
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 32,'R
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,'v
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e ParameterBoard_Message _ParameterBoard_Message A[23:23]c
_ParameterSoftware_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 11,22
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 13,'S
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'o,'f
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 't,'w
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'a,'r
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'e,32
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'R,'e
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 'v,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]c
	.area lit(rom, con, rel)
_Parameter24_Message::
	.byte 0,2
	.byte 4,44
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 10,'S
	.byte 'D,'I
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,2
	.byte 25,3
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 3,'S
	.byte 'D,0
	.byte 0,2
	.byte 3,'H
	.byte 'D,0
	.dbsym e Parameter24_Message _Parameter24_Message A[48:48]kc
_Parameter22_Message::
	.byte 0,2
	.byte 2,'E
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 12,'S
	.byte 'a,'m
	.byte 'p,'l
	.byte 'e,32
	.byte 'R,'a
	.byte 't,'e
	.byte 0,2
	.byte 49,4
	.byte 0,0
	.byte 9,'U
	.byte 'n,'l
	.byte 'o,'c
	.byte 'k,'e
	.byte 'd,0
	.byte 0,1
	.byte 9,50
	.byte 55,48
	.byte 32,'M
	.byte 'b,'p
	.byte 's,0
	.byte 0,2
	.byte 9,49
	.byte 46,53
	.byte 32,'G
	.byte 'b,'p
	.byte 's,0
	.byte 0,3
	.byte 9,51
	.byte 46,48
	.byte 32,'G
	.byte 'b,'p
	.byte 's,0
	.dbsym e Parameter22_Message _Parameter22_Message A[74:74]kc
_Parameter21_Message::
	.byte 0,2
	.byte 1,44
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
	.byte 23,2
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
	.dbsym e Parameter21_Message _Parameter21_Message A[48:48]kc
_Parameter23_Message::
	.byte 0,2
	.byte 3,92
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 20,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'A,'E
	.byte 'S,50
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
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
	.dbsym e Parameter23_Message _Parameter23_Message A[98:98]kc
_Parameter25_Message::
	.byte 0,2
	.byte 5,'V
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'E
	.byte 'm,'b
	.byte 'e,'d
	.byte 'd,'e
	.byte 'd,32
	.byte 'A,'E
	.byte 'S,52
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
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
	.dbsym e Parameter25_Message _Parameter25_Message A[98:98]kc
_Parameter26_Message::
	.byte 0,2
	.byte 6,47
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 24,'D
	.byte 'o,'l
	.byte 'b,'y
	.byte 32,'D
	.byte 'e,'c
	.byte 'o,'d
	.byte 'e,'r
	.byte 32,'I
	.byte 'n,'s
	.byte 't,'a
	.byte 'l,'l
	.byte 'e,'d
	.byte 0,2
	.byte 14,2
	.byte 0,0
	.byte 3,'N
	.byte 'o,0
	.byte 0,1
	.byte 4,'Y
	.byte 'e,'s
	.byte 0
	.dbsym e Parameter26_Message _Parameter26_Message A[51:51]kc
_Parameter2A_Message::
	.byte 0,2
	.byte 10,64
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 22,'V
	.byte 'o,'i
	.byte 'c,'e
	.byte 'o,'v
	.byte 'e,'r
	.byte 32,'A
	.byte 'u,'d
	.byte 'i,'o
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
	.dbsym e Parameter2A_Message _Parameter2A_Message A[58:58]kc
_Parameter27_Message::
	.byte 0,2
	.byte 7,60
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 17,'V
	.byte 'o,'i
	.byte 'c,'e
	.byte 'o,'v
	.byte 'e,'r
	.byte 32,'S
	.byte 't,'a
	.byte 't,'u
	.byte 's,0
	.byte 2,35
	.byte 3,0
	.byte 0,9
	.byte 'I,'n
	.byte 'a,'c
	.byte 't,'i
	.byte 'v,'e
	.byte 0,0
	.byte 1,7
	.byte 'A,'c
	.byte 't,'i
	.byte 'v,'e
	.byte 0,0
	.byte 2,9
	.byte 'O,'v
	.byte 'e,'r
	.byte 'r,'i
	.byte 'd,'e
	.byte 0
	.dbsym e Parameter27_Message _Parameter27_Message A[65:65]kc
_Parameter28_Message::
	.byte 0,2
	.byte 8,32
	.byte 0,2
	.byte 2,0
	.byte 0,7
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
	.dbsym e Parameter28_Message _Parameter28_Message A[46:46]kc
_Parameter29_Message::
	.byte 0,2
	.byte 9,39
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 16,'P
	.byte 'g,'m
	.byte 32,'A
	.byte 't,'t
	.byte 'e,'n
	.byte 'u,'a
	.byte 't,'i
	.byte 'o,'n
	.byte 0,2
	.byte 14,2
	.byte 0,0
	.byte 3,'N
	.byte 'o,0
	.byte 0,1
	.byte 4,'Y
	.byte 'e,'s
	.byte 0
	.dbsym e Parameter29_Message _Parameter29_Message A[43:43]kc
_Parameter31_Message::
	.byte 0,3
	.byte 1,36
	.byte 1,2
	.byte 2,1
	.byte 0,7
	.byte 21,'P
	.byte 'g,'m
	.byte 32,'D
	.byte 'i,'m
	.byte 32,'L
	.byte 'e,'v
	.byte 'e,'l
	.byte 32,40
	.byte 45,32
	.byte 'd,'B
	.byte 41,0
	.byte 1,6
	.byte 0,0
	.byte 0,40
	.byte 0,1
	.dbsym e Parameter31_Message _Parameter31_Message A[40:40]kc
_Parameter32_Message::
	.byte 0,3
	.byte 2,49
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 19,49
	.byte 's,'t
	.byte 32,'G
	.byte 'r,'o
	.byte 'u,'p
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
	.dbsym e Parameter32_Message _Parameter32_Message A[53:53]kc
_Parcameter33_Message::
	.byte 0,3
	.byte 3,59
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 10,'V
	.byte 'o,'i
	.byte 'c,'e
	.byte 'o,'v
	.byte 'e,'r
	.byte 0,2
	.byte 35,3
	.byte 0,0
	.byte 9,'I
	.byte 'n,'a
	.byte 'c,'t
	.byte 'i,'v
	.byte 'e,0
	.byte 0,1
	.byte 7,'A
	.byte 'c,'t
	.byte 'i,'v
	.byte 'e,0
	.byte 0,2
	.byte 9,'O
	.byte 'v,'e
	.byte 'r,'r
	.byte 'i,'d
	.byte 'e,0
	.dbsym e Parcameter33_Message _Parcameter33_Message A[58:58]kc
_Parameter34_Message::
	.byte 0,3
	.byte 4,35
	.byte 1,2
	.byte 2,1
	.byte 0,7
	.byte 20,'P
	.byte 'g,'m
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 32,'T
	.byte 'r,'i
	.byte 'm,32
	.byte 40,'d
	.byte 'B,41
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 40,0
	.byte 1
	.dbsym e Parameter34_Message _Parameter34_Message A[39:39]kc
_Parameter35_Message::
	.byte 0,3
	.byte 5,23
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
	.dbsym e Parameter35_Message _Parameter35_Message A[31:31]kc
_Parameter36_Message::
	.byte 0,3
	.byte 6,'H
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 24,'T
	.byte 'y,'p
	.byte 'e,32
	.byte 'o,'f
	.byte 32,'V
	.byte 'o,'i
	.byte 'c,'e
	.byte 'o,'v
	.byte 'e,'r
	.byte 32,'I
	.byte 'n,'p
	.byte 'u,'t
	.byte 0,2
	.byte 39,4
	.byte 0,0
	.byte 7,'S
	.byte 't,'e
	.byte 'r,'e
	.byte 'o,0
	.byte 0,1
	.byte 5,'M
	.byte 'o,'n
	.byte 'o,0
	.byte 0,2
	.byte 7,'L
	.byte 32,'O
	.byte 'n,'l
	.byte 'y,0
	.byte 0,3
	.byte 7,'R
	.byte 32,'O
	.byte 'n,'l
	.byte 'y,0
	.dbsym e Parameter36_Message _Parameter36_Message A[76:76]kc
_Parameter37_Message::
	.byte 0,3
	.byte 7,53
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 23,'V
	.byte 'o,'i
	.byte 'c,'e
	.byte 'o,'v
	.byte 'e,'r
	.byte 32,'M
	.byte 'i,'x
	.byte 'e,'d
	.byte 32,'t
	.byte 'o,32
	.byte 'P,'g
	.byte 'm,0
	.byte 2,22
	.byte 3,0
	.byte 0,4
	.byte 'L,44
	.byte 'R,0
	.byte 0,1
	.byte 6,'L
	.byte 44,'C
	.byte 44,'R
	.byte 0,0
	.byte 2,2
	.byte 'C,0
	.dbsym e Parameter37_Message _Parameter37_Message A[58:58]kc
_Parameter38_Message::
	.byte 0,3
	.byte 8,32
	.byte 0,2
	.byte 2,1
	.byte 0,7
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
	.dbsym e Parameter38_Message _Parameter38_Message A[46:46]kc
_Parameter39_Message::
	.byte 0,3
	.byte 9,49
	.byte 0,2
	.byte 2,1
	.byte 0,7
	.byte 19,50
	.byte 'n,'d
	.byte 32,'G
	.byte 'r,'o
	.byte 'u,'p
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
	.dbsym e Parameter39_Message _Parameter39_Message A[53:53]kc
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
_ss::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e ss _ss c
_los::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e los _los c
_signal_status_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e signal_status_change _signal_status_change c
_smpte_alarm_enabled::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e smpte_alarm_enabled _smpte_alarm_enabled c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
	.dbfunc e PARAMETER_UPDATE _PARAMETER_UPDATE fV
	.even
_PARAMETER_UPDATE::
	.dbline -1
	.dbline 291
; #include "common.h"
; #include "Ross Video/eeprom.h"
; 
; char Current_Message[260];
; unsigned char create_message = YES;
; MultiFrameMessage Current_Message_Parameter;
; unsigned char restore_start = NO, restart_sent = NO;
; 
; const char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; const char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; const char MenuName0_Message[] = {0x00, 0x0, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; const char Menu2OID_Message[] = {0x00, 0x01, 0x00, 1, 4,0}; 
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 3, 0x02, 0x01, 0x02, 0x04, 0x02, 0x02}; 
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04}; 
; 
; const char MenuName2_Message[] = {0x00, 0x00, 0x02, 17, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuName3_Message[] = {0x00, 0x01, 0x01, 19, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL};
; const char Menu3OID_Message[] = {0x00, 0x00, 0x02, 3, 0x02, 0x07, 0x02, 0x09}; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 3, 0x03, 0x03, 0x03, 0x06, 0x03, 0x07}; 
; 
; const char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; const char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 9, 4, 0, 0x02, 0x01, 0x02, 0x02, 0x02, 0x04,
; 	 					    0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x0B, 0x01, 0x04, 0x01, 0x07}; 
; 
; //char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; //	 					    0x03, 0x03, 0x03, 0x04}; 
; 							
; //Ali-Rem const char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chM, NO6, NO2, NO0, NO3, chA, NULL};
; //Ali-Add Start
; const char ParamProductName_Message[] = 
; {
;    0x00, 
;    0x01, 0x05, 
;    2, 
;    DASH, NULL
; };
; //Ali-Add End
; const char ParamName_Message[] = {0x00, 0x01, 0x06, 42, chM, chD, DASH, chS, chD, chI, SPACE, chR, che, DASH, chC, chl, cho, chc, chk, chi, chn, chg,
; 	 					   SPACE, chD, chi, chs, cht, chr, chi, chb, chu, cht, chi, cho, chn, SPACE, chA, chm, chp, chl, 
; 						   chi, chf, chi, che, chr, NULL};
; /* Ali-Rem Start
; const char ParamManuName_Message[] = {0x00, 0x01, 0x02, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; //Ali-Rem End */
; 
; //Ali-Add Start
; const char ParamManuName_Message[] = 
; {
;    0x00, 
;    0x01, 0x02, 
;    2, 
;    DASH, NULL
; };
; //Ali-Add End
; 							   
; char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
; //Ali-Rem char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; //Ali-Add Start
; char ParamSoftwareRev_Message[] = 
; {
;    0x00, 
;    0x01, 0x0B, 
;    2, 
;    DASH, NULL
; };
; //Ali-Add End
; 
; /* Ali-Rem Start
; const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; //Ali-Rem End */
; 
; //Ali-Add Start
; const char ParamWebsite_Message[] = 
; {
;    0x00, 
;    0x01, 0x04, 
;    2, 
;    DASH, NULL
; };
; //Ali-Add End */							
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
; 							
; // Product ID 
; const char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; 
; // Product Name 
; const char ParameterName_Message[] = {0x00, 0x01, 0x06, 14, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 5, chN, cha, chm, che, NULL, NULL_CONSTRAINT, 0};
; 
; // Manufacturer Name
; const char ParameterManu_Message[] = {0x00, 0x01, 0x02, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
; 							che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Board Revision 
; char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
; 							NULL_CONSTRAINT, 0};
; 
; // Software Revision
; char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; // SDI FORMAT
; const char Parameter24_Message[] = {0x00, 0x02, 0x04, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							CHOICE_CONSTRAINT, 25, 3, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che,
; 							chd, NULL, 0x00, 0x01, 3, chS, chD, NULL, 0x00, 0x02, 3, chH, chD, NULL};
; // SAMPLE RATE
; const char Parameter22_Message[] = {0x00, 0x02, 0x02, 69, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chS, cha, chm, chp, chl, che, SPACE, chR, cha, cht, che, NULL,
; 							CHOICE_CONSTRAINT, 49, 4, 0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 9, NO2, NO7, NO0, SPACE, chM, chb, chp, chs, NULL, 
; 							0x00, 0x02, 9, NO1, DOT, NO5, SPACE, chG, chb, chp, chs, NULL, 
; 							0x00, 0x03, 9, NO3, DOT, NO0, SPACE, chG, chb, chp, chs, NULL};
; 
; // SIGNAL STATUS
; const char Parameter21_Message[] = {0x00, 0x02, 0x01, 44, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 23, 2, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							};
; 	
; // AES2 
; const char Parameter23_Message[] = {0x00, 0x02, 0x03, 92, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 20, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO2, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 							
; // AES4 
; const char Parameter25_Message[] = {0x00, 0x02, 0x05, 86, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chE, chm, chb, che, chd, chd, che, chd, SPACE, chA, chE, chS, NO4, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x03, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x02, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; 
; // DOLBY DECODER INSTALLED
; const char Parameter26_Message[] = {0x00, 0x02, 0x06, 47, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 24, chD, cho, chl, chb, chy, SPACE, chD, che, chc, cho, chd, che, chr,
; 							SPACE, chI, chn, chs, cht, cha, chl, chl, che, chd, NULL, CHOICE_CONSTRAINT, 14, 2, 
; 							0x00, 0x00, 3, chN, cho, NULL, 
; 							0x00, 0x01, 4, chY, che, chs, NULL};
; // VOICEOVER 
; const char Parameter2A_Message[] = {0x00, 0x02, 0x0A, 64, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 22, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, chA, chu, chd, chi, cho, SPACE, chI, chn, chp, chu, cht, NULL, 
; 							CHOICE_CONSTRAINT, 23, 2, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 7, chL, cho, chc, chk, che, chd, NULL};
; 
; // VOICEOVER ACTIVE
; const char Parameter27_Message[] = {0x00, 0x02, 0x07, 60, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, 
; 							chS, cht, cha, cht, chu, chs, NULL, CHOICE_CONSTRAINT, 35, 3, 
; 							0x00, 0x00, 9, chI, chn, cha, chc, cht, chi, chv, che, NULL, 
; 							0x00, 0x01, 7, chA, chc, cht, chi, chv, che, NULL,
; 							0x00, 0x02, 9, chO, chv, che, chr, chr, chi, chd, che, NULL
; 							};
; 							
; // VOICEOVER OVERRIDE
; const char Parameter28_Message[] = {0x00, 0x02, 0x08, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, CHOICE_CONSTRAINT, 24, 2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; // CURRENT DIM LEVEL
; const char Parameter29_Message[] = {0x00, 0x02, 0x09, 39, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 16, chP, chg, chm, SPACE, chA, cht, cht, che, chn, chu, cha, cht, chi, cho, chn, NULL, CHOICE_CONSTRAINT, 14, 2, 
; 							0x00, 0x00, 3, chN, cho, NULL, 
; 							0x00, 0x01, 4, chY, che, chs, NULL};
; // CHANGE DIM LEVEL 
; const char Parameter31_Message[] = {0x00, 0x03, 0x01, 36, 0x01, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 
; 							21, chP, chg, chm, SPACE, chD, chi, chm, SPACE, chL, che, chv, che, chl, SPACE, OPEN_BRACKET, DASH, SPACE, chd, chB, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0x00, 0, 0x00, 40, 0x00, 1};
; 
; // 1ST GROUP SELECTOR
; const char Parameter32_Message[] = {0x00, 0x03, 0x02, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 19, NO1, chs, cht, SPACE, chG, chr, cho, chu, chp, SPACE, chS, che, chl, che, 
; 							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 
; 							0x00, 0x00, 2, NO1, NULL, 
; 							0x00, 0x01,	2, NO2, NULL, 
; 							0x00, 0x02, 2, NO3, NULL, 
; 							0x00, 0x03, 2, NO4, NULL};
; 
; /// ACTIVATE VOICE OVER
; const char Parcameter33_Message[] = {0x00, 0x03, 0x03, 59, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 10, chV, cho, chi, chc, che, cho, chv, che, chr, NULL, 
; 							CHOICE_CONSTRAINT, 35, 3, 
; 							0x00, 0x00, 9, chI, chn, cha, chc, cht, chi, chv, che, NULL, 
; 							0x00, 0x01,	7, chA, chc, cht, chi, chv, che, NULL,
; 							0x00, 0x02, 9, chO, chv, che, chr, chr, chi, chd, che, NULL
; 							};
; 
; // CHANGE INPUT TRIM 
; const char Parameter34_Message[] = {0x00, 0x03, 0x04, 35, 0x01, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 
; 							20, chP, chg, chm, SPACE, chI, chn, chp, chu, cht, SPACE, chT, chr, chi, chm, SPACE, OPEN_BRACKET, chd, chB, CLOSED_BRACKET, NULL, 
; 							RANGE_CONSTRAINT, 6,
; 							0x00, 0, 0x00, 40, 0x00, 1};
; 
; // SET AND SAVE 
; const char Parameter35_Message[] = {0x00, 0x03, 0x05, 23, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chS, che, cht, cht, chi, chn, chg, chs,
; 							NULL, CHOICE_CONSTRAINT, 9, 1, 
; 							0x00, 0x00, 5, chS, cha, chv, che, NULL};
; 
; // VOICEOVER INPUT
; const char Parameter36_Message[] = {0x00, 0x03, 0x06, 72, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 24, chT, chy, chp, che, SPACE, cho, chf, SPACE, 
; 							chV, cho, chi, chc, che, cho, chv, che, chr, SPACE, 
; 							chI, chn, chp, chu, cht, NULL, CHOICE_CONSTRAINT, 39, 4, 
; 							0x00, 0x00, 7, chS, cht, che, chr, che, cho, NULL, 
; 							0x00, 0x01,	5, chM, cho, chn, cho, NULL, 
; 							0x00, 0x02, 7, chL, SPACE, chO, chn, chl, chy, NULL, 
; 							0x00, 0x03, 7, chR, SPACE, chO, chn, chl, chy, NULL};
; 
; // VOICEOVER MIXED
; const char Parameter37_Message[] = {0x00, 0x03, 0x07, 53, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chV, cho, chi, chc, che, cho, chv, che, chr, SPACE,
; 							chM, chi, chx, che, chd, SPACE, cht, cho, SPACE, chP, chg, chm, NULL, 
; 							CHOICE_CONSTRAINT, 22, 3, 
; 							0x00, 0x00, 4, chL, COMMA, chR, NULL, 
; 							0x00, 0x01, 6, chL, COMMA, chC, COMMA, chR, NULL, 
; 							0x00, 0x02, 2, chC, NULL};
; 
; // DIALNORM ENABLED
; const char Parameter38_Message[] = {0x00, 0x03, 0x08, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, chD, chi, cha, chl, chn, cho, chr, chm, NULL, CHOICE_CONSTRAINT, 24,	2, 
; 							0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 
; 							0x00, 0x01, 8, chE, chn, cha, chb, chl, che, chd, NULL};
; 
; // 2nd GROUP SELECTOR
; const char Parameter39_Message[] = {0x00, 0x03, 0x09, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO_BOX, 19, NO2, chn, chd, SPACE, chG, chr, cho, chu, chp, SPACE, chS, che, chl, che, 
; 							chc, cht, cho, chr, NULL, CHOICE_CONSTRAINT, 21, 4, 
; 							0x00, 0x00, 2, NO1, NULL, 
; 							0x00, 0x01,	2, NO2, NULL, 
; 							0x00, 0x02, 2, NO3, NULL, 
; 							0x00, 0x03, 2, NO4, NULL};
; 		
; MultiFrameMessage Parameter21, Parameter22, Parameter23, Parameter24;
; MultiFrameMessage Parameter25, Parameter26, Parameter27, Parameter28, Parameter29, Parameter2A;
; MultiFrameMessage Parameter31, Parameter32, Parameter33, Parameter34, Parameter35, Parameter36, Parameter37;
; MultiFrameMessage Parameter39, Parameter38;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, Menu2OID, Menu3OID, Menu4OID, MenuSet, MenuSet1, MenuSet2;
; MultiFrameMessage MenuName, MenuName0, MenuName1, MenuName2, MenuName3;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; MultiFrameMessage ParamName, ParameterName;
; MultiFrameMessage ParamWebsite, ParameterWebsite;
; 
; unsigned char ss = 0, pss;
; unsigned char los = 0;
; unsigned char signal_status_change = NO;
; unsigned char smpte_alarm_enabled = NO;
; 					
; // from CAN.c
; 
; unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; extern unsigned char parameter_tx_complete = NO;
; extern CanBuffer MOb_buffer[NO_MOb_buffers];
; 
; //extern unsigned char MultiFrameMessageTransmission(MultiFrameMessage MessageTemp,
; //		 	  									char *message_buffer, unsigned char frames_transmitted);
; void DATA_SETUP(void);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void CAN_TX_TIMER(void);
; extern void CANTX(unsigned char MOB_identifier);
; void MESSAGE_CREATOR_PARAMETER_40(void);
; void MESSAGE_CREATOR_PARAMETER_24(unsigned char OID1, unsigned char OID2);
; 
; /*****************************************************/
; void PARAMETER_UPDATE(void)
; {
	.dbline 292
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X7
	xjmp L4
X7:
X0:
	.dbline 292
	.dbline 293
;  	if (sdi_format != psdi_format){
	lds R2,_psdi_format
	lds R3,_sdi_format
	cp R3,R2
	breq L6
X1:
	.dbline 293
	.dbline 294
;  	   parameter_refresh = SDI_FORMAT;
	clr R2
	sts _parameter_refresh,R2
	.dbline 295
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 296
; 	   psdi_format = sdi_format;
	mov R2,R3
	sts _psdi_format,R2
	.dbline 297
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 298
; 	   }
	xjmp L7
L6:
	.dbline 299
;  	else if (ss != pss){
	lds R2,_pss
	lds R3,_ss
	cp R3,R2
	breq L8
X2:
	.dbline 299
	.dbline 300
;  	   parameter_refresh = SAMPLE_RATE;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 301
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 302
; 	   pss = ss;
	mov R2,R3
	sts _pss,R2
	.dbline 303
; 	   signal_status_change = YES;
	sts _signal_status_change,R24
	.dbline 304
; 	   }
	xjmp L9
L8:
	.dbline 305
;  	else if (signal_status_change == YES){
	lds R24,_signal_status_change
	cpi R24,1
	brne L10
X3:
	.dbline 305
	.dbline 306
; 	   parameter_refresh = SIGNAL_STATUS;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 307
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 308
; 	   signal_status_change = NO;
	clr R2
	sts _signal_status_change,R2
	.dbline 309
; 	   }
	xjmp L11
L10:
	.dbline 311
; 	 	
; 	else if ((parameter_change == NO) && (parameter_tx_complete == YES)){
	lds R2,_parameter_change
	tst R2
	brne L12
X4:
	lds R24,_parameter_tx_complete
	cpi R24,1
	brne L12
X5:
	.dbline 311
	.dbline 312
; 	   if (parameter_refresh == PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,2
	brne L14
X6:
	.dbline 313
; 	   	  parameter_refresh = PARAMETER_MIN;
	clr R2
	sts _parameter_refresh,R2
	xjmp L15
L14:
	.dbline 315
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L15:
	.dbline 316
; 	   }
L12:
L11:
L9:
L7:
	.dbline 317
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
	.dbline 324
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 329
;    unsigned char temp;
;    
;    //*(ParamBoardRev_Message+8) = board_revision;
;       
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 330
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 331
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
	.dbline 333
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 334
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 335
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
	.dbline 337
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 338
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 339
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
	.dbline 341
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 342
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 343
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
	.dbline 345
;    
;    temp = sizeof(MenuName2_Message);
	ldi R20,21
	.dbline 346
;    MenuName2.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName2+1,R3
	sts _MenuName2,R2
	.dbline 347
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
	.dbline 349
;    
;    temp = sizeof(MenuName3_Message);
	ldi R20,23
	.dbline 350
;    MenuName3.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName3+1,R3
	sts _MenuName3,R2
	.dbline 351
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
	.dbline 353
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 354
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 355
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
	.dbline 357
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,16
	.dbline 358
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 359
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
	.dbline 361
; 
;    temp = sizeof(Menu1OID_Message);
	ldi R20,10
	.dbline 362
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 363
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
	.dbline 365
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,6
	.dbline 366
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 367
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
	.dbline 369
; 
;    temp = sizeof(Menu3OID_Message);
	ldi R20,8
	.dbline 370
;    Menu3OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu3OID+1,R3
	sts _Menu3OID,R2
	.dbline 371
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
	.dbline 373
; 
;    temp = sizeof(Menu4OID_Message);
	ldi R20,10
	.dbline 374
;    Menu4OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu4OID+1,R3
	sts _Menu4OID,R2
	.dbline 375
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
	.dbline 377
;    				
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,24
	.dbline 378
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 379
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
	.dbline 381
;    
;    temp = sizeof(Parameter21_Message);
	ldi R20,48
	.dbline 382
;    Parameter21.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21+1,R3
	sts _Parameter21,R2
	.dbline 383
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
	.dbline 385
;    
;    temp = sizeof(Parameter22_Message);
	ldi R20,74
	.dbline 386
;    Parameter22.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22+1,R3
	sts _Parameter22,R2
	.dbline 387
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
	.dbline 389
;    
;    temp = sizeof(Parameter23_Message);
	ldi R20,98
	.dbline 390
;    Parameter23.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23+1,R3
	sts _Parameter23,R2
	.dbline 391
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
	.dbline 393
;    
;    temp = sizeof(Parameter24_Message);
	ldi R20,48
	.dbline 394
;    Parameter24.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter24+1,R3
	sts _Parameter24,R2
	.dbline 395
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
	.dbline 397
;    
;    temp = sizeof(Parameter25_Message);
	ldi R20,98
	.dbline 398
;    Parameter25.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter25+1,R3
	sts _Parameter25,R2
	.dbline 399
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
	.dbline 401
;    
;    temp = sizeof(Parameter26_Message);
	ldi R20,51
	.dbline 402
;    Parameter26.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter26+1,R3
	sts _Parameter26,R2
	.dbline 403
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
	.dbline 405
;    
;    temp = sizeof(Parameter27_Message);
	ldi R20,65
	.dbline 406
;    Parameter27.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter27+1,R3
	sts _Parameter27,R2
	.dbline 407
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
	.dbline 409
;    
;    temp = sizeof(Parameter28_Message);
	ldi R20,46
	.dbline 410
;    Parameter28.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter28+1,R3
	sts _Parameter28,R2
	.dbline 411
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
	.dbline 413
;   
;    temp = sizeof(Parameter29_Message);
	ldi R20,43
	.dbline 414
;    Parameter29.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter29+1,R3
	sts _Parameter29,R2
	.dbline 415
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
	.dbline 417
;   
;    temp = sizeof(Parameter2A_Message);
	ldi R20,58
	.dbline 418
;    Parameter2A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2A+1,R3
	sts _Parameter2A,R2
	.dbline 419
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
	.dbline 421
;   
;    temp = sizeof(Parameter31_Message);
	ldi R20,40
	.dbline 422
;    Parameter31.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter31+1,R3
	sts _Parameter31,R2
	.dbline 423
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
	.dbline 425
;    
;    temp = sizeof(Parameter32_Message);
	ldi R20,53
	.dbline 426
;    Parameter32.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter32+1,R3
	sts _Parameter32,R2
	.dbline 427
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
	.dbline 433
;    
; /*   temp = sizeof(Parameter33_Message);
;    Parameter33.length = temp;
;    Parameter33.CRC = getMessageCrc(Parameter33_Message, Parameter33.length, 0);
;   */
;    temp = sizeof(Parameter34_Message);
	ldi R20,39
	.dbline 434
;    Parameter34.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter34+1,R3
	sts _Parameter34,R2
	.dbline 435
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
	.dbline 437
;   
;    temp = sizeof(Parameter35_Message);
	ldi R20,31
	.dbline 438
;    Parameter35.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter35+1,R3
	sts _Parameter35,R2
	.dbline 439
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
	.dbline 441
;   
;    temp = sizeof(Parameter36_Message);
	ldi R20,76
	.dbline 442
;    Parameter36.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter36+1,R3
	sts _Parameter36,R2
	.dbline 443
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
	.dbline 445
;   
;    temp = sizeof(Parameter37_Message);
	ldi R20,58
	.dbline 446
;    Parameter37.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter37+1,R3
	sts _Parameter37,R2
	.dbline 447
;    Parameter37.CRC = getMessageCrc(Parameter37_Message, Parameter37.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter37
	lds R19,_Parameter37+1
	ldi R16,<_Parameter37_Message
	ldi R17,>_Parameter37_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter37+2+1,R11
	sts _Parameter37+2,R10
	.dbline 449
;   
;    temp = sizeof(Parameter38_Message);
	ldi R20,46
	.dbline 450
;    Parameter38.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter38+1,R3
	sts _Parameter38,R2
	.dbline 451
;    Parameter38.CRC = getMessageCrc(Parameter38_Message, Parameter38.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter38
	lds R19,_Parameter38+1
	ldi R16,<_Parameter38_Message
	ldi R17,>_Parameter38_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter38+2+1,R11
	sts _Parameter38+2,R10
	.dbline 453
;    
;    WDR();
	wdr
	.dbline 455
;    
;    temp = sizeof(Parameter39_Message);
	ldi R20,53
	.dbline 456
;    Parameter39.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter39+1,R3
	sts _Parameter39,R2
	.dbline 457
;    Parameter39.CRC = getMessageCrc(Parameter39_Message, Parameter39.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter39
	lds R19,_Parameter39+1
	ldi R16,<_Parameter39_Message
	ldi R17,>_Parameter39_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter39+2+1,R11
	sts _Parameter39+2,R10
	.dbline 459
;   
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 460
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 461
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
	.dbline 463
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 464
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 465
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
	.dbline 467
;    
;    WDR();
	wdr
	.dbline 469
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,6
	.dbline 470
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 471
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
	.dbline 473
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 474
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 475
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
	.dbline 477
;    
;    WDR();
	wdr
	.dbline 479
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,46
	.dbline 480
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 481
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
	.dbline 487
; /*   
;    temp = sizeof(ParameterBoard_Message);
;    ParameterBoard.length = temp;
;    ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
; */   
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 488
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 489
;    ParameterSoftware.CRC = getMessageCrc1(ParameterSoftware_Message, ParameterSoftware.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterSoftware
	lds R19,_ParameterSoftware+1
	ldi R16,<_ParameterSoftware_Message
	ldi R17,>_ParameterSoftware_Message
	xcall _getMessageCrc1
	movw R10,R16
	sts _ParameterSoftware+2+1,R11
	sts _ParameterSoftware+2,R10
	.dbline 491
; 
;    temp = sizeof(ParameterManu_Message);
	.dbline 492
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 493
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
	.dbline 495
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,6
	.dbline 496
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 497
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
	.dbline 499
;     
;    temp = sizeof(ParamManuName_Message);
	.dbline 500
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 501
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
	.dbline 507
;    
; /*   temp = sizeof(ParamBoardRev_Message);
;    ParamBoardRev.length = temp;
;    ParamBoardRev.CRC = getMessageCrc(ParamBoardRev_Message, ParamBoardRev.length, 0);
;   */	
;    temp = sizeof(ParamSoftwareRev_Message);
	.dbline 508
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 509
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
L16:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	.dbline -1
	.dbline 514
;    
; }  	   
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 515
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X27
	xjmp L59
X27:
X8:
	.dbline 515
	.dbline 516
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 517
; 	   if ((frame_count == 0) && (restart_sent == NO)){
	lds R2,_frame_count
	tst R2
	breq X28
	xjmp L61
X28:
X9:
	lds R2,_restart_sent
	tst R2
	brne L61
X10:
	.dbline 517
	.dbline 519
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 520
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 521
; 		  restart_sent = YES;
	ldi R24,1
	sts _restart_sent,R24
	.dbline 523
; 		  
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 524
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 525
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
	.dbline 527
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
	.dbline 530
; 		  //start_parameter_dump = YES;
; 			
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 531
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 532
; 	   	  }
	xjmp L60
L61:
	.dbline 533
; 	   else if ((frame_count == 0) && (restore_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X29
	xjmp L64
X29:
X11:
	lds R2,_restore_start
	tst R2
	breq X30
	xjmp L64
X30:
X12:
	.dbline 533
	.dbline 534
;     		COM_ACTIVITY_LED_ON;
	sbi 0x14,0
	.dbline 535
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 537
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 539
; 			
; 			if (parameter_refresh == SDI_FORMAT){ 
	lds R2,_parameter_refresh
	tst R2
	breq X31
	xjmp L66
X31:
X13:
	.dbline 539
	.dbline 540
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 541
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 542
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
	.dbline 544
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
	.dbline 545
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
	.dbline 547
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
	.dbline 549
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L75
X14:
	.dbline 549
	.dbline 550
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
	.dbline 551
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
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
	.dbline 552
; 			   	  }
	xjmp L67
L75:
	.dbline 553
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	brne L81
X15:
	.dbline 553
	.dbline 554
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
	.dbline 555
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // HD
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
	.dbline 556
; 			   	  }
	xjmp L67
L81:
	.dbline 557
; 			   else{
	.dbline 558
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
	.dbline 559
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // NO LOCK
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
	.dbline 560
; 				  }
	.dbline 562
; 			   
; 			   }
	xjmp L67
L66:
	.dbline 564
; 		    
; 			else if (parameter_refresh == SAMPLE_RATE){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X32
	xjmp L91
X32:
X16:
	.dbline 564
	.dbline 565
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 566
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 567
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
	.dbline 569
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
	.dbline 570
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
	.dbline 572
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
	.dbline 574
; 		 	   // value
; 		 	   if ((ss == SR_1G5) && (sdi_format == HD_FORMAT)){
	lds R24,_ss
	cpi R24,5
	brne L100
X17:
	lds R24,_sdi_format
	cpi R24,2
	brne L100
X18:
	.dbline 574
	.dbline 575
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
	.dbline 576
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // YES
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
	.dbline 577
; 			   	  }
	xjmp L92
L100:
	.dbline 578
; 			   else if ((ss == SR_3G0) && (sdi_format == HD_FORMAT)){
	lds R24,_ss
	cpi R24,6
	brne L106
X19:
	lds R24,_sdi_format
	cpi R24,2
	brne L106
X20:
	.dbline 578
	.dbline 579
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
	.dbline 580
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // YES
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
	.dbline 581
; 			   	  }
	xjmp L92
L106:
	.dbline 582
; 			   else if ((ss == SR_270) && (sdi_format == SD_FORMAT)){
	lds R24,_ss
	cpi R24,2
	brne L112
X21:
	lds R24,_sdi_format
	cpi R24,1
	brne L112
X22:
	.dbline 582
	.dbline 583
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
	.dbline 584
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // YES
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
	.dbline 585
; 			   	  }
	xjmp L92
L112:
	.dbline 586
; 			   else{
	.dbline 587
; 			      ss = 0;
	clr R2
	sts _ss,R2
	.dbline 588
; 				  MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
	lds R2,_MOB_buffer_free
	ldi R24,15
	mul R24,R2
	movw R30,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 589
; 			   	  MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 590
; 			   	  }
	.dbline 591
; 			   }
	xjmp L92
L91:
	.dbline 593
; 		    
; 			else if (parameter_refresh == SIGNAL_STATUS){
	lds R24,_parameter_refresh
	cpi R24,2
	breq X33
	xjmp L122
X33:
X23:
	.dbline 593
	.dbline 594
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 595
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 596
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 597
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
	.dbline 599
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
	.dbline 600
; 				 MOb_buffer[MOB_buffer_free].buffer[2] = 0x01; //0x02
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
	.dbline 602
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
	.dbline 604
; 		 		 // value
; 		 		 if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L131
X24:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L131
X25:
	.dbline 604
	.dbline 605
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
	.dbline 606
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
	.dbline 607
; 			   	 	}
	xjmp L132
L131:
	.dbline 608
; 				 else{
	.dbline 609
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
	.dbline 610
; 			   	 	MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // LOCKED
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
	.dbline 611
; 			   	 	}
L132:
	.dbline 612
; 			     }
L122:
L92:
L67:
	.dbline 614
; 		       
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 615
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 617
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
	.dbline 620
; 			//initial_start = YES;
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 621
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 623
; 	   
; 	   		}
	xjmp L60
L64:
	.dbline 624
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L60
X26:
	.dbline 624
	.dbline 625
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 627
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 628
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 630
; 	   
; 			}
	.dbline 649
; 	   
; /*	   else{
; 	   	    //COM_ACTIVITY_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
; 	   		message_type = CANMSG_REPORT_PARAM;
; 	   		length = 6;
; 			flags = 3;
; 			MOb_buffer[MOB_buffer_free].buffer[0] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[1] = 0x01;
; 			MOb_buffer[MOB_buffer_free].buffer[2] = 0x01;
; 			MOb_buffer[MOB_buffer_free].buffer[3] = 0x02;
; 			MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;
; 			timer_constant = TIMER_CONSTANT;
; 			}
; /*		   
; 	   CANTX(MOB_buffer_free);
; 	   time_elasped = 0;*/
;    }
	xjmp L60
L59:
	.dbline 650
;  else{
	.dbline 651
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 652
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,0
	.dbline 653
; 	 }
L60:
	.dbline -2
L58:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,5
	.dbline -1
	.dbline 657
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 658
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 659
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,64
	ldi R30,0
	cpc R21,R30
	brne X130
	xjmp L653
X130:
X34:
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brne X131
	xjmp L651
X131:
X35:
	cpi R20,69
	ldi R30,0
	cpc R21,R30
	breq L147
X36:
	cpi R20,70
	ldi R30,0
	cpc R21,R30
	brne X132
	xjmp L154
X132:
X37:
	cpi R20,71
	ldi R30,0
	cpc R21,R30
	brne X133
	xjmp L162
X133:
X38:
	cpi R20,73
	ldi R30,0
	cpc R21,R30
	brne X134
	xjmp L244
X134:
X39:
	cpi R20,74
	ldi R30,0
	cpc R21,R30
	brne X135
	xjmp L396
X135:
X40:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	brne X136
	xjmp L577
X136:
X41:
	cpi R20,81
	ldi R30,0
	cpc R21,R30
	brne X137
	xjmp L587
X137:
X42:
	cpi R20,82
	ldi R30,0
	cpc R21,R30
	brne X138
	xjmp L611
X138:
X43:
	cpi R20,83
	ldi R30,0
	cpc R21,R30
	brne X139
	xjmp L631
X139:
X44:
	xjmp L144
L147:
	.dbline 661
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 663
; 		 //initial_start = YES;
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 664
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 665
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 668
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
	.dbline 670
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
	.dbline 671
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
	.dbline 674
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L145
L154:
	.dbline 676
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 678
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
	brne L155
X45:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L155
X46:
	.dbline 678
	.dbline 679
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
	.dbline 680
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 681
; 			}
	xjmp L145
L155:
	.dbline 682
; 		 else{
	.dbline 684
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 685
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 687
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
	.dbline 688
; 		 	 }
	.dbline 689
; 		 break;
	xjmp L145
L162:
	.dbline 691
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 692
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
	brne L163
X47:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L163
X48:
	.dbline 692
	.dbline 693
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
	.dbline 694
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 695
; 		 	}
	xjmp L145
L163:
	.dbline 696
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
	brne L169
X49:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L169
X50:
	.dbline 696
	.dbline 697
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
	.dbline 698
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 699
; 		 	}
	xjmp L145
L169:
	.dbline 700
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
	brne L175
X51:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L175
X52:
	.dbline 700
	.dbline 701
; 		 	frame_count = MultiFrameMessageTransmission(Parameter23, Parameter23_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23_Message
	ldi R19,>_Parameter23_Message
	ldi R24,<_Parameter23
	ldi R25,>_Parameter23
	movw R30,R28
	adiw R30,1
	ldi R16,4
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
	.dbline 702
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 703
; 		 	}
	xjmp L145
L175:
	.dbline 704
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
	breq X140
	xjmp L181
X140:
X53:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L181
X54:
	.dbline 704
	.dbline 705
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L187
X55:
	.dbline 705
	.dbline 706
; 			  	 MESSAGE_CREATOR_PARAMETER_24(2,4);
	ldi R18,4
	ldi R16,2
	xcall _MESSAGE_CREATOR_PARAMETER_24
	.dbline 707
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 708
; 				 }
L187:
	.dbline 710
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
	.dbline 711
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 713
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X141
	xjmp L145
X141:
X56:
	.dbline 714
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 715
; 		 	}
	xjmp L145
L181:
	.dbline 716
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
	brne L191
X57:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L191
X58:
	.dbline 716
	.dbline 717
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
	.dbline 718
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 719
; 		 	}
	xjmp L145
L191:
	.dbline 720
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
	brne L197
X59:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L197
X60:
	.dbline 720
	.dbline 721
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
	.dbline 722
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 723
; 		 	}
	xjmp L145
L197:
	.dbline 724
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
	breq X142
	xjmp L203
X142:
X61:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L203
X62:
	.dbline 724
	.dbline 725
; 		 	if (create_message == YES){
	lds R24,_create_message
	cpi R24,1
	brne L209
X63:
	.dbline 725
	.dbline 726
; 			  	 MESSAGE_CREATOR_PARAMETER_40();
	xcall _MESSAGE_CREATOR_PARAMETER_40
	.dbline 727
; 				 create_message = NO;
	clr R2
	sts _create_message,R2
	.dbline 728
; 				 }
L209:
	.dbline 730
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
	.dbline 731
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 733
; 			  
; 			  if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X143
	xjmp L145
X143:
X64:
	.dbline 734
; 			  	 create_message = YES;
	ldi R24,1
	sts _create_message,R24
	.dbline 735
; 		 	}
	xjmp L145
L203:
	.dbline 736
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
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
	brne L213
X65:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L213
X66:
	.dbline 736
	.dbline 737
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
	.dbline 738
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 739
; 		 	}
	xjmp L145
L213:
	.dbline 740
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
	brne L219
X67:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L219
X68:
	.dbline 740
	.dbline 741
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
	.dbline 742
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 743
; 		 	}
	xjmp L145
L219:
	.dbline 744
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
	brne L225
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L225
X70:
	.dbline 744
	.dbline 745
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
	.dbline 746
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 747
; 		 	}
	xjmp L145
L225:
	.dbline 748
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
	brne L231
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L231
X72:
	.dbline 748
	.dbline 749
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
	.dbline 750
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 751
; 		 	}
	xjmp L145
L231:
	.dbline 752
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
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
	brne L237
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L237
X74:
	.dbline 752
	.dbline 757
; 		 	frame_count = MultiFrameMessageTransmission(ParameterBoard, ParameterBoard_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; */		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x0B)){ 
; 		 	frame_count = MultiFrameMessageTransmission1(ParameterSoftware, ParameterSoftware_Message, frame_count);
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
	xcall _MultiFrameMessageTransmission1
	mov R12,R16
	sts _frame_count,R12
	.dbline 758
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 759
; 		 	}
	xjmp L145
L237:
	.dbline 761
; 		
; 		 else{
	.dbline 763
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 764
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 766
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
	.dbline 767
; 		 	 }
	.dbline 769
; 		  
; 		 break;
	xjmp L145
L244:
	.dbline 805
; /*	case CANMSG_GET_PARAM_NAME:
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
; 		 	length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the name will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
; 			// length including null = 3
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0x03; 
; 		 	// name
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = chL;
; 		 	MOb_buffer[MOB_buffer_free].buffer[5] = chK;
; 		 	// null termination
; 		 	MOb_buffer[MOB_buffer_free].buffer[6] = 0x00;
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the name will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// length including null = 3
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = 0x03; 
; 		 	// name
; 		 	MOb_buffer[MOB_buffer_free].buffer[4] = chN;
; 		 	MOb_buffer[MOB_buffer_free].buffer[5] = chL;
; 		 	// null termination
; 		 	MOb_buffer[MOB_buffer_free].buffer[6] = 0x00;
; 			}
; 		 else
; 		 	 ERROR_LED_ON;
; 		 break;*/
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 806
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
	breq X144
	xjmp L245
X144:
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X145
	xjmp L245
X145:
X76:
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
	.dbline 816
; 		 	// value
; 		 	if (sdi_format == HD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,2
	brne L262
X77:
	.dbline 816
	.dbline 817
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
	.dbline 818
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT1;  // HD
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
; 			   }
	xjmp L145
L262:
	.dbline 820
; 			else if (sdi_format == SD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,1
	brne L268
X78:
	.dbline 820
	.dbline 821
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
	.dbline 822
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT2;  // SD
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
; 			   }
	xjmp L145
L268:
	.dbline 824
; 			else{
	.dbline 825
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
	.dbline 826
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = BIT3;  // NO LOCK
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
	.dbline 827
; 			   }
	.dbline 828
; 			}
	xjmp L145
L245:
	.dbline 830
; 		 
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
	breq X146
	xjmp L278
X146:
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X147
	xjmp L278
X147:
X80:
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
	.dbline 836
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
; 		 	if (ss == SR_1G5){ 
	lds R24,_ss
	cpi R24,5
	brne L295
X81:
	.dbline 840
	.dbline 841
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
	.dbline 842
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x02;  // YES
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
	.dbline 843
; 			   }
	xjmp L145
L295:
	.dbline 844
; 			else if (ss == SR_3G0){ 
	lds R24,_ss
	cpi R24,6
	brne L301
X82:
	.dbline 844
	.dbline 845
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
	.dbline 846
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x03;  // YES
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
	.dbline 847
; 			   }
	xjmp L145
L301:
	.dbline 848
; 			else if (ss == SR_270){ 
	lds R24,_ss
	cpi R24,2
	brne L307
X83:
	.dbline 848
	.dbline 849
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
	.dbline 850
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // YES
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
	.dbline 851
; 			   }
	xjmp L145
L307:
	.dbline 852
; 			else{
	.dbline 853
; 			   ss = 0;
	clr R2
	sts _ss,R2
	.dbline 854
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
	.dbline 855
; 			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO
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
	.dbline 856
; 			   }
	.dbline 857
; 			}
	xjmp L145
L278:
	.dbline 860
; 			
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X148
	xjmp L317
X148:
X84:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X149
	xjmp L317
X149:
X85:
	.dbline 860
	.dbline 861
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 862
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 863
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
	.dbline 865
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
	.dbline 866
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
	.dbline 868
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
	.dbline 870
; 		 	// value
; 		 	if ((sdi_format == NO_LOCK) && (smpte_alarm_enabled)){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L334
X86:
	lds R2,_smpte_alarm_enabled
	tst R2
	breq L334
X87:
	.dbline 870
	.dbline 871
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
	.dbline 872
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
	.dbline 873
; 			   }
	xjmp L145
L334:
	.dbline 874
; 			else{
	.dbline 875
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
	.dbline 876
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
	.dbline 877
; 			   }
	.dbline 882
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L145
L317:
	.dbline 883
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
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
	breq X150
	xjmp L344
X150:
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X151
	xjmp L344
X151:
X89:
	.dbline 883
	.dbline 884
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 885
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 886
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
	.dbline 888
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
	.dbline 889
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
	.dbline 891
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
	.dbline 893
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
	.dbline 894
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
	.dbline 895
; 			}
	xjmp L145
L344:
	.dbline 896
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
	brne L365
X90:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L365
X91:
	.dbline 896
	.dbline 897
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
	.dbline 898
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 899
; 		 	  }
	xjmp L145
L365:
	.dbline 901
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
	brne L371
X92:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L371
X93:
	.dbline 901
	.dbline 902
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
	.dbline 903
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 904
; 		 	  }
	xjmp L145
L371:
	.dbline 906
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
	brne L377
X94:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L377
X95:
	.dbline 906
	.dbline 907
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
	.dbline 908
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 909
; 		 	  }
	xjmp L145
L377:
	.dbline 911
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
	brne L383
X96:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L383
X97:
	.dbline 911
	.dbline 912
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
	.dbline 913
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 914
; 		 	  }
	xjmp L145
L383:
	.dbline 921
; /*
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		      frame_count = MultiFrameMessageTransmission(ParamBoardRev, ParamBoardRev_Message, frame_count);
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
	brne L389
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L389
X99:
	.dbline 921
	.dbline 922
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
	.dbline 923
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 924
; 		 	  }
	xjmp L145
L389:
	.dbline 925
; 		 else{
	.dbline 927
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 928
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 930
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
	.dbline 931
; 		 	 }
	.dbline 932
; 		 break;
	xjmp L145
L396:
	.dbline 934
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 935
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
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
	breq X152
	xjmp L397
X152:
X100:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X153
	xjmp L397
X153:
X101:
	.dbline 935
	.dbline 936
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 937
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 938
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
	.dbline 940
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
	.dbline 941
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
	.dbline 943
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
; 		 	//MOb_buffer[MOB_buffer_free].buffer[4] = MOb_buffer[MOB_index].buffer[4];
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = MOb_buffer[MOB_index].buffer[5];  
; 			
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
	.dbline 949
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
	.dbline 950
; 			output1 = 0x00; // always data
	sts _output1,R2
	.dbline 952
; 					
; 			}
	xjmp L145
L397:
	.dbline 953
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
	breq X154
	xjmp L418
X154:
X102:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X155
	xjmp L418
X155:
X103:
	.dbline 953
	.dbline 954
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 955
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 956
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
	.dbline 958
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
	.dbline 959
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
	.dbline 961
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
	.dbline 963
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
	.dbline 964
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
	.dbline 965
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
	.dbline 966
; 			}
	xjmp L145
L418:
	.dbline 967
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
	breq X156
	xjmp L445
X156:
X104:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X157
	xjmp L445
X157:
X105:
	.dbline 967
	.dbline 968
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 969
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 970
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
	.dbline 972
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
	.dbline 973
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
	.dbline 975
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
	.dbline 977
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
	.dbline 978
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
	.dbline 979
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
	.dbline 980
; 			}
	xjmp L145
L445:
	.dbline 981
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
	breq X158
	xjmp L472
X158:
X106:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X159
	xjmp L472
X159:
X107:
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
	.dbline 992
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
	.dbline 994
; 			//group_sel1 
; 			output2 = MOb_buffer[MOB_index].buffer[5];
	ldi R24,15
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _output2,R2
	.dbline 1014
; 			//audio1 = group_sel1 << 1;
; 			//group_sel1 = audio1;
; 					
; //			   
; //		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
; //		 	   select2 = OUTPUT1;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
; //			   }
; //			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
; //			   select2 = OUTPUT2;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // OUTPUT2
; //			   }
; //			else{
; //		 	   select2 = OUTPUT1;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // OUTPUT1
; //			   }
; 			}
	xjmp L145
L472:
	.dbline 1015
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
	breq X160
	xjmp L499
X160:
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X161
	xjmp L499
X161:
X109:
	.dbline 1015
	.dbline 1016
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1017
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1018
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
	.dbline 1020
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
	.dbline 1021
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
	.dbline 1023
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
	.dbline 1025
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
	.dbline 1026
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
	.dbline 1045
; 			//group_sel2 
; 			//audio2 = MOb_buffer[MOB_index].buffer[5];
; 			//audio2 = group_sel2 << 1;
; 			//group_sel2 = audio2;
; 			
; 			
; //		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
; //		 	   eq1_active = NO;
; //			   peq1_active = NO;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; //			   }
; //			else{
; //			   eq1_active = YES;
; //			   peq1_active = YES;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; //			   }
; 			}
	xjmp L145
L499:
	.dbline 1046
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
	breq X162
	xjmp L524
X162:
X110:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X163
	xjmp L524
X163:
X111:
	.dbline 1046
	.dbline 1047
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1048
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1049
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
	.dbline 1051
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
	.dbline 1052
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
	.dbline 1054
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
	.dbline 1056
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
	.dbline 1057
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
	.dbline 1072
; 			//auto_swap = MOb_buffer[MOB_index].buffer[5];
; 			
; //		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
; //		 	   eq2_active = NO;
; //			   peq2_active = NO;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // DISABLED
; //			   }
; //			else{
; //			   eq2_active = YES;
; //			   peq2_active = YES;
; //			   MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; //			   MOb_buffer[MOB_buffer_free].buffer[5] = 0x01;  // ENABLED
; //			   }
; 			}
	xjmp L145
L524:
	.dbline 1073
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
	xjmp L549
X164:
X112:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X165
	xjmp L549
X165:
X113:
	.dbline 1073
	.dbline 1074
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1075
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1076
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
	.dbline 1078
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
	.dbline 1079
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
	.dbline 1081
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
	.dbline 1083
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
	.dbline 1084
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
	.dbline 1085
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
	.dbline 1086
; 			}
	xjmp L145
L549:
	.dbline 1087
; 		 else{
	.dbline 1089
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1090
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1092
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
	.dbline 1093
; 		 	 }
	.dbline 1094
; 		 break;
	xjmp L145
L577:
	.dbline 1097
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1098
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
	brne L578
X114:
	.dbline 1098
	.dbline 1099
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
	.dbline 1100
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1101
; 		 	}
	xjmp L145
L578:
	.dbline 1102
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
	brne L582
X115:
	.dbline 1102
	.dbline 1103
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
	.dbline 1104
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1105
; 		 	}
	xjmp L145
L582:
	.dbline 1106
; 		 else{
	.dbline 1108
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1109
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1111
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
	.dbline 1112
; 		 	 }
	.dbline 1113
; 		 break;
	xjmp L145
L587:
	.dbline 1115
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1116
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1117
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1119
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
	brne L588
X116:
	.dbline 1119
	.dbline 1121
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
	.dbline 1123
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
	.dbline 1125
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
	.dbline 1126
; 			}
	xjmp L145
L588:
	.dbline 1127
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
	brne L599
X117:
	.dbline 1127
	.dbline 1129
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
	.dbline 1131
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
	.dbline 1133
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
	.dbline 1134
; 			}
	xjmp L145
L599:
	.dbline 1136
; 		 
; 		 else{
	.dbline 1138
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1139
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1141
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
	.dbline 1142
; 		 	 }
	.dbline 1143
; 		  break;
	xjmp L145
L611:
	.dbline 1145
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1146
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
	brne L612
X118:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L612
X119:
	.dbline 1146
	.dbline 1147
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
	.dbline 1148
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1149
; 		 	}
	xjmp L145
L612:
	.dbline 1150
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
	brne L618
X120:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L618
X121:
	.dbline 1150
	.dbline 1151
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
	.dbline 1152
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1153
; 		 	}
	xjmp L145
L618:
	.dbline 1154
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
	brne L624
X122:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L624
X123:
	.dbline 1154
	.dbline 1155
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
	.dbline 1156
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1157
; 		 	}
	xjmp L145
L624:
	.dbline 1158
; 		 else{
	.dbline 1160
; 		 	 //COM_ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1161
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1163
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
	.dbline 1164
; 		 	 }
	.dbline 1165
; 		 break;
	xjmp L145
L631:
	.dbline 1167
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1168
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
	brne L632
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L632
X125:
	.dbline 1168
	.dbline 1169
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
	.dbline 1170
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1171
; 		 	}
	xjmp L145
L632:
	.dbline 1172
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
	brne L638
X126:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L638
X127:
	.dbline 1172
	.dbline 1173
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
	.dbline 1174
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1175
; 		 	}
	xjmp L145
L638:
	.dbline 1176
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
	brne L644
X128:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L644
X129:
	.dbline 1176
	.dbline 1177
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
	.dbline 1178
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1179
; 		 	}
	xjmp L145
L644:
	.dbline 1180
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
	.dbline 1186
; 		 	 }
	.dbline 1187
; 		 break;
	xjmp L145
L651:
	.dbline 1189
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1190
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1191
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1193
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
	.dbline 1194
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1195
; 		 break;
	xjmp L145
L653:
	.dbline 1197
; 	case CANMSG_START_UPGRADE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1198
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1199
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1200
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
	.dbline 1201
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
	.dbline 1202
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
	.dbline 1203
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 1204
; 		 upgrade_device = YES;
	sts _upgrade_device,R24
	.dbline 1205
; 		 break;
	xjmp L145
L144:
	.dbline 1208
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1210
; 		 //COM_ERROR_LED_ON;
; 	    length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1211
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1213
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
	.dbline 1214
; 		}
L145:
	.dbline -2
L143:
	.dbline 0 ; func end
	adiw R28,5
	xjmp pop_xgset303C
	.dbsym r MOB_index 10 c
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
	.dbline 1221
; 
; }
; 		
; /*******************************************************************************/
; #define P40_ENTRIES 2
; void MESSAGE_CREATOR_PARAMETER_40(void)
; {
	.dbline 1223
;  int string_length_parameter;
;  int i = 0, j = 0, running_total = 0, offset;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	.dbline 1223
	std y+17,R1
	std y+16,R0
	.dbline 1223
	clr R20
	clr R21
	.dbline 1224
;  char version_number = 2;
	ldi R24,2
	mov R14,R24
	.dbline 1225
;  __flash char *p = "Notify on Card Fault";
	ldi R24,<L661
	ldi R25,>L661
	movw R12,R24
	.dbline 1231
;  
;  int string_length_entries[P40_ENTRIES];
;  int value[P40_ENTRIES];
;  __flash char *p_entries[P40_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1233
;  
;  p_entries[1] = "Disabled";
	ldi R24,<L663
	ldi R25,>L663
	std y+9,R25
	std y+8,R24
	.dbline 1234
;  value[1] = 0x0000;
	clr R2
	clr R3
	std y+13,R3
	std y+12,R2
	.dbline 1235
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+8
	ldd R17,y+9
	xcall _cstrlen
	std y+5,R17
	std y+4,R16
	.dbline 1237
;  
;  p_entries[0] = "Enabled";
	ldi R24,<L667
	ldi R25,>L667
	std y+7,R25
	std y+6,R24
	.dbline 1238
;  value[0] = 0x0001;
	ldi R24,1
	ldi R25,0
	std y+11,R25
	std y+10,R24
	.dbline 1239
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+6
	ldd R17,y+7
	xcall _cstrlen
	movw R10,R16
	std y+3,R11
	std y+2,R10
	.dbline 1242
;  
;  
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1243
;  *(Current_Message + 1) = 0x04;
	ldi R24,4
	sts _Current_Message+1,R24
	.dbline 1244
;  *(Current_Message + 2) = 0x00;
	sts _Current_Message+2,R2
	.dbline 1245
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1246
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1247
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1248
;  *(Current_Message + 7) = ACCESS_READWRITE;
	ldi R24,1
	sts _Current_Message+7,R24
	.dbline 1249
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1250
;  *(Current_Message + 9) = WIDGET_RADIO_HORIZONTAL;
	ldi R24,9
	sts _Current_Message+9,R24
	.dbline 1251
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1252
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L678
L677:
	.dbline 1253
;  while (i < string_length_parameter){
	.dbline 1254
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
	.dbline 1255
; 	   i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1256
; 	   }
L678:
	.dbline 1253
	ldd R0,y+14
	ldd R1,y+15
	cp R0,R22
	cpc R1,R23
	brlt L677
X166:
	.dbline 1257
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1258
;  *(Current_Message + 11 + string_length_parameter + 1) = CHOICE_CONSTRAINT;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1259
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1260
;  *(Current_Message + 11 + string_length_parameter + 3) = P40_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,2
	std z+0,R24
	.dbline 1261
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1262
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1263
;  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L689
L688:
	.dbline 1264
;  while (j < P40_ENTRIES){
	.dbline 1266
;  	  
; 	  WDR();
	wdr
	.dbline 1267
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
	.dbline 1268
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
	.dbline 1269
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
	.dbline 1270
;  	  i = 0;
	clr R0
	clr R1
	std y+15,R1
	std y+14,R0
	xjmp L692
L691:
	.dbline 1271
; 	  while (i < string_length_entries[j]){
	.dbline 1272
;  	   		WDR();
	wdr
	.dbline 1273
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
	.dbline 1274
; 	   		i++;
	ldd R24,y+14
	ldd R25,y+15
	adiw R24,1
	std y+15,R25
	std y+14,R24
	.dbline 1275
; 	   		}
L692:
	.dbline 1271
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
	brge X169
	xjmp L691
X169:
X167:
	.dbline 1276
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
	.dbline 1277
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1278
; 	  j++;
	ldd R24,y+16
	ldd R25,y+17
	adiw R24,1
	std y+17,R25
	std y+16,R24
	.dbline 1279
;  	  }
L689:
	.dbline 1264
	ldd R24,y+16
	ldd R25,y+17
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brge X170
	xjmp L688
X170:
X168:
	.dbline 1281
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1282
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1284
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1285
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
L660:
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
	.dbfunc e MESSAGE_CREATOR_PARAMETER_24 _MESSAGE_CREATOR_PARAMETER_24 fV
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
;           OID2 -> y+42
;           OID1 -> y+40
	.even
_MESSAGE_CREATOR_PARAMETER_24::
	xcall push_arg4
	xcall push_xgsetF0FC
	sbiw R28,30
	.dbline -1
	.dbline 1290
; }
; /******************************************************************************/
; #define P24_ENTRIES 4
; void MESSAGE_CREATOR_PARAMETER_24(unsigned char OID1, unsigned char OID2)
; {
	.dbline 1292
;  int string_length_parameter;
;  int i = 0, j=0, running_total = 0, offset;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	.dbline 1292
	std y+29,R1
	std y+28,R0
	.dbline 1292
	clr R20
	clr R21
	.dbline 1293
;  char version_number = 0;
	clr R14
	.dbline 1294
;  __flash char *p = "SDI Input";
	ldi R24,<L701
	ldi R25,>L701
	movw R12,R24
	.dbline 1300
;  
;  int string_length_entries[P24_ENTRIES];
;  int value[P24_ENTRIES];
;  __flash char *p_entries[P24_ENTRIES];
;  
;  string_length_parameter = cstrlen(p);
	movw R16,R24
	xcall _cstrlen
	movw R22,R16
	.dbline 1302
;  
;  p_entries[0] = "Locked";
	ldi R24,<L702
	ldi R25,>L702
	std y+11,R25
	std y+10,R24
	.dbline 1303
;  value[0] = 0x0000;
	clr R2
	clr R3
	std y+19,R3
	std y+18,R2
	.dbline 1304
;  string_length_entries[0] = cstrlen(p_entries[0]);
	ldd R16,y+10
	ldd R17,y+11
	xcall _cstrlen
	std y+3,R17
	std y+2,R16
	.dbline 1306
;  
;  p_entries[1] = "HD";
	ldi R24,<L704
	ldi R25,>L704
	std y+13,R25
	std y+12,R24
	.dbline 1307
;  value[1] = 0x0100;
	ldi R24,256
	ldi R25,1
	std y+21,R25
	std y+20,R24
	.dbline 1308
;  string_length_entries[1] = cstrlen(p_entries[1]);
	ldd R16,y+12
	ldd R17,y+13
	xcall _cstrlen
	movw R10,R16
	std y+5,R11
	std y+4,R10
	.dbline 1310
;  
;  p_entries[2] = "SD";
	ldi R24,<L709
	ldi R25,>L709
	std y+15,R25
	std y+14,R24
	.dbline 1311
;  value[2] = 0x0200;
	ldi R24,512
	ldi R25,2
	std y+23,R25
	std y+22,R24
	.dbline 1312
;  string_length_entries[2] = cstrlen(p_entries[2]);
	ldd R16,y+14
	ldd R17,y+15
	xcall _cstrlen
	movw R10,R16
	std y+7,R11
	std y+6,R10
	.dbline 1314
; 
;  p_entries[3] = "Unlocked";
	ldi R24,<L714
	ldi R25,>L714
	std y+17,R25
	std y+16,R24
	.dbline 1315
;  value[3] = 0x0302;
	ldi R24,770
	ldi R25,3
	std y+25,R25
	std y+24,R24
	.dbline 1316
;  string_length_entries[3] = cstrlen(p_entries[3]);
	ldd R16,y+16
	ldd R17,y+17
	xcall _cstrlen
	movw R10,R16
	std y+9,R11
	std y+8,R10
	.dbline 1318
;   
;  *(Current_Message + 0) = 0x00;
	clr R2
	sts _Current_Message,R2
	.dbline 1319
;  *(Current_Message + 1) = OID1;
	ldd R0,y+40
	sts _Current_Message+1,R0
	.dbline 1320
;  *(Current_Message + 2) = OID2;
	ldd R0,y+42
	sts _Current_Message+2,R0
	.dbline 1321
;  *(Current_Message + 4) = version_number;
	sts _Current_Message+4,R14
	.dbline 1322
;  *(Current_Message + 5) = INT16_PARAM_TYPE;
	ldi R24,2
	sts _Current_Message+5,R24
	.dbline 1323
;  *(Current_Message + 6) = INT16_PARAM_SIZE;
	sts _Current_Message+6,R24
	.dbline 1324
;  *(Current_Message + 7) = ACCESS_READONLY;
	sts _Current_Message+7,R2
	.dbline 1325
;  *(Current_Message + 8) = 0;
	sts _Current_Message+8,R2
	.dbline 1326
;  *(Current_Message + 9) = WIDGET_TEXT_DISPLAY;
	ldi R24,1
	sts _Current_Message+9,R24
	.dbline 1327
;  *(Current_Message + 10) = string_length_parameter + 1;
	movw R24,R22
	adiw R24,1
	sts _Current_Message+10,R24
	.dbline 1328
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L728
L727:
	.dbline 1329
;  while (i < string_length_parameter){
	.dbline 1330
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
	.dbline 1331
; 	   i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 1332
; 	   }
L728:
	.dbline 1329
	ldd R0,y+26
	ldd R1,y+27
	cp R0,R22
	cpc R1,R23
	brlt L727
X171:
	.dbline 1333
;  *(Current_Message + 11 + string_length_parameter) = NULL;
	ldi R24,<_Current_Message+11
	ldi R25,>_Current_Message+11
	movw R30,R22
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1334
;  *(Current_Message + 11 + string_length_parameter + 1) = ALARM_TABLE;
	ldi R24,<_Current_Message+11+1
	ldi R25,>_Current_Message+11+1
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,10
	std z+0,R24
	.dbline 1335
;  *(Current_Message + 11 + string_length_parameter + 2) = 0;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1336
;  *(Current_Message + 11 + string_length_parameter + 3) = P24_ENTRIES;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+3
	ldi R25,>_Current_Message+11+3
	movw R30,R22
	add R30,R24
	adc R31,R25
	ldi R24,4
	std z+0,R24
	.dbline 1337
;  offset = string_length_parameter + 3 + 11;
	movw R24,R22
	adiw R24,14
	movw R12,R24
	.dbline 1338
;  running_total = 1;
	ldi R20,1
	ldi R21,0
	.dbline 1339
;  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L739
L738:
	.dbline 1340
;  while (j < P24_ENTRIES){
	.dbline 1342
;  	  
; 	  WDR();
	wdr
	.dbline 1343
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
	.dbline 1344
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
	.dbline 1345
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
	.dbline 1346
;  	  i = 0;
	clr R0
	clr R1
	std y+27,R1
	std y+26,R0
	xjmp L742
L741:
	.dbline 1347
; 	  while (i < string_length_entries[j]){
	.dbline 1348
;  	   		WDR();
	wdr
	.dbline 1349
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
	.dbline 1350
; 	   		i++;
	ldd R24,y+26
	ldd R25,y+27
	adiw R24,1
	std y+27,R25
	std y+26,R24
	.dbline 1351
; 	   		}
L742:
	.dbline 1347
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
	brge X174
	xjmp L741
X174:
X172:
	.dbline 1352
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
	.dbline 1353
; 	  running_total = running_total + i + 4;
	add R20,R0
	adc R21,R1
	subi R20,252  ; offset = 4
	sbci R21,255
	.dbline 1354
; 	  j++;
	ldd R24,y+28
	ldd R25,y+29
	adiw R24,1
	std y+29,R25
	std y+28,R24
	.dbline 1355
;  	  }
L739:
	.dbline 1340
	ldd R24,y+28
	ldd R25,y+29
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brge X175
	xjmp L738
X175:
X173:
	.dbline 1357
; 	   
;  *(Current_Message + 11 + string_length_parameter + 2) = running_total;  //ENTRIES LENGTH
	ldi R24,<_Current_Message+11+2
	ldi R25,>_Current_Message+11+2
	movw R30,R22
	add R30,R24
	adc R31,R25
	std z+0,R20
	.dbline 1358
;  *(Current_Message + 3) = *(Current_Message + 10) + running_total + 9;
	lds R24,_Current_Message+10
	clr R25
	add R24,R20
	adc R25,R21
	adiw R24,9
	sts _Current_Message+3,R24
	.dbline 1360
;  
;  Current_Message_Parameter.length = *(Current_Message + 3) +4;
	clr R25
	adiw R24,4
	sts _Current_Message_Parameter+1,R25
	sts _Current_Message_Parameter,R24
	.dbline 1361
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
L700:
	.dbline 0 ; func end
	adiw R28,30
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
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
	.dbsym l OID2 42 c
	.dbsym l OID1 40 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\M6203\C030000\Dashboard.c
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
_Menu4OID::
	.blkb 4
	.dbsym e Menu4OID _Menu4OID S[.1]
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
_Parameter38::
	.blkb 4
	.dbsym e Parameter38 _Parameter38 S[.1]
_Parameter39::
	.blkb 4
	.dbsym e Parameter39 _Parameter39 S[.1]
_Parameter37::
	.blkb 4
	.dbsym e Parameter37 _Parameter37 S[.1]
_Parameter36::
	.blkb 4
	.dbsym e Parameter36 _Parameter36 S[.1]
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
_Parameter2A::
	.blkb 4
	.dbsym e Parameter2A _Parameter2A S[.1]
_Parameter29::
	.blkb 4
	.dbsym e Parameter29 _Parameter29 S[.1]
_Parameter28::
	.blkb 4
	.dbsym e Parameter28 _Parameter28 S[.1]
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
_pss::
	.blkb 1
	.dbsym e pss _pss c
	.area lit(rom, con, rel)
L714:
	.byte 'U,'n,'l,'o,'c,'k,'e,'d,0
L709:
	.byte 'S,'D,0
L704:
	.byte 'H,'D,0
L702:
	.byte 'L,'o,'c,'k,'e,'d,0
L701:
	.byte 'S,'D,'I,32,'I,'n,'p,'u,'t,0
L667:
	.byte 'E,'n,'a,'b,'l,'e,'d,0
L663:
	.byte 'D,'i,'s,'a,'b,'l,'e,'d,0
L661:
	.byte 'N,'o,'t,'i,'f,'y,32,'o,'n,32,'C,'a,'r,'d,32,'F
	.byte 'a,'u,'l,'t,0
; }
;   					
