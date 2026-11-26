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
	.byte 2,32
	.byte 5,3
	.byte 2,16
	.byte 2,20
	.byte 2,21
	.byte 2,22
	.byte 5,4
	.byte 6,1
	.byte 6,2
	.byte 6,3
	.byte 6,18
	.byte 6,19
	.byte 6,4
	.byte 6,5
	.byte 6,23
	.byte 6,6
	.byte 6,7
	.byte 6,20
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 5,1
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.dbsym e Menu2OID_Message _Menu2OID_Message A[68:68]kc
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
	.byte 0,40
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
	.byte 6,20
	.byte 6,21
	.byte 6,22
	.byte 6,23
	.byte 6,24
	.byte 6,25
	.byte 6,26
	.byte 6,27
	.byte 4,1
	.byte 4,2
	.byte 4,3
	.byte 4,4
	.byte 4,5
	.byte 4,6
	.byte 4,7
	.byte 7,17
	.byte 7,18
	.byte 7,19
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
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[137:137]kc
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
	.byte 2,7
	.byte 1,1
	.byte 0,3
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
	.byte 16,234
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
	.byte 208,24
	.byte 0,0
	.byte 6,53
	.byte 46,49
	.byte 43,50
	.byte 0,0
	.byte 1,8
	.byte 53,46
	.byte 49,43
	.byte 49,43
	.byte 49,0
	.byte 0,2
	.byte 4,52
	.byte 43,52
	.byte 0,0
	.byte 3,6
	.byte 52,43
	.byte 50,43
	.byte 50,0
	.byte 0,4
	.byte 8,52
	.byte 43,50
	.byte 43,49
	.byte 43,49
	.byte 0,0
	.byte 5,6
	.byte 52,43
	.byte 52,'x
	.byte 49,0
	.byte 0,6
	.byte 4,52
	.byte 'x,50
	.byte 0,0
	.byte 7,8
	.byte 51,'x
	.byte 50,43
	.byte 50,'x
	.byte 49,0
	.byte 0,8
	.byte 8,50
	.byte 'x,50
	.byte 43,52
	.byte 'x,49
	.byte 0,0
	.byte 9,6
	.byte 50,43
	.byte 53,'x
	.byte 49,0
	.byte 0,10
	.byte 4,56
	.byte 'x,49
	.byte 0,0
	.byte 11,4
	.byte 53,46
	.byte 49,0
	.byte 0,12
	.byte 4,52
	.byte 43,50
	.byte 0,0
	.byte 13,6
	.byte 52,43
	.byte 50,'x
	.byte 49,0
	.byte 0,14
	.byte 4,51
	.byte 'x,50
	.byte 0,0
	.byte 15,8
	.byte 50,'x
	.byte 50,43
	.byte 50,'x
	.byte 49,0
	.byte 0,16
	.byte 6,50
	.byte 43,52
	.byte 'x,49
	.byte 0,0
	.byte 17,4
	.byte 53,'x
	.byte 49,0
	.byte 0,18
	.byte 2,52
	.byte 0,0
	.byte 19,4
	.byte 50,43
	.byte 50,0
	.byte 0,20
	.byte 6,50
	.byte 43,50
	.byte 'x,49
	.byte 0,0
	.byte 21,4
	.byte 52,'x
	.byte 49,0
	.byte 0,22
	.byte 4,55
	.byte 46,49
	.byte 0,0
	.byte 23,11
	.byte 55,46
	.byte 49,32
	.byte 'S,'c
	.byte 'r,'e
	.byte 'e,'n
	.byte 0
	.dbsym e Parameter210_Message _Parameter210_Message A[235:235]kc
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
	.byte 2,2
	.byte 2,0
	.byte 0,6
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
	.byte 2,28
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 13,'a
	.byte 'c,51
	.byte 95,'d
	.byte 'a,'t
	.byte 'a,'r
	.byte 'a,'t
	.byte 'e,0
	.byte 1,6
	.byte 0,0
	.byte 0,15
	.byte 0,1
	.dbsym e Parameter62_Message _Parameter62_Message A[32:32]kc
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
	.byte 17,28
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 13,'a
	.byte 'c,51
	.byte 95,'d
	.byte 'i,'a
	.byte 'l,'n
	.byte 'o,'r
	.byte 'm,0
	.byte 1,6
	.byte 0,0
	.byte 0,31
	.byte 0,1
	.dbsym e Parameter611_Message _Parameter611_Message A[32:32]kc
_Parameter612_Message::
	.byte 0,6
	.byte 18,35
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 9,'a
	.byte 'c,51
	.byte 95,'c
	.byte 'l,'e
	.byte 'v,0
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
	.dbsym e Parameter612_Message _Parameter612_Message A[39:39]kc
_Parameter613_Message::
	.byte 0,6
	.byte 19,35
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 9,'a
	.byte 'c,51
	.byte 95,'s
	.byte 'l,'e
	.byte 'v,0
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
	.dbsym e Parameter613_Message _Parameter613_Message A[39:39]kc
_Parameter614_Message::
	.byte 0,6
	.byte 20,29
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 14,'a
	.byte 'c,51
	.byte 95,'c
	.byte 'o,'p
	.byte 'y,'r
	.byte 'i,'g
	.byte 'h,'t
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 7,0
	.byte 1
	.dbsym e Parameter614_Message _Parameter614_Message A[33:33]kc
_Parameter615_Message::
	.byte 0,6
	.byte 21,15
	.byte 2,7
	.byte 1,0
	.byte 0,6
	.byte 5,'L
	.byte 'I,'N
	.byte 'E,0
	.byte 0,0
	.dbsym e Parameter615_Message _Parameter615_Message A[18:18]kc
_Response615_Message::
	.byte 0,6
	.byte 21,5
	.byte 'L,'I
	.byte 'N,'E
	.byte 0
	.dbsym e Response615_Message _Response615_Message A[9:9]kc
_Parameter616_Message::
	.byte 0,6
	.byte 22,34
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 19,'E
	.byte 'x,'t
	.byte 'e,'n
	.byte 'd,'e
	.byte 'd,32
	.byte 'b,'i
	.byte 't,'s
	.byte 't,'r
	.byte 'e,'a
	.byte 'm,0
	.byte 1,6
	.byte 0,0
	.byte 0,7
	.byte 0,1
	.dbsym e Parameter616_Message _Parameter616_Message A[38:38]kc
_Parameter617_Message::
	.byte 0,6
	.byte 23,32
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 17,'P
	.byte 'r,'e
	.byte 'f,'e
	.byte 'r,'r
	.byte 'e,'d
	.byte 32,'d
	.byte 'o,'w
	.byte 'n,'m
	.byte 'i,'x
	.byte 0,1
	.byte 6,0
	.byte 0,0
	.byte 7,0
	.byte 1
	.dbsym e Parameter617_Message _Parameter617_Message A[37:37]kc
_Parameter618_Message::
	.byte 0,6
	.byte 24,36
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 21,'L
	.byte 't,47
	.byte 'R,'t
	.byte 32,'C
	.byte 'e,'n
	.byte 't,'e
	.byte 'r,32
	.byte 'D,'o
	.byte 'w,'n
	.byte 'm,'i
	.byte 'x,0
	.byte 1,6
	.byte 0,0
	.byte 0,31
	.byte 0,1
	.dbsym e Parameter618_Message _Parameter618_Message A[40:40]kc
_Parameter619_Message::
	.byte 0,6
	.byte 25,49
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 23,'L
	.byte 't,47
	.byte 'R,'t
	.byte 32,'S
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
	.dbsym e Parameter619_Message _Parameter619_Message A[53:53]kc
_Parameter61A_Message::
	.byte 0,6
	.byte 26,36
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 21,'L
	.byte 'o,47
	.byte 'R,'o
	.byte 32,'C
	.byte 'e,'n
	.byte 't,'e
	.byte 'r,32
	.byte 'D,'o
	.byte 'w,'n
	.byte 'm,'i
	.byte 'x,0
	.byte 1,6
	.byte 0,0
	.byte 0,31
	.byte 0,1
	.dbsym e Parameter61A_Message _Parameter61A_Message A[40:40]kc
_Parameter61B_Message::
	.byte 0,6
	.byte 27,49
	.byte 0,2
	.byte 2,0
	.byte 0,7
	.byte 23,'L
	.byte 'o,47
	.byte 'R,'o
	.byte 32,'S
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
	.dbsym e Parameter61B_Message _Parameter61B_Message A[53:53]kc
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
	.byte 0,8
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
	.dbline 625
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
; //#ifdef RAW_DATA
; //const char MenuName5_Message[] = {0x00, 0x00, 0x03, 9, chR, cha, chw, SPACE, chD, cha, cht, cha, NULL};
; //#endif
; 
; const char Menu0OID_Message[] = {0x00, 0x00, 0x00, 6, 0x01, 0x05, 0x01, 0x06, 0x01, 0x02, 0x01, 0x07, 0x01, 0x0B, 0x01, 0x04, 0x03, 0x02};
; const char Menu1OID_Message[] = {0x00, 0x00, 0x01, 8, 0x02, 0x04, 0x02, 0x01, 0x02, 0x0F, 0x02, 0x0D, 0x02, 0x0E, 0x05, 0x06, 0x02, 0x02, 0x02, 0x03};
; const char Menu2OID_Message[] = {0x00, 0x00, 0x02, 32, 0x05, 0x03, 2, 0x10, 2, 0x14, 2, 0x15, 2, 0x16, 0x05,0x04, 6,1, 6,2, 6,3, 6,0x12, 6,0x13, 6,4, 6,5, 6, 0x17, 6, 6, 6, 7, 6, 0x14, 6, 0x15, 6, 0x16, 6, 0x17, 6, 0x18, 6, 0x19, 6, 0x1A, 6, 0x1B,
; 	  	   					  		   		 	   	   0x05, 0x01, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; #ifndef RAW_DATA
; const char Menu3OID_Message[] = {0x00, 0x01, 0x03, 3, 0x03, 0x31, 0x03, 0x32, 0x03, 0x33, 0x03, 0x12, 0x03, 0x13, 0x03, 0x14, 0x03, 0x15, 0x03, 0x16, 0x03, 0x17, 0x03, 0x18, 0x03, 0x19, 0x03, 0x10, 0x03, 0x11, 0x03, 0x0D}; 
; const char Menu4OID_Message[] = {0x00, 0x01, 0x01, 2, 0x03, 0x34, 0x03, 0x35}; 
; const char Menu5OID_Message[] = {0x00, 0x01, 0x04, 2, 0x03, 0x36, 0x03, 0x37}; 
; #endif
; //#ifdef RAW_DATA
; //const char Menu6OID_Message[] = {0x00, 0x00, 0x03, 7, 0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04, 0x04, 0x05, 0x04, 0x06, 0x04, 0x07}; 
; //#endif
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
; const char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 40, 0x01, 0x05, 0x01, 0x02, 0x01, 0x0B,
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
; 							6, 0x14, 6, 0x15, 6, 0x16, 6,0x17, 6,0x18, 6,0x19,
; 							6, 0x1A, 6, 0x1B,
; 							0x04, 0x01, 0x04, 0x02, 0x04, 0x03, 0x04, 0x04,
; 							0x04, 0x05, 0x04, 0x06, 0x04, 0x07,
; 							
; 							7,0x11, 7, 0x12, 7, 0x13, 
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
; //char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x0B, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; const char ParamWebsite_Message[] = {0x00, 0x01, 0x04, 18, chw, chw, chw, DOT, chw, cha, chr, chd, DASH, chb, che, chc, chk, DOT,
; 	 					   chc, cho, chm, NULL};
; 
; // Website 
; const char ParameterWebsite_Message[] = {0x00, 0x01, 0x04, 17, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_TEXT_ENTRY, 8, chW, che, chb, chs, chi, cht, che, NULL, NULL_CONSTRAINT, 0};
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
; /*// Board Revision 
; const char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
; 							NULL_CONSTRAINT, 0};
; */
; // Software Revision
; const char ParameterSoftware_Message[] = {0x00, 0x01, 0x0B, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; /*// SIGNAL STATUS
; const char Parameter24_Message[] = {0x00, 0x02, 0x04, 79, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 14, chS, chi, chg, chn, cha, chl, SPACE, chS, cht, cha, cht, chu, chs, NULL,
; 							ALARM_TABLE, 57, 4, 
; 							0x00, 0x00, 3, chO, chK, NULL, 
; 							0x01, 0x02, 13, chN, cho, SPACE, chS, chD, chI, SPACE, chI, chn, chp, chu, cht, NULL,
; 							0x02, 0x01, 14, chA, chE, chS, NO1, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x03, 0x01, 14, chA, chE, chS, NO2, SPACE, chU, chn, chl, cho, chc, chk, che, chd, NULL,
; 							};
; */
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
; /*// SDI FORMAT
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
; */						
; // AES1
; /*const char Parameter22A_Message[] = {0x00, 0x02, 0x02, 93, 0x00, ALARM_PARAM_TYPE, ALARM_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							ALARM_TABLE, 65, 4, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x02, 0x00, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x03, 0x00, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};*/
; const char Parameter22B_Message[] = {0x00, 0x02, 0x02, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO1, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; //unsigned char aes1_alarm = NO, paes1_alarm;
; 
; // AES2 
; /*const char Parameter23A_Message[] = {0x00, 0x02, 0x03, 93, 0x00, ALARM_PARAM_TYPE, ALARM_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							ALARM_TABLE, 65, 4, 
; 							0x00, 0x02, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x01, 0x00, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x02, 0x00, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x03, 0x00, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};*/
; const char Parameter23B_Message[] = {0x00, 0x02, 0x03, 93, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x02, WIDGET_TEXT_DISPLAY, 21, chE, chx, cht, che, chr, chn, cha, chl, SPACE, chA, chE, chS, SPACE, chI, chn, chp, chu, cht, SPACE, NO2, NULL, 
; 							CHOICE_CONSTRAINT, 65, 4, 
; 							0x00, 0x00, 9, chU, chn, chl, cho, chc, chk, che, chd, NULL, 
; 							0x00, 0x01, 11, chL, cho, chc, chk, che, chd, DASH, chP, chC, chM, NULL, 
; 							0x00, 0x02, 15, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chE, NULL,
; 							0x00, 0x03, 17, chL, cho, chc, chk, che, chd, DASH, chD, cho, chl, chb, chy, SPACE, chA, chC, NO3, NULL,
; 							};
; //unsigned char aes2_alarm = NO, paes2_alarm;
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
; const char Parameter210_Message[] = {0x00, 0x02, 0x10, 234, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, chC, cho, chn, chf, chi, chg, chu, chr, cha, cht, chi, cho, chn, NULL, 
; 							CHOICE_CONSTRAINT, 208, 24, 
; 							0x00, 0x00, 6, NO5, DOT, NO1, PLUS, NO2, NULL, 
; 							0x00, 0x01, 8, NO5, DOT, NO1, PLUS, NO1, PLUS, NO1, NULL,
; 							0x00, 0x02, 4, NO4, PLUS, NO4, NULL, 
; 							0x00, 0x03, 6, NO4, PLUS, NO2, PLUS, NO2, NULL,
; 							0x00, 0x04, 8, NO4, PLUS, NO2, PLUS, NO1, PLUS, NO1, NULL, 
; 							0x00, 0x05, 6, NO4, PLUS, NO4, chx, NO1, NULL,
; 							0x00, 0x06, 4, NO4, chx, NO2, NULL, 
; 							0x00, 0x07, 8, NO3, chx, NO2, PLUS, NO2, chx, NO1, NULL,
; 							0x00, 0x08, 8, NO2, chx, NO2, PLUS, NO4, chx, NO1, NULL, 
; 							0x00, 0x09, 6, NO2, PLUS, NO5, chx, NO1, NULL,
; 							0x00, 10, 4, NO8, chx, NO1, NULL, 
; 							0x00, 11, 4, NO5, DOT, NO1, NULL, 
; 							0x00, 12, 4, NO4, PLUS, NO2, NULL,
; 							0x00, 13, 6, NO4, PLUS, NO2, chx, NO1, NULL, 
; 							0x00, 14, 4, NO3, chx, NO2, NULL,
; 							0x00, 15, 8, NO2, chx, NO2, PLUS, NO2, chx, NO1, NULL, 
; 							0x00, 16, 6, NO2, PLUS, NO4, chx, NO1, NULL,
; 							0x00, 17, 4, NO5, chx, NO1, NULL, 
; 							0x00, 18, 2, NO4, NULL,
; 							0x00, 19, 4, NO2, PLUS, NO2, NULL, 
; 							0x00, 20, 6, NO2, PLUS, NO2, chx, NO1, NULL,
; 							0x00, 21, 4, NO4, chx, NO1, NULL, 
; 							0x00, 22, 4, NO7, DOT, NO1, NULL,
; 							0x00, 23, 11, NO7, DOT, NO1, SPACE, chS, chc, chr, che, che, chn, NULL, 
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
; const char Parameter61_Message[] = {0x00, 0x06, 0x01, 26, 0x02, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_TEXTBOX, 11, chP, chr, cho, chg, chr, cha, chm, SPACE, chi, chd, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 15, 0,1};
; // DIALNORM
; const char Parameter62_Message[] = {0x00, 0x06, 0x02, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, cha, cht, cha, chr, cha, cht, che, NULL, 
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
; const char Parameter611_Message[] = {0x00, 0x06, 0x11, 28, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 13, cha, chc, NO3, UNDERSCORE, chd, chi, cha, chl, chn, cho, chr, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
; const char Parameter612_Message[] = {0x00, 0x06, 0x12, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chc, chl, che, chv, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Surround Downmix
; const char Parameter613_Message[] = {0x00, 0x06, 0x13, 35, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 9, cha, chc, NO3, UNDERSCORE, chs, chl, che, chv, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // Surround Downmix
; const char Parameter614_Message[] = {0x00, 0x06, 0x14, 29, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 14, cha, chc, NO3, UNDERSCORE, chc, cho, chp, chy, chr, chi, chg, chh, cht, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 							
; // Product ID 
; const char Parameter615_Message[] = {0x00, 0x06, 0x15, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_LINE_ONLY, 5, chL, chI, chN, chE, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response615_Message[] = {0x00, 0x06, 0x15, 5, chL, chI, chN, chE, NULL};
; 
; // Surround Downmix
; const char Parameter616_Message[] = {0x00, 0x06, 0x16, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 19, chE, chx, cht, che, chn, chd, che, chd, SPACE, chb, chi, cht, chs, cht, chr, che, cha, chm, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 
; // Surround Downmix
; const char Parameter617_Message[] = {0x00, 0x06, 0x17, 32, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 17, chP, chr, che, chf, che, chr, chr, che, chd, SPACE, chd, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 7, 0,1};
; 							
; // DIALNORM
; const char Parameter618_Message[] = {0x00, 0x06, 0x18, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cht, F_SLASH, chR, cht, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
; const char Parameter619_Message[] = {0x00, 0x06, 0x19, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cht, F_SLASH, chR, cht, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; // DIALNORM
; const char Parameter61A_Message[] = {0x00, 0x06, 0x1A, 36, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 21, chL, cho, F_SLASH, chR, cho, SPACE, chC, che, chn, cht, che, chr, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							RANGE_CONSTRAINT, 6, 0,0, 0x0, 31, 0,1};
; 
; // Center Downmix
; const char Parameter61B_Message[] = {0x00, 0x06, 0x1B, 49, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_COMBO_BOX, 23, chL, cho, F_SLASH, chR, cho, SPACE, chS, chu, chr, chr, cho, chu, chn, chd, SPACE, chD, cho, chw, chn, chm, chi, chx, NULL, 
; 							CHOICE_CONSTRAINT, 17, 2, 
; 							0x00, 0x00, 5, DASH, NO3, chd, chB, NULL,
; 							0x00, 0x01, 5, DASH, NO6, chd, chB, NULL,
; 							};
; 
; /*// Center Downmix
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
; */			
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
; /*const char Parameter42_Message[] = {0x00, 0x04, 0x02, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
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
; */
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
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO2, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response56_Message[] = {0x00, 0x05, 0x06, 6, chP, chG, chM, SPACE, NO2, NULL};
; 
; // Product ID 
; const char Parameter57_Message[] = {0x00, 0x05, 0x7, 15, 0x02, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_PAGE_TAB, 6, chP, chG, chM, SPACE, NO4, NULL, NULL_CONSTRAINT, 0};
; 
; const char Response57_Message[] = {0x00, 0x05, 0x07, 6, chP, chG, chM, SPACE, NO4, NULL};
;   							
; MultiFrameMessage Parameter28, Parameter22B, Parameter23B, Parameter2E;
; MultiFrameMessage Parameter21A, Parameter21B, Parameter25, Parameter26, Parameter27, Parameter29, Parameter2A, Parameter2D;
; MultiFrameMessage Parameter2B, Parameter2C, Parameter2F, Response2F, Parameter210, Parameter214, Parameter215, Parameter216;
; MultiFrameMessage Parameter61, Parameter62, Parameter63, Parameter64, Parameter65, Parameter66, Parameter67, Parameter611, Parameter612, Parameter613;
; MultiFrameMessage Parameter614, Parameter615, Parameter616, Parameter617, Parameter618, Parameter619, Parameter61A, Parameter61B;
; //MultiFrameMessage Parameter711, Parameter712, Parameter713;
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
	.dbline 626
;  if (parameter_change == NO){
	lds R2,_parameter_change
	tst R2
	breq X16
	xjmp L5
X16:
X0:
	.dbline 626
	.dbline 627
;  	if (aes1_lock != paes1_lock){
	lds R2,_paes1_lock
	lds R3,_aes1_lock
	cp R3,R2
	breq L7
X1:
	.dbline 627
	.dbline 628
;  	   parameter_refresh = AES_LOCK1;
	ldi R24,4
	sts _parameter_refresh,R24
	.dbline 629
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 630
; 	   paes1_lock = aes1_lock;
	mov R2,R3
	sts _paes1_lock,R2
	.dbline 632
; 	   //signal_status_change = YES;
; 	   }
	xjmp L8
L7:
	.dbline 633
;  	else if (aes2_lock != paes2_lock){
	lds R2,_paes2_lock
	lds R3,_aes2_lock
	cp R3,R2
	breq L9
X2:
	.dbline 633
	.dbline 634
;  	   parameter_refresh = AES_LOCK2;
	ldi R24,5
	sts _parameter_refresh,R24
	.dbline 635
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 636
; 	   paes2_lock = aes2_lock;
	mov R2,R3
	sts _paes2_lock,R2
	.dbline 638
; 	   //signal_status_change = YES;
; 	   }
	xjmp L10
L9:
	.dbline 639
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
	.dbline 639
	.dbline 640
; 	   parameter_refresh = SDI_FORMAT;
	ldi R24,1
	sts _parameter_refresh,R24
	.dbline 641
; 	   parameter_change = YES;
	sts _parameter_change,R24
	.dbline 642
; 	   psd = sd;
	lds R2,_sd
	sts _psd,R2
	.dbline 643
; 	   phd = hd;
	lds R2,_hd
	sts _phd,R2
	.dbline 644
; 	   pframe_rate_50 = frame_rate_50;
	lds R2,_frame_rate_50
	sts _pframe_rate_50,R2
	.dbline 645
; 	   pframe_rate_60 = frame_rate_60;
	lds R2,_frame_rate_60
	sts _pframe_rate_60,R2
	.dbline 646
; 	   plock1080 = lock1080;
	lds R2,_lock1080
	sts _plock1080,R2
	.dbline 647
; 	   plock720 = lock720;
	lds R2,_lock720
	sts _plock720,R2
	.dbline 648
; 	   plock60_5994 = lock60_5994;
	lds R2,_lock60_5994
	sts _plock60_5994,R2
	.dbline 649
; 	   } 
	xjmp L12
L11:
	.dbline 650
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
	.dbline 650
	.dbline 651
; 	   parameter_refresh = LINE_NUMBER;
	ldi R24,3
	sts _parameter_refresh,R24
	.dbline 652
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 653
; 	   pline_number_LSB = line_number_LSB;
	lds R2,_line_number_LSB
	sts _pline_number_LSB,R2
	.dbline 654
; 	   pline_number_MSB = line_number_MSB;
	lds R2,_line_number_MSB
	sts _pline_number_MSB,R2
	.dbline 655
; 	   } 
	xjmp L20
L19:
	.dbline 656
; 	else if (pvanc_detected != vanc_detected){
	lds R2,_vanc_detected
	lds R3,_pvanc_detected
	cp R3,R2
	breq L22
X12:
	.dbline 656
	.dbline 657
; 	   parameter_refresh = VANC_DETECTION;
	ldi R24,2
	sts _parameter_refresh,R24
	.dbline 658
; 	   parameter_change = YES;
	ldi R24,1
	sts _parameter_change,R24
	.dbline 659
; 	   pvanc_detected = vanc_detected;
	sts _pvanc_detected,R2
	.dbline 660
; 	   }
	xjmp L23
L22:
	.dbline 723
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
	.dbline 723
	.dbline 724
; 	   if (parameter_refresh >= PARAMETER_MAX)
	lds R24,_parameter_refresh
	cpi R24,5
	brlo L26
X15:
	.dbline 725
; 	   	  parameter_refresh = PARAMETER_MIN;
	ldi R24,1
	sts _parameter_refresh,R24
	xjmp L27
L26:
	.dbline 727
; 	   else
; 	      parameter_refresh++;
	lds R24,_parameter_refresh
	subi R24,255    ; addi 1
	sts _parameter_refresh,R24
L27:
	.dbline 728
; 	   }
L24:
L23:
L20:
L12:
L10:
L8:
	.dbline 729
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
	.dbline 736
; }
;  
; /**************************************************************/
; /******** THIS IS THE SECTION FOR CAN SUBROUTINES *****************/
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 739
;    unsigned char temp;
;    
;    *(Response41_Message + 0) = 0x00;
	clr R2
	sts _Response41_Message,R2
	.dbline 740
;    *(Response41_Message + 1) = 0x04;
	ldi R24,4
	sts _Response41_Message+1,R24
	.dbline 741
;    *(Response41_Message + 2) = 0x01;
	ldi R24,1
	sts _Response41_Message+2,R24
	.dbline 742
;    *(Response41_Message + 3) = 124;
	ldi R24,124
	sts _Response41_Message+3,R24
	.dbline 744
;    
;    *(Response42_Message + 0) = 0x00;
	sts _Response42_Message,R2
	.dbline 745
;    *(Response42_Message + 1) = 0x04;
	ldi R24,4
	sts _Response42_Message+1,R24
	.dbline 746
;    *(Response42_Message + 2) = 0x02;
	ldi R24,2
	sts _Response42_Message+2,R24
	.dbline 747
;    *(Response42_Message + 3) = 124;
	ldi R24,124
	sts _Response42_Message+3,R24
	.dbline 749
;    
;    *(Response43_Message + 0) = 0x00;
	sts _Response43_Message,R2
	.dbline 750
;    *(Response43_Message + 1) = 0x04;
	ldi R24,4
	sts _Response43_Message+1,R24
	.dbline 751
;    *(Response43_Message + 2) = 0x03;
	ldi R24,3
	sts _Response43_Message+2,R24
	.dbline 752
;    *(Response43_Message + 3) = 124;
	ldi R24,124
	sts _Response43_Message+3,R24
	.dbline 754
;    
;    *(Response44_Message + 0) = 0x00;
	sts _Response44_Message,R2
	.dbline 755
;    *(Response44_Message + 1) = 0x04;
	ldi R24,4
	sts _Response44_Message+1,R24
	.dbline 756
;    *(Response44_Message + 2) = 0x04;
	sts _Response44_Message+2,R24
	.dbline 757
;    *(Response44_Message + 3) = 124;
	ldi R24,124
	sts _Response44_Message+3,R24
	.dbline 759
;   
;    *(Response45_Message + 0) = 0x00;
	sts _Response45_Message,R2
	.dbline 760
;    *(Response45_Message + 1) = 0x04;
	ldi R24,4
	sts _Response45_Message+1,R24
	.dbline 761
;    *(Response45_Message + 2) = 0x05;
	ldi R24,5
	sts _Response45_Message+2,R24
	.dbline 762
;    *(Response45_Message + 3) = 124;
	ldi R24,124
	sts _Response45_Message+3,R24
	.dbline 764
;    
;    *(Response46_Message + 0) = 0x00;
	sts _Response46_Message,R2
	.dbline 765
;    *(Response46_Message + 1) = 0x04;
	ldi R24,4
	sts _Response46_Message+1,R24
	.dbline 766
;    *(Response46_Message + 2) = 0x06;
	ldi R24,6
	sts _Response46_Message+2,R24
	.dbline 767
;    *(Response46_Message + 3) = 124;
	ldi R24,124
	sts _Response46_Message+3,R24
	.dbline 769
;    
;    *(Response47_Message + 0) = 0x00;
	sts _Response47_Message,R2
	.dbline 770
;    *(Response47_Message + 1) = 0x04;
	ldi R24,4
	sts _Response47_Message+1,R24
	.dbline 771
;    *(Response47_Message + 2) = 0x07;
	ldi R24,7
	sts _Response47_Message+2,R24
	.dbline 772
;    *(Response47_Message + 3) = 124;
	ldi R24,124
	sts _Response47_Message+3,R24
	.dbline 776
;   
;    //*(ParamBoardRev_Message+8) = board_revision;
;       
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 777
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 778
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
	.dbline 780
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 781
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 782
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
	.dbline 784
; 
;    temp = sizeof(MenuName0_Message);
	ldi R20,18
	.dbline 785
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 786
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
	.dbline 788
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,13
	.dbline 789
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 790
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
	.dbline 813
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
; /*#ifdef RAW_DATA
;    temp = sizeof(MenuName5_Message);
;    MenuName5.length = temp;
;    MenuName5.CRC = getMessageCrc(MenuName5_Message, MenuName5.length, 0);
; #endif
;   */
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 814
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 815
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
	.dbline 817
; 
;    temp = sizeof(Menu0OID_Message);
	ldi R20,18
	.dbline 818
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 819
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
	.dbline 821
; 
;    WDR();
	wdr
	.dbline 823
;    
;    temp = sizeof(Menu1OID_Message);
	ldi R20,20
	.dbline 824
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 825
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
	.dbline 827
; 
;    temp = sizeof(Menu2OID_Message);
	ldi R20,68
	.dbline 828
;    Menu2OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu2OID+1,R3
	sts _Menu2OID,R2
	.dbline 829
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
	.dbline 851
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
; /*#ifdef RAW_DATA
;    temp = sizeof(Menu6OID_Message);
;    Menu6OID.length = temp;
;    Menu6OID.CRC = getMessageCrc(Menu6OID_Message, Menu6OID.length, 0);
; #endif   
;    */
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,137
	.dbline 852
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 853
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
	.dbline 855
;    
;    temp = sizeof(Parameter21A_Message);
	ldi R20,139
	.dbline 856
;    Parameter21A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter21A+1,R3
	sts _Parameter21A,R2
	.dbline 857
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
	.dbline 871
;    
; /*   temp = sizeof(Parameter21B_Message);
;    Parameter21B.length = temp;
;    Parameter21B.CRC = getMessageCrc(Parameter21B_Message, Parameter21B.length, 0);
; 
;    temp = sizeof(Parameter22A_Message);
;    Parameter22A.length = temp;
;    Parameter22A.CRC = getMessageCrc(Parameter22A_Message, Parameter22A.length, 0);
;    
;    temp = sizeof(Parameter23A_Message);
;    Parameter23A.length = temp;
;    Parameter23A.CRC = getMessageCrc(Parameter23A_Message, Parameter23A.length, 0);
; */   
;    temp = sizeof(Parameter22B_Message);
	ldi R20,99
	.dbline 872
;    Parameter22B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter22B+1,R3
	sts _Parameter22B,R2
	.dbline 873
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
	.dbline 875
;    
;    temp = sizeof(Parameter23B_Message);
	.dbline 876
;    Parameter23B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter23B+1,R3
	sts _Parameter23B,R2
	.dbline 877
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
	.dbline 883
;    
; /*   temp = sizeof(Parameter24_Message);
;    Parameter24.length = temp;
;    Parameter24.CRC = getMessageCrc(Parameter24_Message, Parameter24.length, 0);
; */   
;    temp = sizeof(Parameter2D_Message);
	ldi R20,47
	.dbline 884
;    Parameter2D.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2D+1,R3
	sts _Parameter2D,R2
	.dbline 885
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
	.dbline 887
;    
;    WDR();
	wdr
	.dbline 889
;    
;    temp = sizeof(Parameter2E_Message);
	ldi R20,36
	.dbline 890
;    Parameter2E.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2E+1,R3
	sts _Parameter2E,R2
	.dbline 891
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
	.dbline 934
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
	.dbline 940
; #ifndef RAW_DATA
;    temp = sizeof(Parameter32_Message);
;    Parameter32.length = temp;
;    Parameter32.CRC = getMessageCrc(Parameter32_Message, Parameter32.length, 0);
; #endif  
;    WDR();
	wdr
	.dbline 974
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
	.dbline 975
;    Parameter2F.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2F+1,R3
	sts _Parameter2F,R2
	.dbline 976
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
	.dbline 978
;   
;    temp = sizeof(Response2F_Message);
	ldi R20,27
	.dbline 979
;    Response2F.length = temp;
	mov R2,R20
	clr R3
	sts _Response2F+1,R3
	sts _Response2F,R2
	.dbline 980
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
	.dbline 982
; 
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 983
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 984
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
	.dbline 986
;    
;    temp = sizeof(ParameterName_Message);
	ldi R20,18
	.dbline 987
;    ParameterName.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterName+1,R3
	sts _ParameterName,R2
	.dbline 988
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
	.dbline 990
;    
;    WDR();
	wdr
	.dbline 992
;    
;    temp = sizeof(ParamWebsite_Message);
	ldi R20,22
	.dbline 993
;    ParamWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParamWebsite+1,R3
	sts _ParamWebsite,R2
	.dbline 994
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
	.dbline 996
;    
;    temp = sizeof(ParameterWebsite_Message);
	ldi R20,21
	.dbline 997
;    ParameterWebsite.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterWebsite+1,R3
	sts _ParameterWebsite,R2
	.dbline 998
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
	.dbline 1000
;    
;    WDR();
	wdr
	.dbline 1002
;    
;    temp = sizeof(ParamName_Message);
	ldi R20,54
	.dbline 1003
;    ParamName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamName+1,R3
	sts _ParamName,R2
	.dbline 1004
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
	.dbline 1010
;    
; /*   temp = sizeof(ParameterBoard_Message);
;    ParameterBoard.length = temp;
;    ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
;    */
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 1011
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 1012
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
	.dbline 1014
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,22
	.dbline 1015
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 1016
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
	.dbline 1018
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,12
	.dbline 1019
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 1020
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
	.dbline 1022
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 1023
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 1024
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
	.dbline 1030
;    
; /*   temp = sizeof(ParamBoardRev_Message);
;    ParamBoardRev.length = temp;
;    ParamBoardRev.CRC = getMessageCrc1(ParamBoardRev_Message, ParamBoardRev.length, 0);
;   	*/
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 1031
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 1032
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
	.dbline 1034
;    
;    temp = sizeof(Parameter210_Message);
	ldi R20,235
	.dbline 1035
;    Parameter210.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter210+1,R3
	sts _Parameter210,R2
	.dbline 1036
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
	.dbline 1038
; 
;    temp = sizeof(Parameter214_Message);
	ldi R20,40
	.dbline 1039
;    Parameter214.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter214+1,R3
	sts _Parameter214,R2
	.dbline 1040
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
	.dbline 1042
; 
;    temp = sizeof(Parameter215_Message);
	ldi R20,31
	.dbline 1043
;    Parameter215.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter215+1,R3
	sts _Parameter215,R2
	.dbline 1044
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
	.dbline 1046
;    
;    temp = sizeof(Parameter216_Message);
	ldi R20,33
	.dbline 1047
;    Parameter216.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter216+1,R3
	sts _Parameter216,R2
	.dbline 1048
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
	.dbline 1050
; ///6
;    temp = sizeof(Parameter61_Message);
	ldi R20,30
	.dbline 1051
;    Parameter61.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter61+1,R3
	sts _Parameter61,R2
	.dbline 1052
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
	.dbline 1054
; 
;    temp = sizeof(Parameter62_Message);
	ldi R20,32
	.dbline 1055
;    Parameter62.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter62+1,R3
	sts _Parameter62,R2
	.dbline 1056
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
	.dbline 1058
; 
;    temp = sizeof(Parameter63_Message);
	ldi R20,30
	.dbline 1059
;    Parameter63.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter63+1,R3
	sts _Parameter63,R2
	.dbline 1060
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
	.dbline 1062
; 
;    temp = sizeof(Parameter64_Message);
	ldi R20,31
	.dbline 1063
;    Parameter64.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter64+1,R3
	sts _Parameter64,R2
	.dbline 1064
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
	.dbline 1066
; 
;    temp = sizeof(Parameter65_Message);
	ldi R20,29
	.dbline 1067
;    Parameter65.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter65+1,R3
	sts _Parameter65,R2
	.dbline 1068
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
	.dbline 1070
; 
;    temp = sizeof(Parameter66_Message);
	ldi R20,32
	.dbline 1071
;    Parameter66.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter66+1,R3
	sts _Parameter66,R2
	.dbline 1072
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
	.dbline 1074
; 
;    temp = sizeof(Parameter67_Message);
	.dbline 1075
;    Parameter67.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter67+1,R3
	sts _Parameter67,R2
	.dbline 1076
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
	.dbline 1078
; 
;    temp = sizeof(Parameter611_Message);
	.dbline 1079
;    Parameter611.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter611+1,R3
	sts _Parameter611,R2
	.dbline 1080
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
	.dbline 1082
; 
;    temp = sizeof(Parameter612_Message);
	ldi R20,39
	.dbline 1083
;    Parameter612.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter612+1,R3
	sts _Parameter612,R2
	.dbline 1084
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
	.dbline 1086
;    
;    temp = sizeof(Parameter613_Message);
	.dbline 1087
;    Parameter613.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter613+1,R3
	sts _Parameter613,R2
	.dbline 1088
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
	.dbline 1090
;    
;    temp = sizeof(Parameter614_Message);
	ldi R20,33
	.dbline 1091
;    Parameter614.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter614+1,R3
	sts _Parameter614,R2
	.dbline 1092
;    Parameter614.CRC = getMessageCrc(Parameter614_Message, Parameter614.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter614
	lds R19,_Parameter614+1
	ldi R16,<_Parameter614_Message
	ldi R17,>_Parameter614_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter614+2+1,R11
	sts _Parameter614+2,R10
	.dbline 1094
; 
;    temp = sizeof(Parameter615_Message);
	ldi R20,18
	.dbline 1095
;    Parameter615.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter615+1,R3
	sts _Parameter615,R2
	.dbline 1096
;    Parameter615.CRC = getMessageCrc(Parameter615_Message, Parameter615.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter615
	lds R19,_Parameter615+1
	ldi R16,<_Parameter615_Message
	ldi R17,>_Parameter615_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter615+2+1,R11
	sts _Parameter615+2,R10
	.dbline 1098
;    
;    temp = sizeof(Parameter616_Message);
	ldi R20,38
	.dbline 1099
;    Parameter616.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter616+1,R3
	sts _Parameter616,R2
	.dbline 1100
;    Parameter616.CRC = getMessageCrc(Parameter616_Message, Parameter616.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter616
	lds R19,_Parameter616+1
	ldi R16,<_Parameter616_Message
	ldi R17,>_Parameter616_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter616+2+1,R11
	sts _Parameter616+2,R10
	.dbline 1102
;   
;    temp = sizeof(Parameter617_Message);
	ldi R20,37
	.dbline 1103
;    Parameter617.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter617+1,R3
	sts _Parameter617,R2
	.dbline 1104
;    Parameter617.CRC = getMessageCrc(Parameter617_Message, Parameter617.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter617
	lds R19,_Parameter617+1
	ldi R16,<_Parameter617_Message
	ldi R17,>_Parameter617_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter617+2+1,R11
	sts _Parameter617+2,R10
	.dbline 1106
;    
;    temp = sizeof(Parameter618_Message);
	ldi R20,40
	.dbline 1107
;    Parameter618.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter618+1,R3
	sts _Parameter618,R2
	.dbline 1108
;    Parameter618.CRC = getMessageCrc(Parameter618_Message, Parameter618.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter618
	lds R19,_Parameter618+1
	ldi R16,<_Parameter618_Message
	ldi R17,>_Parameter618_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter618+2+1,R11
	sts _Parameter618+2,R10
	.dbline 1110
; 
;    temp = sizeof(Parameter619_Message);
	ldi R20,53
	.dbline 1111
;    Parameter619.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter619+1,R3
	sts _Parameter619,R2
	.dbline 1112
;    Parameter619.CRC = getMessageCrc(Parameter619_Message, Parameter619.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter619
	lds R19,_Parameter619+1
	ldi R16,<_Parameter619_Message
	ldi R17,>_Parameter619_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter619+2+1,R11
	sts _Parameter619+2,R10
	.dbline 1114
;    
;    temp = sizeof(Parameter61A_Message);
	ldi R20,40
	.dbline 1115
;    Parameter61A.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter61A+1,R3
	sts _Parameter61A,R2
	.dbline 1116
;    Parameter61A.CRC = getMessageCrc(Parameter61A_Message, Parameter61A.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter61A
	lds R19,_Parameter61A+1
	ldi R16,<_Parameter61A_Message
	ldi R17,>_Parameter61A_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter61A+2+1,R11
	sts _Parameter61A+2,R10
	.dbline 1118
; 
;    temp = sizeof(Parameter61B_Message);
	ldi R20,53
	.dbline 1119
;    Parameter61B.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter61B+1,R3
	sts _Parameter61B,R2
	.dbline 1120
;    Parameter61B.CRC = getMessageCrc(Parameter61B_Message, Parameter61B.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter61B
	lds R19,_Parameter61B+1
	ldi R16,<_Parameter61B_Message
	ldi R17,>_Parameter61B_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter61B+2+1,R11
	sts _Parameter61B+2,R10
	.dbline 1177
; 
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
	.dbline 1178
;    Parameter41.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter41+1,R3
	sts _Parameter41,R2
	.dbline 1179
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
	.dbline 1205
; 
; /*   temp = sizeof(Parameter42_Message);
;    Parameter42.length = temp;
;    Parameter42.CRC = getMessageCrc(Parameter42_Message, Parameter42.length, 0);
; 
;    temp = sizeof(Parameter43_Message);
;    Parameter43.length = temp;
;    Parameter43.CRC = getMessageCrc(Parameter43_Message, Parameter43.length, 0);
; 
;    temp = sizeof(Parameter44_Message);
;    Parameter44.length = temp;
;    Parameter44.CRC = getMessageCrc(Parameter44_Message, Parameter44.length, 0);
; 
;    temp = sizeof(Parameter45_Message);
;    Parameter45.length = temp;
;    Parameter45.CRC = getMessageCrc(Parameter45_Message, Parameter45.length, 0);
; 
;    temp = sizeof(Parameter46_Message);
;    Parameter46.length = temp;
;    Parameter46.CRC = getMessageCrc(Parameter46_Message, Parameter46.length, 0);
; 
;    temp = sizeof(Parameter47_Message);
;    Parameter47.length = temp;
;    Parameter47.CRC = getMessageCrc(Parameter47_Message, Parameter47.length, 0);
; */
;    temp = sizeof(Response41_Message);
	ldi R20,128
	.dbline 1206
;    Response41.length = temp;
	mov R2,R20
	clr R3
	sts _Response41+1,R3
	sts _Response41,R2
	.dbline 1207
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
	.dbline 1209
; 
;    temp = sizeof(Response42_Message);
	.dbline 1210
;    Response42.length = temp;
	mov R2,R20
	clr R3
	sts _Response42+1,R3
	sts _Response42,R2
	.dbline 1211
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
	.dbline 1213
; 
;    temp = sizeof(Response43_Message);
	.dbline 1214
;    Response43.length = temp;
	mov R2,R20
	clr R3
	sts _Response43+1,R3
	sts _Response43,R2
	.dbline 1215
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
	.dbline 1217
;    
;    temp = sizeof(Response44_Message);
	.dbline 1218
;    Response44.length = temp;
	mov R2,R20
	clr R3
	sts _Response44+1,R3
	sts _Response44,R2
	.dbline 1219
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
	.dbline 1221
; 
;    temp = sizeof(Response45_Message);
	.dbline 1222
;    Response45.length = temp;
	mov R2,R20
	clr R3
	sts _Response45+1,R3
	sts _Response45,R2
	.dbline 1223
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
	.dbline 1225
; 
;    temp = sizeof(Response46_Message);
	.dbline 1226
;    Response46.length = temp;
	mov R2,R20
	clr R3
	sts _Response46+1,R3
	sts _Response46,R2
	.dbline 1227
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
	.dbline 1229
;    
;    temp = sizeof(Response47_Message);
	.dbline 1230
;    Response47.length = temp;
	mov R2,R20
	clr R3
	sts _Response47+1,R3
	sts _Response47,R2
	.dbline 1231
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
	.dbline 1235
;    
; #endif
; 
;    temp = sizeof(Parameter51_Message);
	ldi R20,22
	.dbline 1236
;    Parameter51.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter51+1,R3
	sts _Parameter51,R2
	.dbline 1237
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
	.dbline 1239
; 
;    temp = sizeof(Response51_Message);
	ldi R20,13
	.dbline 1240
;    Response51.length = temp;
	mov R2,R20
	clr R3
	sts _Response51+1,R3
	sts _Response51,R2
	.dbline 1241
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
	.dbline 1243
; 
;    temp = sizeof(Parameter52_Message);
	ldi R20,19
	.dbline 1244
;    Parameter52.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter52+1,R3
	sts _Parameter52,R2
	.dbline 1245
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
	.dbline 1247
; 
;    temp = sizeof(Response52_Message);
	ldi R20,10
	.dbline 1248
;    Response52.length = temp;
	mov R2,R20
	clr R3
	sts _Response52+1,R3
	sts _Response52,R2
	.dbline 1249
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
	.dbline 1251
; 
;    temp = sizeof(Parameter53_Message);
	ldi R20,21
	.dbline 1252
;    Parameter53.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter53+1,R3
	sts _Parameter53,R2
	.dbline 1253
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
	.dbline 1255
; 
;    temp = sizeof(Response53_Message);
	ldi R20,12
	.dbline 1256
;    Response53.length = temp;
	mov R2,R20
	clr R3
	sts _Response53+1,R3
	sts _Response53,R2
	.dbline 1257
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
	.dbline 1259
; 
;    temp = sizeof(Parameter54_Message);
	ldi R20,19
	.dbline 1260
;    Parameter54.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter54+1,R3
	sts _Parameter54,R2
	.dbline 1261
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
	.dbline 1263
; 
;    temp = sizeof(Response54_Message);
	ldi R20,10
	.dbline 1264
;    Response54.length = temp;
	mov R2,R20
	clr R3
	sts _Response54+1,R3
	sts _Response54,R2
	.dbline 1265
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
	.dbline 1267
; 
;    temp = sizeof(Parameter55_Message);
	ldi R20,19
	.dbline 1268
;    Parameter55.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter55+1,R3
	sts _Parameter55,R2
	.dbline 1269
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
	.dbline 1271
; 
;    temp = sizeof(Response55_Message);
	ldi R20,10
	.dbline 1272
;    Response55.length = temp;
	mov R2,R20
	clr R3
	sts _Response55+1,R3
	sts _Response55,R2
	.dbline 1273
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
	.dbline 1275
; 
;    temp = sizeof(Parameter56_Message);
	ldi R20,19
	.dbline 1276
;    Parameter56.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter56+1,R3
	sts _Parameter56,R2
	.dbline 1277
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
	.dbline 1279
; 
;    temp = sizeof(Response56_Message);
	ldi R20,10
	.dbline 1280
;    Response56.length = temp;
	mov R2,R20
	clr R3
	sts _Response56+1,R3
	sts _Response56,R2
	.dbline 1281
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
	.dbline 1283
; 
;    temp = sizeof(Parameter57_Message);
	ldi R20,19
	.dbline 1284
;    Parameter57.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter57+1,R3
	sts _Parameter57,R2
	.dbline 1285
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
	.dbline 1287
; 
;    temp = sizeof(Response57_Message);
	ldi R20,10
	.dbline 1288
;    Response57.length = temp;
	mov R2,R20
	clr R3
	sts _Response57+1,R3
	sts _Response57,R2
	.dbline 1289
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
	.dbline 1294
; 
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 1295
;  if (completed_CAN_tx == YES){//if (allow_tx == NO){
	lds R24,_completed_CAN_tx
	cpi R24,1
	breq X51
	xjmp L121
X51:
X17:
	.dbline 1295
	.dbline 1296
; 	   completed_CAN_tx = NO; //allow_tx = YES;
	clr R2
	sts _completed_CAN_tx,R2
	.dbline 1297
; 	   if ((frame_count == 0) && (start_parameter_dump == NO)){
	lds R2,_frame_count
	tst R2
	brne L123
X18:
	lds R2,_start_parameter_dump
	tst R2
	brne L123
X19:
	.dbline 1297
	.dbline 1299
; 	   	  //COM_ACTIVITY_LED_ON;
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 1300
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1302
; 			
; 		  message_type_response = CANMSG_TRAP;
	ldi R24,17
	sts _message_type_response,R24
	.dbline 1303
; 		  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1304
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
	.dbline 1306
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
	.dbline 1309
; 		  //start_parameter_dump = YES;
; 		  
; 		  CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1310
; 	   	  time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1311
; 	   	  }
	xjmp L122
L123:
	.dbline 1312
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X52
	xjmp L126
X52:
X20:
	.dbline 1312
	.dbline 1313
; 	   		COM_ACTIVITY_LED_ON;
	sbi 0x14,3
	.dbline 1314
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 1316
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1317
; 			if (parameter_refresh == AES_LOCK1){ 
	lds R24,_parameter_refresh
	cpi R24,4
	breq X53
	xjmp L128
X53:
X21:
	.dbline 1317
	.dbline 1318
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1320
; 	   		   //message_type_response = CANMSG_TRAP;
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1321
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
	.dbline 1323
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
	.dbline 1324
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
	.dbline 1326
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
	.dbline 1328
; 		 	   // value
; 		 	   if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L137
X22:
	.dbline 1328
	.dbline 1329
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
	.dbline 1330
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
	.dbline 1331
; 			   	  	 }
	xjmp L129
L137:
	.dbline 1332
; 			   	  else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L143
X23:
	.dbline 1332
	.dbline 1333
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
	.dbline 1334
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
	.dbline 1335
; 			   	  	   }
	xjmp L129
L143:
	.dbline 1336
; 			   	  else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L149
X24:
	.dbline 1336
	.dbline 1337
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
	.dbline 1338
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
	.dbline 1339
; 			   	  	   }
	xjmp L129
L149:
	.dbline 1340
; 			   	  else{
	.dbline 1341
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
	.dbline 1342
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
	.dbline 1343
; 			   	  	   }
	.dbline 1344
; 			   }
	xjmp L129
L128:
	.dbline 1346
; 			
; 			else if (parameter_refresh == AES_LOCK2){ 
	lds R24,_parameter_refresh
	cpi R24,5
	breq X54
	xjmp L159
X54:
X25:
	.dbline 1346
	.dbline 1347
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1348
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1349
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
	.dbline 1351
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
	.dbline 1352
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
	.dbline 1354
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
	.dbline 1356
; 		 	   // value
; 		 	   if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L168
X26:
	.dbline 1356
	.dbline 1357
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
	.dbline 1358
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
	.dbline 1359
; 			   	  	 }
	xjmp L160
L168:
	.dbline 1360
; 			   	  else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L174
X27:
	.dbline 1360
	.dbline 1361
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
	.dbline 1362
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
	.dbline 1363
; 			   	  	   }
	xjmp L160
L174:
	.dbline 1364
; 			   	  else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L180
X28:
	.dbline 1364
	.dbline 1365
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
	.dbline 1366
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
	.dbline 1367
; 			   	  	   }
	xjmp L160
L180:
	.dbline 1368
; 			   	  else{
	.dbline 1369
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
	.dbline 1370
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
	.dbline 1371
; 			   	  	   }
	.dbline 1372
; 			   }
	xjmp L160
L159:
	.dbline 1562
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
	breq X55
	xjmp L190
X55:
X29:
	.dbline 1562
	.dbline 1563
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1564
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1565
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
	.dbline 1567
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
	.dbline 1568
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
	.dbline 1570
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
	.dbline 1572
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
	.dbline 1573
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
	.dbline 1574
; 			   }
	xjmp L191
L190:
	.dbline 1575
; 		   else if (parameter_refresh == VANC_DETECTION){ 
	lds R24,_parameter_refresh
	cpi R24,2
	breq X56
	xjmp L203
X56:
X30:
	.dbline 1575
	.dbline 1576
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1577
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1578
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
	.dbline 1580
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
	.dbline 1581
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
	.dbline 1583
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
	.dbline 1585
; 		 	   // value
; 		 	   if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L212
X31:
	.dbline 1585
	.dbline 1586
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
	.dbline 1587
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
	.dbline 1588
; 			   	  }
	xjmp L204
L212:
	.dbline 1589
; 			   else{ 
	.dbline 1590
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
	.dbline 1591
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
	.dbline 1592
; 			   	  }
	.dbline 1593
; 			   }
	xjmp L204
L203:
	.dbline 1595
; 			
; 	       else if (parameter_refresh == SDI_FORMAT){ 
	lds R24,_parameter_refresh
	cpi R24,1
	breq X57
	xjmp L222
X57:
X32:
	.dbline 1595
	.dbline 1596
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1597
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1598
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
	.dbline 1600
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
	.dbline 1601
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
	.dbline 1603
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
	.dbline 1605
; 		 	   // value
; 		 	   if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L231
X33:
	.dbline 1605
	.dbline 1607
; 			   	  //if (sdi_alarm == YES){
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
	.dbline 1608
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
	.dbline 1614
; 				  	/* }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L223
L231:
	.dbline 1615
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X58
	xjmp L237
X58:
X34:
	.dbline 1615
	.dbline 1621
; /*			   	  if (sdi_alarm == NO){
; 				  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X59
	xjmp L239
X59:
X35:
	.dbline 1621
	.dbline 1622
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L241
X36:
	.dbline 1622
	.dbline 1623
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
	.dbline 1624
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
	.dbline 1625
; 				  	 	}
	xjmp L223
L241:
	.dbline 1626
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L247
X37:
	lds R2,_lock60_5994
	tst R2
	brne L247
X38:
	.dbline 1626
	.dbline 1627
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
	.dbline 1628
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
	.dbline 1629
; 				  	 	  }
	xjmp L223
L247:
	.dbline 1630
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X60
	xjmp L223
X60:
X39:
	lds R24,_lock60_5994
	cpi R24,1
	breq X61
	xjmp L223
X61:
X40:
	.dbline 1630
	.dbline 1631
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
	.dbline 1632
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
	.dbline 1633
; 				  	 	  }
	.dbline 1634
; 			   	  	 }
	xjmp L223
L239:
	.dbline 1635
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X62
	xjmp L259
X62:
X41:
	.dbline 1635
	.dbline 1636
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L261
X42:
	lds R2,_lock60_5994
	tst R2
	brne L261
X43:
	.dbline 1636
	.dbline 1637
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
	.dbline 1638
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
	.dbline 1639
; 				  	 	}
	xjmp L223
L261:
	.dbline 1640
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X63
	xjmp L223
X63:
X44:
	lds R24,_lock60_5994
	cpi R24,1
	breq X64
	xjmp L223
X64:
X45:
	.dbline 1640
	.dbline 1641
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
	.dbline 1642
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
	.dbline 1643
; 				  	 	}
	.dbline 1644
; 			   	  	 }
	xjmp L223
L259:
	.dbline 1645
; 				  else{
	.dbline 1646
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
	.dbline 1647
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
	.dbline 1648
; 				  	 }	
	.dbline 1650
; 				  //}
; 				  }
	xjmp L223
L237:
	.dbline 1651
; 			   else{
	.dbline 1653
; 			     // if (sdi_alarm == YES){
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
	.dbline 1654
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
	.dbline 1660
; 				 /* 	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 1661
; 			   }
	xjmp L223
L222:
	.dbline 1662
; 		    else if (parameter_refresh == SIGNAL_STATUS){
	lds R2,_parameter_refresh
	tst R2
	breq X65
	xjmp L281
X65:
X46:
	.dbline 1662
	.dbline 1663
; 		 		 message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1664
; 	   		   	 length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1665
; 		 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1666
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
	.dbline 1668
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
	.dbline 1669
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
	.dbline 1671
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
	.dbline 1673
; 		 		 // value
; 		 		 if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L290
X47:
	.dbline 1673
	.dbline 1674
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
	.dbline 1675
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
	.dbline 1676
; 			   	 	}
	xjmp L291
L290:
	.dbline 1677
; 				 else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L296
X48:
	.dbline 1677
	.dbline 1678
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
	.dbline 1679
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
	.dbline 1680
; 			   	 	}
	xjmp L297
L296:
	.dbline 1681
; 				 else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L302
X49:
	.dbline 1681
	.dbline 1682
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
	.dbline 1683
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
	.dbline 1684
; 			   	 	}
	xjmp L303
L302:
	.dbline 1685
; 				 else{
	.dbline 1686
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
	.dbline 1687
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
	.dbline 1688
; 			   	 	}
L303:
L297:
L291:
	.dbline 1689
; 			     }
L281:
L223:
L204:
L191:
L160:
L129:
	.dbline 1691
; 			
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1692
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1694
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
	.dbline 1696
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1697
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1700
; 	   
; 	   		
; 			}
	xjmp L122
L126:
	.dbline 1701
; 		else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L122
X50:
	.dbline 1701
	.dbline 1702
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1704
; 			
; 			CANTX(MOB_buffer_free);
	lds R16,_MOB_buffer_free
	xcall _CANTX
	.dbline 1705
; 	   		time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1707
; 	   
; 			}
	.dbline 1709
; 	   
; 	}
	xjmp L122
L121:
	.dbline 1710
;  else{
	.dbline 1711
;  	 time_elasped = 0;
	ldi R24,0
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _time_elasped+1,R25
	sts _time_elasped,R24
	sts _time_elasped+2+1,R27
	sts _time_elasped+2,R26
	.dbline 1712
; 	 COM_ACTIVITY_LED_OFF;
	cbi 0x14,3
	.dbline 1713
; 	 }
L122:
	.dbline -2
L120:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
	.area  func_lit(rom, con, rel)
L2624:
	.word `L2615
	.word `L315
	.word `L318
	.word `L325
	.word `L333
	.word `L315
	.word `L581
	.word `L2190
	.word `L315
	.word `L315
	.word `L315
	.word `L315
	.word `L315
	.word `L2541
	.word `L2551
	.word `L2575
	.word `L2595
	.word `L315
	.word `L315
	.word `L2617
	.word `L2619
	.word `L2621
	.area text(rom, con, rel)
;              i -> <dead>
;           temp -> R20,R21
;      MOB_index -> R10
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset303C
	mov R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 1717
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1721
;  unsigned int temp;
;  unsigned int i;
;   
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1722
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brge X399
	xjmp L315
X399:
X66:
	ldi R24,88
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X400
	xjmp L315
X400:
X67:
	ldi R24,<L2624
	ldi R25,>L2624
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
X68:
	.dbfile H:\OPENGE~1\M62XX\M6205\Software\m6205c\atmel\RAWDAT~1\Dashboard.c
	.dbline 1722
L318:
	.dbline 1724
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1725
; 		 start_parameter_dump = YES;
	ldi R24,1
	sts _start_parameter_dump,R24
	.dbline 1726
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1727
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1730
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
	.dbline 1732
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
	.dbline 1733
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
	.dbline 1736
; 		 //MOb_buffer[MOB_buffer_free].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L316
L325:
	.dbline 1738
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1740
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
	brne L326
X69:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L326
X70:
	.dbline 1740
	.dbline 1741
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
	.dbline 1742
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1743
; 			}
	xjmp L316
L326:
	.dbline 1744
; 		 else{
	.dbline 1746
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 1747
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1749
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
	.dbline 1750
; 		 	 }
	.dbline 1751
; 		 break;
	xjmp L316
L333:
	.dbline 1753
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1754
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
	brne L334
X71:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L334
X72:
	.dbline 1754
	.dbline 1755
; 		 	frame_count = MultiFrameMessageTransmission(Parameter22B, Parameter22B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter22B_Message
	ldi R19,>_Parameter22B_Message
	ldi R24,<_Parameter22B
	ldi R25,>_Parameter22B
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
	.dbline 1756
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1757
; 		 	}
	xjmp L316
L334:
	.dbline 1758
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
	brne L340
X73:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L340
X74:
	.dbline 1758
	.dbline 1759
; 		 	frame_count = MultiFrameMessageTransmission(Parameter23B, Parameter23B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter23B_Message
	ldi R19,>_Parameter23B_Message
	ldi R24,<_Parameter23B
	ldi R25,>_Parameter23B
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
	.dbline 1760
; 			mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1761
; 		 	}
	xjmp L316
L340:
	.dbline 1762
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
	brne L346
X75:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L346
X76:
	.dbline 1762
	.dbline 1764
; //		 	if (sdi_alarm == YES){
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
	.dbline 1765
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1771
; /*			   }
; 			else{
; 			   frame_count = MultiFrameMessageTransmission(Parameter21B, Parameter21B_Message, frame_count);
; 		 	   mob_temp = MOB_index;
; 			   }*/
; 		 	}
	xjmp L316
L346:
	.dbline 1808
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter24, Parameter24_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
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
	brne L352
X77:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	brne L352
X78:
	.dbline 1808
	.dbline 1809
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
	.dbline 1810
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1811
; 		 	}
	xjmp L316
L352:
	.dbline 1812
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
	brne L358
X79:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L358
X80:
	.dbline 1812
	.dbline 1813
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
	.dbline 1814
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1815
; 		 	}
	xjmp L316
L358:
	.dbline 1817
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
	brne L364
X81:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L364
X82:
	.dbline 1817
	.dbline 1818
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
	.dbline 1819
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1820
; 		 	}
	xjmp L316
L364:
	.dbline 1821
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
	brne L370
X83:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L370
X84:
	.dbline 1821
	.dbline 1822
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
	.dbline 1823
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1824
; 		 	}
	xjmp L316
L370:
	.dbline 1826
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
	brne L376
X85:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L376
X86:
	.dbline 1826
	.dbline 1827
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
	.dbline 1828
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1829
; 		 	}
	xjmp L316
L376:
	.dbline 1830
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
	brne L382
X87:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L382
X88:
	.dbline 1830
	.dbline 1831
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
	.dbline 1832
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1833
; 		 	}
	xjmp L316
L382:
	.dbline 1834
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
	brne L388
X89:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L388
X90:
	.dbline 1834
	.dbline 1835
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
	.dbline 1836
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1837
; 		 	}
	xjmp L316
L388:
	.dbline 1838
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
	brne L394
X91:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L394
X92:
	.dbline 1838
	.dbline 1839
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
	.dbline 1840
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1841
; 		 	}
	xjmp L316
L394:
	.dbline 1842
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
	brne L400
X93:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L400
X94:
	.dbline 1842
	.dbline 1843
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
	.dbline 1844
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1845
; 		 	}
	xjmp L316
L400:
	.dbline 1846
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
	brne L406
X95:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L406
X96:
	.dbline 1846
	.dbline 1847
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
	.dbline 1848
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1849
; 		 	}
	xjmp L316
L406:
	.dbline 1850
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
	brne L412
X97:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L412
X98:
	.dbline 1850
	.dbline 1851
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
	.dbline 1852
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1853
; 		 	}
	xjmp L316
L412:
	.dbline 1854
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
	brne L418
X99:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	brne L418
X100:
	.dbline 1854
	.dbline 1855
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
	.dbline 1856
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1857
; 		 	}
	xjmp L316
L418:
	.dbline 1858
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
	brne L424
X101:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	brne L424
X102:
	.dbline 1858
	.dbline 1859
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
	.dbline 1860
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1861
; 		 	}
	xjmp L316
L424:
	.dbline 1862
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
	brne L430
X103:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	brne L430
X104:
	.dbline 1862
	.dbline 1863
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
	.dbline 1864
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1865
; 		 	}
	xjmp L316
L430:
	.dbline 1866
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){ 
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
	brne L436
X105:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	brne L436
X106:
	.dbline 1866
	.dbline 1867
; 		 	frame_count = MultiFrameMessageTransmission(Parameter614, Parameter614_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter614_Message
	ldi R19,>_Parameter614_Message
	ldi R24,<_Parameter614
	ldi R25,>_Parameter614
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
	.dbline 1868
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1869
; 		 	}
	xjmp L316
L436:
	.dbline 1870
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){ 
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
	brne L442
X107:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	brne L442
X108:
	.dbline 1870
	.dbline 1871
; 		 	frame_count = MultiFrameMessageTransmission(Parameter615, Parameter615_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter615_Message
	ldi R19,>_Parameter615_Message
	ldi R24,<_Parameter615
	ldi R25,>_Parameter615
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
	.dbline 1872
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1873
; 		 	}
	xjmp L316
L442:
	.dbline 1874
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){ 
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
	brne L448
X109:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	brne L448
X110:
	.dbline 1874
	.dbline 1875
; 		 	frame_count = MultiFrameMessageTransmission(Parameter616, Parameter616_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter616_Message
	ldi R19,>_Parameter616_Message
	ldi R24,<_Parameter616
	ldi R25,>_Parameter616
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
	.dbline 1876
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1877
; 		 	}
	xjmp L316
L448:
	.dbline 1878
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){ 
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
	brne L454
X111:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	brne L454
X112:
	.dbline 1878
	.dbline 1879
; 		 	frame_count = MultiFrameMessageTransmission(Parameter617, Parameter617_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter617_Message
	ldi R19,>_Parameter617_Message
	ldi R24,<_Parameter617
	ldi R25,>_Parameter617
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
	.dbline 1880
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1881
; 		 	}
	xjmp L316
L454:
	.dbline 1882
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){ 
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
	brne L460
X113:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	brne L460
X114:
	.dbline 1882
	.dbline 1883
; 		 	frame_count = MultiFrameMessageTransmission(Parameter618, Parameter618_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter618_Message
	ldi R19,>_Parameter618_Message
	ldi R24,<_Parameter618
	ldi R25,>_Parameter618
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
	.dbline 1884
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1885
; 		 	}
	xjmp L316
L460:
	.dbline 1886
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){ 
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
	brne L466
X115:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	brne L466
X116:
	.dbline 1886
	.dbline 1887
; 		 	frame_count = MultiFrameMessageTransmission(Parameter619, Parameter619_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter619_Message
	ldi R19,>_Parameter619_Message
	ldi R24,<_Parameter619
	ldi R25,>_Parameter619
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
	.dbline 1888
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1889
; 		 	}
	xjmp L316
L466:
	.dbline 1890
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){ 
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
	brne L472
X117:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	brne L472
X118:
	.dbline 1890
	.dbline 1891
; 		 	frame_count = MultiFrameMessageTransmission(Parameter61A, Parameter61A_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter61A_Message
	ldi R19,>_Parameter61A_Message
	ldi R24,<_Parameter61A
	ldi R25,>_Parameter61A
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
	.dbline 1892
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1893
; 		 	}
	xjmp L316
L472:
	.dbline 1894
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){ 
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
	brne L478
X119:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	brne L478
X120:
	.dbline 1894
	.dbline 1895
; 		 	frame_count = MultiFrameMessageTransmission(Parameter61B, Parameter61B_Message, frame_count);
	lds R2,_frame_count
	std y+0,R2
	ldi R18,<_Parameter61B_Message
	ldi R19,>_Parameter61B_Message
	ldi R24,<_Parameter61B
	ldi R25,>_Parameter61B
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
	.dbline 1896
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1897
; 		 	}
	xjmp L316
L478:
	.dbline 1938
; 		 
; /*///7			
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x11)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter711, Parameter711_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x12)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter712, Parameter712_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x07) && (MOb_buffer[MOB_index].buffer[2] == 0x13)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter713, Parameter713_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; ///8			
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
	brne L484
X121:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L484
X122:
	.dbline 1938
	.dbline 1939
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
	.dbline 1940
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1941
; 		 	}
	xjmp L316
L484:
	.dbline 1942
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
	brne L490
X123:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L490
X124:
	.dbline 1942
	.dbline 1943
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
	.dbline 1944
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1945
; 		 	}
	xjmp L316
L490:
	.dbline 1946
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
	brne L496
X125:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L496
X126:
	.dbline 1946
	.dbline 1947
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
	.dbline 1948
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1949
; 		 	}
	xjmp L316
L496:
	.dbline 1950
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
	brne L502
X127:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L502
X128:
	.dbline 1950
	.dbline 1951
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
	.dbline 1952
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1953
; 		 	}
	xjmp L316
L502:
	.dbline 1958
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
	brne L508
X129:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L508
X130:
	.dbline 1958
	.dbline 1959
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
	.dbline 1960
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1961
; 		 	}
	xjmp L316
L508:
	.dbline 1962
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
	brne L514
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	brne L514
X132:
	.dbline 1962
	.dbline 1963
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
	.dbline 1964
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1965
; 		 	}
	xjmp L316
L514:
	.dbline 1966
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
	brne L520
X133:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	brne L520
X134:
	.dbline 1966
	.dbline 1967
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
	.dbline 1968
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 1969
; 		 	}
	xjmp L316
L520:
	.dbline 2017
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
	brne L526
X135:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L526
X136:
	.dbline 2017
	.dbline 2018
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
	.dbline 2019
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2020
; 		 	}
	xjmp L316
L526:
	.dbline 2047
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter42, Parameter42_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter43, Parameter43_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter44, Parameter44_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter45, Parameter45_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter46, Parameter46_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x04) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
; 		 	frame_count = MultiFrameMessageTransmission(Parameter47, Parameter47_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}*/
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
	brne L532
X137:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L532
X138:
	.dbline 2047
	.dbline 2048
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
	.dbline 2049
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2050
; 		 	}
	xjmp L316
L532:
	.dbline 2051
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
	brne L538
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L538
X140:
	.dbline 2051
	.dbline 2052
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
	.dbline 2053
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2054
; 		 	}
	xjmp L316
L538:
	.dbline 2055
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
	brne L544
X141:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L544
X142:
	.dbline 2055
	.dbline 2056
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
	.dbline 2057
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2058
; 		 	}
	xjmp L316
L544:
	.dbline 2059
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
	brne L550
X143:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L550
X144:
	.dbline 2059
	.dbline 2060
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
	.dbline 2061
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2062
; 		 	}
	xjmp L316
L550:
	.dbline 2063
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
	brne L556
X145:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L556
X146:
	.dbline 2063
	.dbline 2064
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
	.dbline 2065
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2066
; 		 	}
	xjmp L316
L556:
	.dbline 2067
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
	brne L562
X147:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L562
X148:
	.dbline 2067
	.dbline 2068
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
	.dbline 2069
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2070
; 		 	}
	xjmp L316
L562:
	.dbline 2071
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
	brne L568
X149:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L568
X150:
	.dbline 2071
	.dbline 2072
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
	.dbline 2073
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2074
; 		 	}
	xjmp L316
L568:
	.dbline 2075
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
	brne L574
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L574
X152:
	.dbline 2075
	.dbline 2076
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
	.dbline 2077
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2078
; 		 	}
	xjmp L316
L574:
	.dbline 2080
;   
; 		 else{
	.dbline 2082
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 2083
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 2085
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
	.dbline 2086
; 		 	 }
	.dbline 2087
; 		 break;
	xjmp L316
L581:
	.dbline 2089
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2090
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
	breq X401
	xjmp L582
X401:
X153:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X402
	xjmp L582
X402:
X154:
	.dbline 2090
	.dbline 2091
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2092
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2093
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
	.dbline 2095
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
	.dbline 2096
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
	.dbline 2098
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
	.dbline 2100
; 		 	// value
; 		 	if (aes1_lock == DOLBY_E){  // AES1
	lds R24,_aes1_lock
	cpi R24,3
	brne L599
X155:
	.dbline 2100
	.dbline 2101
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
	.dbline 2102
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
	.dbline 2103
; 			   	  }
	xjmp L316
L599:
	.dbline 2104
; 			   else if (aes1_lock == DOLBY_AC3){  // AES1
	lds R24,_aes1_lock
	cpi R24,2
	brne L605
X156:
	.dbline 2104
	.dbline 2105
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
	.dbline 2106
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
	.dbline 2107
; 			   		}
	xjmp L316
L605:
	.dbline 2108
; 			   else if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L611
X157:
	.dbline 2108
	.dbline 2109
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
	.dbline 2110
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
	.dbline 2111
; 			   		}
	xjmp L316
L611:
	.dbline 2112
; 			   else{
	.dbline 2113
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
	.dbline 2114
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
	.dbline 2115
; 			   		}
	.dbline 2116
; 			}
	xjmp L316
L582:
	.dbline 2117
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
	breq X403
	xjmp L621
X403:
X158:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X404
	xjmp L621
X404:
X159:
	.dbline 2117
	.dbline 2118
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2119
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2120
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
	.dbline 2122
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
	.dbline 2123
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
	.dbline 2125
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
	.dbline 2127
; 		 	// value
; 		 	if (aes2_lock == DOLBY_E){  // AES2
	lds R24,_aes2_lock
	cpi R24,3
	brne L638
X160:
	.dbline 2127
	.dbline 2128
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
	.dbline 2129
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
	.dbline 2130
; 			   	  }
	xjmp L316
L638:
	.dbline 2131
; 			   else if (aes2_lock == DOLBY_AC3){  // AES2
	lds R24,_aes2_lock
	cpi R24,2
	brne L644
X161:
	.dbline 2131
	.dbline 2132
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
	.dbline 2133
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
	.dbline 2134
; 			   		}
	xjmp L316
L644:
	.dbline 2135
; 			   else if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L650
X162:
	.dbline 2135
	.dbline 2136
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
	.dbline 2137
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
	.dbline 2138
; 			   		}
	xjmp L316
L650:
	.dbline 2139
; 			   else{
	.dbline 2140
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
	.dbline 2141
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
	.dbline 2142
; 			   		}
	.dbline 2143
; 			}
	xjmp L316
L621:
	.dbline 2144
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
	breq X405
	xjmp L660
X405:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X406
	xjmp L660
X406:
X164:
	.dbline 2144
	.dbline 2145
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2146
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2147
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
	.dbline 2149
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
	.dbline 2150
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
	.dbline 2152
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
	.dbline 2154
; 		 	// value
; 		 	if (sdi_format == NO_LOCK){  // SDI FORMAT
	lds R2,_sdi_format
	tst R2
	brne L677
X165:
	.dbline 2154
	.dbline 2155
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
	.dbline 2156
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
	.dbline 2157
; 			   }
	xjmp L316
L677:
	.dbline 2158
; 			else if (aes1_lock == NO_LOCK){  
	lds R2,_aes1_lock
	tst R2
	brne L683
X166:
	.dbline 2158
	.dbline 2159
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
	.dbline 2160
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
	.dbline 2161
; 			   }
	xjmp L316
L683:
	.dbline 2162
; 			else if (aes2_lock == NO_LOCK){  
	lds R2,_aes2_lock
	tst R2
	brne L689
X167:
	.dbline 2162
	.dbline 2163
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
	.dbline 2164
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
	.dbline 2165
; 			   }
	xjmp L316
L689:
	.dbline 2166
; 			else{
	.dbline 2167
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
	.dbline 2168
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
	.dbline 2169
; 			   }
	.dbline 2174
; 			   
; 			//MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			//MOb_buffer[MOB_buffer_free].buffer[5] = BIT0;  // aes 2 no lock
; 			   
; 			}
	xjmp L316
L660:
	.dbline 2175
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
	breq X407
	xjmp L699
X407:
X168:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X408
	xjmp L699
X408:
X169:
	.dbline 2175
	.dbline 2176
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2177
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2178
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
	.dbline 2180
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
	.dbline 2181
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
	.dbline 2183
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
	.dbline 2185
; 		 	// value
; 		    if (aes3_lock == DOLBY_E){  // AES3
	lds R24,_aes3_lock
	cpi R24,3
	brne L716
X170:
	.dbline 2185
	.dbline 2186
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
	.dbline 2187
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
	.dbline 2188
; 			   }
	xjmp L316
L716:
	.dbline 2189
; 			else if (aes3_lock == DOLBY_AC3){  // AES3
	lds R24,_aes3_lock
	cpi R24,2
	brne L722
X171:
	.dbline 2189
	.dbline 2190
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
	.dbline 2191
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
	.dbline 2192
; 			   }
	xjmp L316
L722:
	.dbline 2193
; 			else if (aes3_lock != NO_LOCK){  // AES3
	lds R2,_aes3_lock
	tst R2
	breq L728
X172:
	.dbline 2193
	.dbline 2194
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
	.dbline 2195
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
	.dbline 2196
; 			   }
	xjmp L316
L728:
	.dbline 2197
; 			else{
	.dbline 2198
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
	.dbline 2199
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
	.dbline 2200
; 			   }
	.dbline 2201
; 			}
	xjmp L316
L699:
	.dbline 2203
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
	breq X409
	xjmp L738
X409:
X173:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X410
	xjmp L738
X410:
X174:
	.dbline 2203
	.dbline 2204
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2205
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2206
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
	.dbline 2208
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
	.dbline 2209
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
	.dbline 2211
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
	.dbline 2213
; 		 	// value
; 		 	if (sdi_format == SD_FORMAT){  // SDI FORMAT
	lds R24,_sdi_format
	cpi R24,1
	brne L755
X175:
	.dbline 2213
	.dbline 2215
; 			   	  //if (sdi_alarm == YES){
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
	.dbline 2216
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
	.dbline 2222
; 				  /*	 }
; 				  else{
; 				     MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x08;  // SD
; 				  	 }*/
; 			   	  }
	xjmp L316
L755:
	.dbline 2223
; 			   else if (sdi_format == HD_FORMAT){  
	lds R24,_sdi_format
	cpi R24,2
	breq X411
	xjmp L761
X411:
X176:
	.dbline 2223
	.dbline 2225
; 			   	 // if (sdi_alarm == NO){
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
	.dbline 2226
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
	.dbline 2229
; 				 /* 	 }
; 				  else{*/
; 				  if (lock1080){
	lds R2,_lock1080
	tst R2
	brne X412
	xjmp L767
X412:
X177:
	.dbline 2229
	.dbline 2230
; 				  	 if (frame_rate_50){
	lds R2,_frame_rate_50
	tst R2
	breq L769
X178:
	.dbline 2230
	.dbline 2231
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
	.dbline 2232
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
	.dbline 2233
; 				  	 	}
	xjmp L316
L769:
	.dbline 2234
; 					 else if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L775
X179:
	lds R2,_lock60_5994
	tst R2
	brne L775
X180:
	.dbline 2234
	.dbline 2235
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
	.dbline 2236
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
	.dbline 2237
; 				  	 	  }
	xjmp L316
L775:
	.dbline 2238
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X413
	xjmp L316
X413:
X181:
	lds R24,_lock60_5994
	cpi R24,1
	breq X414
	xjmp L316
X414:
X182:
	.dbline 2238
	.dbline 2239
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
	.dbline 2240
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
	.dbline 2241
; 				  	 	  }
	.dbline 2242
; 			   	  	 }
	xjmp L316
L767:
	.dbline 2243
; 			   	  else if (lock720){
	lds R2,_lock720
	tst R2
	brne X415
	xjmp L787
X415:
X183:
	.dbline 2243
	.dbline 2244
; 				  	 if ((frame_rate_60) && (lock60_5994 == 0)){
	lds R2,_frame_rate_60
	tst R2
	breq L789
X184:
	lds R2,_lock60_5994
	tst R2
	brne L789
X185:
	.dbline 2244
	.dbline 2245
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
	.dbline 2246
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
	.dbline 2247
; 				  	 	}
	xjmp L316
L789:
	.dbline 2248
; 					 else if ((frame_rate_60) && (lock60_5994 == 1)){
	lds R2,_frame_rate_60
	tst R2
	brne X416
	xjmp L316
X416:
X186:
	lds R24,_lock60_5994
	cpi R24,1
	breq X417
	xjmp L316
X417:
X187:
	.dbline 2248
	.dbline 2249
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
	.dbline 2250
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
	.dbline 2251
; 				  	 	}
	.dbline 2252
; 			   	  	 }
	xjmp L316
L787:
	.dbline 2253
; 				  else{
	.dbline 2254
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
	.dbline 2255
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
	.dbline 2256
; 				  	 }	
	.dbline 2258
; 				  //}
; 				  }
	xjmp L316
L761:
	.dbline 2259
; 			   else{
	.dbline 2261
; 			     // if (sdi_alarm == YES){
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
	.dbline 2262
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
	.dbline 2268
; 				  /*	 }
; 				  else{
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			   	  	 MOb_buffer[MOB_buffer_free].buffer[5] = 0x00;  // NO LOCK
; 				  	 }*/
; 				  }
	.dbline 2269
; 			   }
	xjmp L316
L738:
	.dbline 2271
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
	breq X418
	xjmp L809
X418:
X188:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X419
	xjmp L809
X419:
X189:
	.dbline 2271
	.dbline 2272
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2273
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2274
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
	.dbline 2276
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
	.dbline 2277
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
	.dbline 2279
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
	.dbline 2281
; 		 	// value
; 		 	if (aes4_lock == DOLBY_E){  // AES4
	lds R24,_aes4_lock
	cpi R24,3
	brne L826
X190:
	.dbline 2281
	.dbline 2282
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
	.dbline 2283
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
	.dbline 2284
; 			   }
	xjmp L316
L826:
	.dbline 2285
; 			else if (aes4_lock == DOLBY_AC3){  // AES4
	lds R24,_aes4_lock
	cpi R24,2
	brne L832
X191:
	.dbline 2285
	.dbline 2286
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
	.dbline 2287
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
	.dbline 2288
; 			   }
	xjmp L316
L832:
	.dbline 2289
; 			else if (aes4_lock != NO_LOCK){  // AES4
	lds R2,_aes4_lock
	tst R2
	breq L838
X192:
	.dbline 2289
	.dbline 2290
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
	.dbline 2291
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
	.dbline 2292
; 			   }
	xjmp L316
L838:
	.dbline 2293
; 			else{
	.dbline 2294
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
	.dbline 2295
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
	.dbline 2296
; 			   }
	.dbline 2297
; 			}
	xjmp L316
L809:
	.dbline 2299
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
	breq X420
	xjmp L848
X420:
X193:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X421
	xjmp L848
X421:
X194:
	.dbline 2299
	.dbline 2300
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2301
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2302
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
	.dbline 2304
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
	.dbline 2305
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
	.dbline 2307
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
	.dbline 2309
; 		 	// value
; 		    if (aes5_lock == DOLBY_E){  // AES5
	lds R24,_aes5_lock
	cpi R24,3
	brne L865
X195:
	.dbline 2309
	.dbline 2310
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
	.dbline 2311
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
	.dbline 2312
; 			   }
	xjmp L316
L865:
	.dbline 2313
; 			else if (aes5_lock == DOLBY_AC3){  // AES5
	lds R24,_aes5_lock
	cpi R24,2
	brne L871
X196:
	.dbline 2313
	.dbline 2314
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
	.dbline 2315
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
	.dbline 2316
; 			   }
	xjmp L316
L871:
	.dbline 2317
; 			else if (aes5_lock != NO_LOCK){  // AES5
	lds R2,_aes5_lock
	tst R2
	breq L877
X197:
	.dbline 2317
	.dbline 2318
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
	.dbline 2319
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
	.dbline 2320
; 			   }
	xjmp L316
L877:
	.dbline 2321
; 			else{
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
	.dbline 2324
; 			   }
	.dbline 2325
; 			}
	xjmp L316
L848:
	.dbline 2326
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
	breq X422
	xjmp L887
X422:
X198:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X423
	xjmp L887
X423:
X199:
	.dbline 2326
	.dbline 2327
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2328
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2329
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
	.dbline 2331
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
	.dbline 2332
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
	.dbline 2334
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
	.dbline 2336
; 		 	// value
; 		 	if (aes6_lock == DOLBY_E){  // AES6
	lds R24,_aes6_lock
	cpi R24,3
	brne L904
X200:
	.dbline 2336
	.dbline 2337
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
	.dbline 2338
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
	.dbline 2339
; 			   }
	xjmp L316
L904:
	.dbline 2340
; 			else if (aes6_lock == DOLBY_AC3){  // AES6
	lds R24,_aes6_lock
	cpi R24,2
	brne L910
X201:
	.dbline 2340
	.dbline 2341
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
	.dbline 2342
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
	.dbline 2343
; 			   }
	xjmp L316
L910:
	.dbline 2344
; 			else if (aes6_lock != NO_LOCK){  // AES6
	lds R2,_aes6_lock
	tst R2
	breq L916
X202:
	.dbline 2344
	.dbline 2345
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
	.dbline 2346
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
	.dbline 2347
; 			   }
	xjmp L316
L916:
	.dbline 2348
; 			else{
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
	.dbline 2351
; 			   }
	.dbline 2352
; 			}
	xjmp L316
L887:
	.dbline 2353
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
	breq X424
	xjmp L926
X424:
X203:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,9
	breq X425
	xjmp L926
X425:
X204:
	.dbline 2353
	.dbline 2354
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2355
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2356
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
	.dbline 2358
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
	.dbline 2359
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
	.dbline 2361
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
	.dbline 2363
; 		 	// value
; 		 	if (aes7_lock == DOLBY_E){  // AES7
	lds R24,_aes7_lock
	cpi R24,3
	brne L943
X205:
	.dbline 2363
	.dbline 2364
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
	.dbline 2365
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
	.dbline 2366
; 			   }
	xjmp L316
L943:
	.dbline 2367
; 			else if (aes7_lock == DOLBY_AC3){  // AES7
	lds R24,_aes7_lock
	cpi R24,2
	brne L949
X206:
	.dbline 2367
	.dbline 2368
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
	.dbline 2369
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
	.dbline 2370
; 			   }
	xjmp L316
L949:
	.dbline 2371
; 			else if (aes7_lock != NO_LOCK){  // AES7
	lds R2,_aes7_lock
	tst R2
	breq L955
X207:
	.dbline 2371
	.dbline 2372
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
	.dbline 2373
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
	.dbline 2374
; 			   }
	xjmp L316
L955:
	.dbline 2375
; 			else{
	.dbline 2376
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
	.dbline 2377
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
	.dbline 2378
; 			   }
	.dbline 2379
; 			}
	xjmp L316
L926:
	.dbline 2381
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
	breq X426
	xjmp L965
X426:
X208:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,10
	breq X427
	xjmp L965
X427:
X209:
	.dbline 2381
	.dbline 2382
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2383
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2384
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
	.dbline 2386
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
	.dbline 2387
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
	.dbline 2389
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
	.dbline 2391
; 		 	// value
; 		 	if (aes8_lock == DOLBY_E){  // AES8
	lds R24,_aes8_lock
	cpi R24,3
	brne L982
X210:
	.dbline 2391
	.dbline 2392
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
	.dbline 2393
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
	.dbline 2394
; 			   }
	xjmp L316
L982:
	.dbline 2395
; 			else if (aes8_lock == DOLBY_AC3){  // AES8
	lds R24,_aes8_lock
	cpi R24,2
	brne L988
X211:
	.dbline 2395
	.dbline 2396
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
	.dbline 2397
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
	.dbline 2398
; 			   }
	xjmp L316
L988:
	.dbline 2399
; 			else if (aes8_lock != NO_LOCK){  // AES8
	lds R2,_aes8_lock
	tst R2
	breq L994
X212:
	.dbline 2399
	.dbline 2400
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
	.dbline 2401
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
	.dbline 2402
; 			   }
	xjmp L316
L994:
	.dbline 2403
; 			else{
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
	.dbline 2406
; 			   }
	.dbline 2407
; 			}
	xjmp L316
L965:
	.dbline 2408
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
	breq X428
	xjmp L1004
X428:
X213:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	breq X429
	xjmp L1004
X429:
X214:
	.dbline 2408
	.dbline 2409
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2410
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2411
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
	.dbline 2413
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
	.dbline 2414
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
	.dbline 2416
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
	.dbline 2418
; 		 	// value
; 		    if (aes_lock1 == DOLBY_E){  // AES1
	lds R24,_aes_lock1
	cpi R24,3
	brne L1021
X215:
	.dbline 2418
	.dbline 2419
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
	.dbline 2420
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
	.dbline 2421
; 			   }
	xjmp L316
L1021:
	.dbline 2422
; 			else if (aes_lock1 == DOLBY_AC3){  // AES1
	lds R24,_aes_lock1
	cpi R24,2
	brne L1027
X216:
	.dbline 2422
	.dbline 2423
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
	.dbline 2424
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
	.dbline 2425
; 			   }
	xjmp L316
L1027:
	.dbline 2426
; 			else if (aes_lock1 != NO_LOCK){  // AES1
	lds R2,_aes_lock1
	tst R2
	breq L1033
X217:
	.dbline 2426
	.dbline 2427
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
	.dbline 2428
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
	.dbline 2429
; 			   }
	xjmp L316
L1033:
	.dbline 2430
; 			else{
	.dbline 2431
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
	.dbline 2432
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
	.dbline 2433
; 			   }
	.dbline 2434
; 			}
	xjmp L316
L1004:
	.dbline 2436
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
	breq X430
	xjmp L1043
X430:
X218:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X431
	xjmp L1043
X431:
X219:
	.dbline 2436
	.dbline 2437
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2438
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2439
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
	.dbline 2441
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
	.dbline 2442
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
	.dbline 2444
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
	.dbline 2446
; 		 	// value
; 		    if (aes_lock2 == DOLBY_E){  // AES2
	lds R24,_aes_lock2
	cpi R24,3
	brne L1060
X220:
	.dbline 2446
	.dbline 2447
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
	.dbline 2448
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
	.dbline 2449
; 			   }
	xjmp L316
L1060:
	.dbline 2450
; 			else if (aes_lock2 == DOLBY_AC3){  // AES2
	lds R24,_aes_lock2
	cpi R24,2
	brne L1066
X221:
	.dbline 2450
	.dbline 2451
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
	.dbline 2452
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
	.dbline 2453
; 			   }
	xjmp L316
L1066:
	.dbline 2454
; 			else if (aes_lock2 != NO_LOCK){  // AES2
	lds R2,_aes_lock2
	tst R2
	breq L1072
X222:
	.dbline 2454
	.dbline 2455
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
	.dbline 2456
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
	.dbline 2457
; 			   }
	xjmp L316
L1072:
	.dbline 2458
; 			else{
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
	.dbline 2461
; 			   }
	.dbline 2462
; 			}
	xjmp L316
L1043:
	.dbline 2463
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
	breq X432
	xjmp L1082
X432:
X223:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X433
	xjmp L1082
X433:
X224:
	.dbline 2463
	.dbline 2464
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2465
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2466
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
	.dbline 2468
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
	.dbline 2469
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
	.dbline 2471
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
	.dbline 2473
; 		 	// value
; 		    if (vanc_detected == NO){  // AES2
	lds R2,_vanc_detected
	tst R2
	brne L1099
X225:
	.dbline 2473
	.dbline 2474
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
	.dbline 2475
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
	.dbline 2476
; 			   }
	xjmp L316
L1099:
	.dbline 2477
; 			else{ 
	.dbline 2478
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
	.dbline 2479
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
	.dbline 2480
; 			   }
	.dbline 2481
; 			}
	xjmp L316
L1082:
	.dbline 2483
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
	breq X434
	xjmp L1109
X434:
X226:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X435
	xjmp L1109
X435:
X227:
	.dbline 2483
	.dbline 2484
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2485
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2486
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
	.dbline 2488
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
	.dbline 2489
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
	.dbline 2491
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
	.dbline 2493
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
	.dbline 2494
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
	.dbline 2495
; 			}
	xjmp L316
L1109:
	.dbline 2496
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
	brne L1130
X228:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,15
	brne L1130
X229:
	.dbline 2496
	.dbline 2497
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
	.dbline 2498
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2499
; 			}
	xjmp L316
L1130:
	.dbline 2501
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
	breq X436
	xjmp L1136
X436:
X230:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1136
X231:
	.dbline 2501
	.dbline 2502
; 		 	raw_data_tx = YES;
	ldi R24,1
	sts _raw_data_tx,R24
	.dbline 2504
; 			//if (frame_count == 0){
; 			   temp = sizeof(Response41_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2505
;    			   Response41.length = temp;
	sts _Response41+1,R21
	sts _Response41,R20
	.dbline 2506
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
	.dbline 2509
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
	.dbline 2510
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2511
; 			}
	xjmp L316
L1136:
	.dbline 2512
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
	breq X437
	xjmp L1143
X437:
X232:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1143
X233:
	.dbline 2512
	.dbline 2514
; 		 	//if (frame_count == 0){
; 			   temp = sizeof(Response42_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2515
;    			   Response42.length = temp;
	sts _Response42+1,R21
	sts _Response42,R20
	.dbline 2516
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
	.dbline 2519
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
	.dbline 2520
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2521
; 			}
	xjmp L316
L1143:
	.dbline 2522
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
	breq X438
	xjmp L1150
X438:
X234:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1150
X235:
	.dbline 2522
	.dbline 2524
; 		 	//if (frame_count == 0){
; 			   temp = sizeof(Response43_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2525
;    			   Response43.length = temp;
	sts _Response43+1,R21
	sts _Response43,R20
	.dbline 2526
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
	.dbline 2528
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
	.dbline 2529
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2530
; 			}
	xjmp L316
L1150:
	.dbline 2531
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
	breq X439
	xjmp L1157
X439:
X236:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1157
X237:
	.dbline 2531
	.dbline 2532
; 		 	temp = sizeof(Response44_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2533
;    			Response44.length = temp;
	sts _Response44+1,R21
	sts _Response44,R20
	.dbline 2534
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
	.dbline 2536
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
	.dbline 2537
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2538
; 			}
	xjmp L316
L1157:
	.dbline 2539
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
	breq X440
	xjmp L1164
X440:
X238:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1164
X239:
	.dbline 2539
	.dbline 2540
; 		 	temp = sizeof(Response45_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2541
;    			Response45.length = temp;
	sts _Response45+1,R21
	sts _Response45,R20
	.dbline 2542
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
	.dbline 2544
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
	.dbline 2545
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2546
; 			}
	xjmp L316
L1164:
	.dbline 2547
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
	breq X441
	xjmp L1171
X441:
X240:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1171
X241:
	.dbline 2547
	.dbline 2548
; 		 	temp = sizeof(Response46_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2549
;    			Response46.length = temp;
	sts _Response46+1,R21
	sts _Response46,R20
	.dbline 2550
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
	.dbline 2552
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
	.dbline 2553
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2554
; 			}
	xjmp L316
L1171:
	.dbline 2555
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
	breq X442
	xjmp L1178
X442:
X242:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X443
	xjmp L1178
X443:
X243:
	.dbline 2555
	.dbline 2556
; 		 	temp = sizeof(Response47_Message);
	ldi R20,128
	ldi R21,0
	.dbline 2557
;    			Response47.length = temp;
	sts _Response47+1,R21
	sts _Response47,R20
	.dbline 2558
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
	.dbline 2560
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
	.dbline 2561
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2563
; 			
; 			if (flags == 1)
	lds R24,_flags
	cpi R24,1
	breq X444
	xjmp L316
X444:
X244:
	.dbline 2564
; 			   raw_data_tx = NO;
	clr R2
	sts _raw_data_tx,R2
	.dbline 2565
; 			}
	xjmp L316
L1178:
	.dbline 2568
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
	brne L1187
X245:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L1187
X246:
	.dbline 2568
	.dbline 2569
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
	.dbline 2570
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2571
; 			}
	xjmp L316
L1187:
	.dbline 2572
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
	brne L1193
X247:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L1193
X248:
	.dbline 2572
	.dbline 2573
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
	.dbline 2574
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2575
; 			}
	xjmp L316
L1193:
	.dbline 2576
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
	brne L1199
X249:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L1199
X250:
	.dbline 2576
	.dbline 2577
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
	.dbline 2578
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2579
; 			}
	xjmp L316
L1199:
	.dbline 2580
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
	brne L1205
X251:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L1205
X252:
	.dbline 2580
	.dbline 2581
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
	.dbline 2582
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2583
; 			}
	xjmp L316
L1205:
	.dbline 2584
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
	brne L1211
X253:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L1211
X254:
	.dbline 2584
	.dbline 2585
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
	.dbline 2586
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2587
; 			}
	xjmp L316
L1211:
	.dbline 2588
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
	brne L1217
X255:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L1217
X256:
	.dbline 2588
	.dbline 2589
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
	.dbline 2590
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2591
; 			}
	xjmp L316
L1217:
	.dbline 2592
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
	brne L1223
X257:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L1223
X258:
	.dbline 2592
	.dbline 2593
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
	.dbline 2594
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 2595
; 			}
	xjmp L316
L1223:
	.dbline 2597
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
	breq X445
	xjmp L1229
X445:
X259:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,16
	breq X446
	xjmp L1229
X446:
X260:
	.dbline 2597
	.dbline 2598
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2599
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2600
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
	.dbline 2602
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
	.dbline 2603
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
	.dbline 2605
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
	.dbline 2607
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
	.dbline 2608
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
	.dbline 2609
; 			}
	xjmp L316
L1229:
	.dbline 2610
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
	breq X447
	xjmp L1250
X447:
X261:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X448
	xjmp L1250
X448:
X262:
	.dbline 2610
	.dbline 2611
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2612
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2613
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
	.dbline 2615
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
	.dbline 2616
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
	.dbline 2618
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
	.dbline 2620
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
	.dbline 2621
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
	.dbline 2622
; 			}
	xjmp L316
L1250:
	.dbline 2624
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
	breq X449
	xjmp L1271
X449:
X263:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X450
	xjmp L1271
X450:
X264:
	.dbline 2624
	.dbline 2625
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2626
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2627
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
	.dbline 2629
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
	.dbline 2630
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
	.dbline 2632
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
	.dbline 2634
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
	.dbline 2635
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
	.dbline 2636
; 			}
	xjmp L316
L1271:
	.dbline 2637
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
	breq X451
	xjmp L1292
X451:
X265:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X452
	xjmp L1292
X452:
X266:
	.dbline 2637
	.dbline 2638
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2639
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2640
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
	.dbline 2642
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
	.dbline 2643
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
	.dbline 2645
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
	.dbline 2647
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
	.dbline 2648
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
	.dbline 2649
; 			}
	xjmp L316
L1292:
	.dbline 2651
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
	breq X453
	xjmp L1313
X453:
X267:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X454
	xjmp L1313
X454:
X268:
	.dbline 2651
	.dbline 2652
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2653
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2654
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
	.dbline 2656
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
	.dbline 2657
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
	.dbline 2659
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
	.dbline 2661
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
	.dbline 2662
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
	.dbline 2663
; 			}
	xjmp L316
L1313:
	.dbline 2664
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
	breq X455
	xjmp L1334
X455:
X269:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X456
	xjmp L1334
X456:
X270:
	.dbline 2664
	.dbline 2665
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2666
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2667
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
	.dbline 2669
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
	.dbline 2670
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
	.dbline 2672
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
	.dbline 2674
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
	.dbline 2675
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
	.dbline 2676
; 			}
	xjmp L316
L1334:
	.dbline 2677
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
	breq X457
	xjmp L1355
X457:
X271:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X458
	xjmp L1355
X458:
X272:
	.dbline 2677
	.dbline 2678
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2679
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2680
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
	.dbline 2682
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
	.dbline 2683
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
	.dbline 2685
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
	.dbline 2687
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
	.dbline 2688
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
	.dbline 2689
; 			}
	xjmp L316
L1355:
	.dbline 2690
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
	breq X459
	xjmp L1376
X459:
X273:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X460
	xjmp L1376
X460:
X274:
	.dbline 2690
	.dbline 2691
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2692
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2693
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
	.dbline 2695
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
	.dbline 2696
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
	.dbline 2698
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
	.dbline 2700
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
	.dbline 2701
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
	.dbline 2702
; 			}
	xjmp L316
L1376:
	.dbline 2703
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
	breq X461
	xjmp L1397
X461:
X275:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X462
	xjmp L1397
X462:
X276:
	.dbline 2703
	.dbline 2704
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2705
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2706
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
	.dbline 2708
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
	.dbline 2709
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
	.dbline 2711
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
	.dbline 2713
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
	.dbline 2714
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
	.dbline 2715
; 			}
	xjmp L316
L1397:
	.dbline 2716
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
	breq X463
	xjmp L1418
X463:
X277:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X464
	xjmp L1418
X464:
X278:
	.dbline 2716
	.dbline 2717
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2718
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2719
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
	.dbline 2721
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
	.dbline 2722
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
	.dbline 2724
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
	.dbline 2726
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
	.dbline 2727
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
	.dbline 2728
; 			}
	xjmp L316
L1418:
	.dbline 2729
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
	breq X465
	xjmp L1439
X465:
X279:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X466
	xjmp L1439
X466:
X280:
	.dbline 2729
	.dbline 2730
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2731
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2732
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
	.dbline 2734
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
	.dbline 2735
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
	.dbline 2737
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
	.dbline 2739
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
	.dbline 2740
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
	.dbline 2741
; 			}
	xjmp L316
L1439:
	.dbline 2742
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
	breq X467
	xjmp L1460
X467:
X281:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X468
	xjmp L1460
X468:
X282:
	.dbline 2742
	.dbline 2743
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2744
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2745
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
	.dbline 2747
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
	.dbline 2748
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
	.dbline 2750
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
	.dbline 2752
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
	.dbline 2753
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
	.dbline 2754
; 			}
	xjmp L316
L1460:
	.dbline 2755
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
	breq X469
	xjmp L1481
X469:
X283:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X470
	xjmp L1481
X470:
X284:
	.dbline 2755
	.dbline 2756
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2757
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2758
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
	.dbline 2760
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
	.dbline 2761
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
	.dbline 2763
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
	.dbline 2765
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
	.dbline 2766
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
	.dbline 2767
; 			}
	xjmp L316
L1481:
	.dbline 2768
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
	breq X471
	xjmp L1502
X471:
X285:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X472
	xjmp L1502
X472:
X286:
	.dbline 2768
	.dbline 2769
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2770
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2771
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
	.dbline 2773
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
	.dbline 2774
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
	.dbline 2776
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
	.dbline 2778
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
	.dbline 2779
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
	.dbline 2780
; 			}
	xjmp L316
L1502:
	.dbline 2781
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x14)){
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
	breq X473
	xjmp L1523
X473:
X287:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,20
	breq X474
	xjmp L1523
X474:
X288:
	.dbline 2781
	.dbline 2782
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2783
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2784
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
	.dbline 2786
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
	.dbline 2787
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
	.dbline 2789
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
	.dbline 2791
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
	.dbline 2792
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
	.dbline 2793
; 			}
	xjmp L316
L1523:
	.dbline 2794
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x15)){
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
	breq X475
	xjmp L1544
X475:
X289:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,21
	breq X476
	xjmp L1544
X476:
X290:
	.dbline 2794
	.dbline 2795
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2796
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2797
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
	.dbline 2799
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
	.dbline 2800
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
	.dbline 2802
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
	.dbline 2804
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
	.dbline 2805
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
	.dbline 2806
; 			}
	xjmp L316
L1544:
	.dbline 2807
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x16)){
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
	breq X477
	xjmp L1565
X477:
X291:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,22
	breq X478
	xjmp L1565
X478:
X292:
	.dbline 2807
	.dbline 2808
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2809
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2810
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
	.dbline 2812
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
	.dbline 2813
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
	.dbline 2815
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
	.dbline 2817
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
	.dbline 2818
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
	.dbline 2819
; 			}
	xjmp L316
L1565:
	.dbline 2820
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x17)){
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
	breq X479
	xjmp L1586
X479:
X293:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,23
	breq X480
	xjmp L1586
X480:
X294:
	.dbline 2820
	.dbline 2821
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2822
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2823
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
	.dbline 2825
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
	.dbline 2826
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
	.dbline 2828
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
	.dbline 2830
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
	.dbline 2831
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
	.dbline 2832
; 			}
	xjmp L316
L1586:
	.dbline 2833
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x18)){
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
	breq X481
	xjmp L1607
X481:
X295:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,24
	breq X482
	xjmp L1607
X482:
X296:
	.dbline 2833
	.dbline 2834
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2835
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2836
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
	.dbline 2838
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
	.dbline 2839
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
	.dbline 2841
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
	.dbline 2843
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
	.dbline 2844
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
	.dbline 2845
; 			}
	xjmp L316
L1607:
	.dbline 2846
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x19)){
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
	breq X483
	xjmp L1628
X483:
X297:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,25
	breq X484
	xjmp L1628
X484:
X298:
	.dbline 2846
	.dbline 2847
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2848
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2849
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
	.dbline 2851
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
	.dbline 2852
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
	.dbline 2854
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
	.dbline 2856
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
	.dbline 2857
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
	.dbline 2858
; 			}
	xjmp L316
L1628:
	.dbline 2859
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1A)){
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
	breq X485
	xjmp L1649
X485:
X299:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,26
	breq X486
	xjmp L1649
X486:
X300:
	.dbline 2859
	.dbline 2860
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2861
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2862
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
	.dbline 2864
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
	.dbline 2865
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
	.dbline 2867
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
	.dbline 2869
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
	.dbline 2870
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
	.dbline 2871
; 			}
	xjmp L316
L1649:
	.dbline 2872
; 		else if ((MOb_buffer[MOB_index].buffer[1] == 0x06) && (MOb_buffer[MOB_index].buffer[2] == 0x1B)){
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
	breq X487
	xjmp L1670
X487:
X301:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X488
	xjmp L1670
X488:
X302:
	.dbline 2872
	.dbline 2873
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2874
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2875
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
	.dbline 2877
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
	.dbline 2878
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
	.dbline 2880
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
	.dbline 2882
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
	.dbline 2883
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
	.dbline 2884
; 			}
	xjmp L316
L1670:
	.dbline 2886
; 		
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
	breq X489
	xjmp L1691
X489:
X303:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X490
	xjmp L1691
X490:
X304:
	.dbline 2886
	.dbline 2887
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2888
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2889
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
	.dbline 2891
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
	.dbline 2892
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
	.dbline 2894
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
	.dbline 2896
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
	.dbline 2897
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
	.dbline 2898
; 			}
	xjmp L316
L1691:
	.dbline 2899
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
	breq X491
	xjmp L1712
X491:
X305:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X492
	xjmp L1712
X492:
X306:
	.dbline 2899
	.dbline 2900
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2901
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2902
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
	.dbline 2904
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
	.dbline 2905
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
	.dbline 2907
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
	.dbline 2909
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
	.dbline 2910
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
	.dbline 2911
; 			}
	xjmp L316
L1712:
	.dbline 2912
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
	breq X493
	xjmp L1733
X493:
X307:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X494
	xjmp L1733
X494:
X308:
	.dbline 2912
	.dbline 2913
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2914
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2915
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
	.dbline 2917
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
	.dbline 2918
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
	.dbline 2920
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
	.dbline 2922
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
	.dbline 2923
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
	.dbline 2924
; 			}
	xjmp L316
L1733:
	.dbline 2926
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
	breq X495
	xjmp L1754
X495:
X309:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X496
	xjmp L1754
X496:
X310:
	.dbline 2926
	.dbline 2927
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2928
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2929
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
	.dbline 2931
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
	.dbline 2932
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
	.dbline 2934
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
	.dbline 2936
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
	.dbline 2937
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
	.dbline 2938
; 			}
	xjmp L316
L1754:
	.dbline 2939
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
	breq X497
	xjmp L1775
X497:
X311:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X498
	xjmp L1775
X498:
X312:
	.dbline 2939
	.dbline 2940
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2941
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2942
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
	.dbline 2944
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
	.dbline 2945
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
	.dbline 2947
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
	.dbline 2949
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
	.dbline 2950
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
	.dbline 2951
; 			}
	xjmp L316
L1775:
	.dbline 2952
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
	breq X499
	xjmp L1796
X499:
X313:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X500
	xjmp L1796
X500:
X314:
	.dbline 2952
	.dbline 2953
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2954
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2955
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
	.dbline 2957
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
	.dbline 2958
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
	.dbline 2960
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
	.dbline 2962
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
	.dbline 2963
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
	.dbline 2964
; 			}
	xjmp L316
L1796:
	.dbline 2965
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
	breq X501
	xjmp L1817
X501:
X315:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,17
	breq X502
	xjmp L1817
X502:
X316:
	.dbline 2965
	.dbline 2966
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2967
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2968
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
	.dbline 2970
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
	.dbline 2971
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
	.dbline 2973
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
	.dbline 2975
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
	.dbline 2976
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
	.dbline 2977
; 			}
	xjmp L316
L1817:
	.dbline 2978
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
	breq X503
	xjmp L1838
X503:
X317:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,18
	breq X504
	xjmp L1838
X504:
X318:
	.dbline 2978
	.dbline 2979
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2980
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2981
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
	.dbline 2983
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
	.dbline 2984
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
	.dbline 2986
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
	.dbline 2988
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
	.dbline 2989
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
	.dbline 2990
; 			}
	xjmp L316
L1838:
	.dbline 2991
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
	breq X505
	xjmp L1859
X505:
X319:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,19
	breq X506
	xjmp L1859
X506:
X320:
	.dbline 2991
	.dbline 2992
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2993
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2994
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
	.dbline 2996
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
	.dbline 2997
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
	.dbline 2999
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
	.dbline 3001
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
	.dbline 3002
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
	.dbline 3003
; 			}
	xjmp L316
L1859:
	.dbline 3011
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
	breq X507
	xjmp L1880
X507:
X321:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,12
	breq X508
	xjmp L1880
X508:
X322:
	.dbline 3011
	.dbline 3012
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3013
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3014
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
	.dbline 3016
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
	.dbline 3017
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
	.dbline 3019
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
	.dbline 3021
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
	.dbline 3022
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
	.dbline 3023
; 			}
	xjmp L316
L1880:
	.dbline 3025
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
	breq X509
	xjmp L1901
X509:
X323:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,13
	breq X510
	xjmp L1901
X510:
X324:
	.dbline 3025
	.dbline 3026
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3027
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3028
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
	.dbline 3030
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
	.dbline 3031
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
	.dbline 3033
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
	.dbline 3035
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
	.dbline 3036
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
	.dbline 3037
; 			}
	xjmp L316
L1901:
	.dbline 3039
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
	breq X511
	xjmp L1922
X511:
X325:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,14
	breq X512
	xjmp L1922
X512:
X326:
	.dbline 3039
	.dbline 3040
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3041
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3042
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
	.dbline 3044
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
	.dbline 3045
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
	.dbline 3047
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
	.dbline 3049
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
	.dbline 3050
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
	.dbline 3051
; 			}
	xjmp L316
L1922:
	.dbline 3052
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
	breq X513
	xjmp L1943
X513:
X327:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X514
	xjmp L1943
X514:
X328:
	.dbline 3052
	.dbline 3053
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3054
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3055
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
	.dbline 3057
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
	.dbline 3058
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
	.dbline 3060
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
	.dbline 3062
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
	.dbline 3063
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
	.dbline 3064
; 			}
	xjmp L316
L1943:
	.dbline 3065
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
	breq X515
	xjmp L1964
X515:
X329:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	breq X516
	xjmp L1964
X516:
X330:
	.dbline 3065
	.dbline 3066
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3067
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3068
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
	.dbline 3070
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
	.dbline 3071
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
	.dbline 3073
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
	.dbline 3075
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
	.dbline 3076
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
	.dbline 3077
; 			}
	xjmp L316
L1964:
	.dbline 3078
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
	breq X517
	xjmp L1985
X517:
X331:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	breq X518
	xjmp L1985
X518:
X332:
	.dbline 3078
	.dbline 3079
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3080
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3081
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
	.dbline 3083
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
	.dbline 3084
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
	.dbline 3086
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
	.dbline 3088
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
	.dbline 3089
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
	.dbline 3090
; 			}
	xjmp L316
L1985:
	.dbline 3091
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
	breq X519
	xjmp L2006
X519:
X333:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	breq X520
	xjmp L2006
X520:
X334:
	.dbline 3091
	.dbline 3092
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3093
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3094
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
	.dbline 3096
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
	.dbline 3097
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
	.dbline 3099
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
	.dbline 3101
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
	.dbline 3102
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
	.dbline 3103
; 			}
	xjmp L316
L2006:
	.dbline 3104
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
	breq X521
	xjmp L2027
X521:
X335:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	breq X522
	xjmp L2027
X522:
X336:
	.dbline 3104
	.dbline 3105
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3106
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3107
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
	.dbline 3109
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
	.dbline 3110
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
	.dbline 3112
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
	.dbline 3114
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
	.dbline 3115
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
	.dbline 3116
; 			}
	xjmp L316
L2027:
	.dbline 3118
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
	breq X523
	xjmp L2048
X523:
X337:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	breq X524
	xjmp L2048
X524:
X338:
	.dbline 3118
	.dbline 3119
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3120
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3121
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
	.dbline 3123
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
	.dbline 3124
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
	.dbline 3126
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
	.dbline 3128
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
	.dbline 3129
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
	.dbline 3130
; 			}
	xjmp L316
L2048:
	.dbline 3132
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
	breq X525
	xjmp L2069
X525:
X339:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X526
	xjmp L2069
X526:
X340:
	.dbline 3132
	.dbline 3133
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3134
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3135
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
	.dbline 3137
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
	.dbline 3138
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
	.dbline 3140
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
	.dbline 3142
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
	.dbline 3143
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
	.dbline 3144
; 			}
	xjmp L316
L2069:
	.dbline 3173
; 		 
; /*		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes1_alarm;  
; 			}
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
; 		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[MOB_buffer_free].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[MOB_buffer_free].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
; 			MOb_buffer[MOB_buffer_free].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// data field length  = 2
; 		 	MOb_buffer[MOB_buffer_free].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		    MOb_buffer[MOB_buffer_free].buffer[4] = 0x00;
; 			MOb_buffer[MOB_buffer_free].buffer[5] = aes2_alarm;  
; 			}*/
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
	breq X527
	xjmp L2090
X527:
X341:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X528
	xjmp L2090
X528:
X342:
	.dbline 3173
	.dbline 3174
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3175
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3176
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
	.dbline 3178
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
	.dbline 3179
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
	.dbline 3181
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
	.dbline 3183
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
	.dbline 3184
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
	.dbline 3186
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L316
L2090:
	.dbline 3187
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
	breq X529
	xjmp L2113
X529:
X343:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X530
	xjmp L2113
X530:
X344:
	.dbline 3187
	.dbline 3188
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3189
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3190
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
	.dbline 3192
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
	.dbline 3193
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
	.dbline 3195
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
	.dbline 3197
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
	.dbline 3198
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
	.dbline 3200
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L316
L2113:
	.dbline 3201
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
	breq X531
	xjmp L2136
X531:
X345:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X532
	xjmp L2136
X532:
X346:
	.dbline 3201
	.dbline 3202
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3203
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3204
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
	.dbline 3206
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
	.dbline 3207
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
	.dbline 3209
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
	.dbline 3211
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
	.dbline 3212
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
	.dbline 3214
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L316
L2136:
	.dbline 3216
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
	brne L2159
X347:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L2159
X348:
	.dbline 3216
	.dbline 3217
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
	.dbline 3218
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3219
; 		 	  }
	xjmp L316
L2159:
	.dbline 3221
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
	brne L2165
X349:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L2165
X350:
	.dbline 3221
	.dbline 3222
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
	.dbline 3223
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3224
; 		 	  }
	xjmp L316
L2165:
	.dbline 3226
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
	brne L2171
X351:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2171
X352:
	.dbline 3226
	.dbline 3227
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
	.dbline 3228
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3229
; 		 	  }
	xjmp L316
L2171:
	.dbline 3231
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
	brne L2177
X353:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L2177
X354:
	.dbline 3231
	.dbline 3232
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
	.dbline 3233
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3234
; 		 	  }
	xjmp L316
L2177:
	.dbline 3241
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
	brne L2183
X355:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,11
	brne L2183
X356:
	.dbline 3241
	.dbline 3242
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
	.dbline 3243
; 		 	  mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3244
; 		 	  }
	xjmp L316
L2183:
	.dbline 3255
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
	.dbline 3257
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3258
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3260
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
	.dbline 3261
; 		 	 }
	.dbline 3262
; 		 break;
	xjmp L316
L2190:
	.dbline 3264
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3265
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
	breq X533
	xjmp L2191
X533:
X357:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X534
	xjmp L2191
X534:
X358:
	.dbline 3265
	.dbline 3466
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
	.dbline 3467
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3468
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
	.dbline 3470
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
	.dbline 3471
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
	.dbline 3473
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
	.dbline 3475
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
	.dbline 3476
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
	.dbline 3477
; 			}
	xjmp L316
L2191:
	.dbline 3492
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
	breq X535
	xjmp L2216
X535:
X359:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X536
	xjmp L2216
X536:
X360:
	.dbline 3492
	.dbline 3493
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3494
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3495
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
	.dbline 3497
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
	.dbline 3498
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
	.dbline 3500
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
	.dbline 3502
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
	.dbline 3503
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
	.dbline 3504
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
	.dbline 3505
; 			}
	xjmp L316
L2216:
	.dbline 3550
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
	breq X537
	xjmp L2243
X537:
X361:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X538
	xjmp L2243
X538:
X362:
	.dbline 3550
	.dbline 3551
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3552
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3553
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
	.dbline 3555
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
	.dbline 3556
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
	.dbline 3558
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
	.dbline 3560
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
	.dbline 3561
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
	.dbline 3563
; 			//aes3_output = MOb_buffer[MOB_index].buffer[5];
; 			}
	xjmp L316
L2243:
	.dbline 3565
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
	breq X539
	xjmp L2268
X539:
X363:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,27
	breq X540
	xjmp L2268
X540:
X364:
	.dbline 3565
	.dbline 3566
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3567
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3568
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
	.dbline 3570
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
	.dbline 3571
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
	.dbline 3573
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
	.dbline 3575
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
	.dbline 3576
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
	.dbline 3577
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
	.dbline 3578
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
	.dbline 3579
; 			}
	xjmp L316
L2268:
	.dbline 3580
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
	breq X541
	xjmp L2297
X541:
X365:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,28
	breq X542
	xjmp L2297
X542:
X366:
	.dbline 3580
	.dbline 3581
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3582
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3583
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
	.dbline 3585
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
	.dbline 3586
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
	.dbline 3588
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
	.dbline 3590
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
	.dbline 3591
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
	.dbline 3592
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
	.dbline 3593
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
	.dbline 3594
; 			}
	xjmp L316
L2297:
	.dbline 3595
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
	breq X543
	xjmp L2326
X543:
X367:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,29
	breq X544
	xjmp L2326
X544:
X368:
	.dbline 3595
	.dbline 3596
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3597
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3598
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
	.dbline 3600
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
	.dbline 3601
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
	.dbline 3603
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
	.dbline 3605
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
	.dbline 3606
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
	.dbline 3607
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
	.dbline 3608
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
	.dbline 3609
; 			}
	xjmp L316
L2326:
	.dbline 3610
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
	breq X545
	xjmp L2355
X545:
X369:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,30
	breq X546
	xjmp L2355
X546:
X370:
	.dbline 3610
	.dbline 3611
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3612
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3613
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
	.dbline 3615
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
	.dbline 3616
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
	.dbline 3618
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
	.dbline 3620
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
	.dbline 3621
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
	.dbline 3622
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
	.dbline 3623
; 			}
	xjmp L316
L2355:
	.dbline 3624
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
	breq X547
	xjmp L2382
X547:
X371:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,31
	breq X548
	xjmp L2382
X548:
X372:
	.dbline 3624
	.dbline 3625
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3626
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3627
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
	.dbline 3629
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
	.dbline 3630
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
	.dbline 3632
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
	.dbline 3634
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
	.dbline 3635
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
	.dbline 3636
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
	.dbline 3637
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
	.dbline 3638
; 			}
	xjmp L316
L2382:
	.dbline 3639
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
	breq X549
	xjmp L2411
X549:
X373:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,35
	breq X550
	xjmp L2411
X550:
X374:
	.dbline 3639
	.dbline 3640
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3641
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3642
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
	.dbline 3644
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
	.dbline 3645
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
	.dbline 3647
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
	.dbline 3649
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
	.dbline 3650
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
	.dbline 3651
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
	.dbline 3652
; 			}
	xjmp L316
L2411:
	.dbline 3654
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
	breq X551
	xjmp L2438
X551:
X375:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,48
	breq X552
	xjmp L2438
X552:
X376:
	.dbline 3654
	.dbline 3655
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3656
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3657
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
	.dbline 3659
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
	.dbline 3660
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
	.dbline 3662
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
	.dbline 3664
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
	.dbline 3665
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
	.dbline 3666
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
	.dbline 3667
; 			}
	xjmp L316
L2438:
	.dbline 3697
; 	/*	 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x31)){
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
; 			aes1_alarm = MOb_buffer[MOB_index].buffer[5];
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x32)){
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
; 			aes2_alarm = MOb_buffer[MOB_index].buffer[5];
; 			}
; 		*/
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
	breq X553
	xjmp L2465
X553:
X377:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,51
	breq X554
	xjmp L2465
X554:
X378:
	.dbline 3697
	.dbline 3698
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3699
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3700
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
	.dbline 3702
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
	.dbline 3703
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
	.dbline 3705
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
	.dbline 3707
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
	.dbline 3708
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
	.dbline 3710
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L316
L2465:
	.dbline 3711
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
	breq X555
	xjmp L2490
X555:
X379:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,52
	breq X556
	xjmp L2490
X556:
X380:
	.dbline 3711
	.dbline 3712
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3713
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3714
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
	.dbline 3716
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
	.dbline 3717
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
	.dbline 3719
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
	.dbline 3721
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
	.dbline 3722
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
	.dbline 3724
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L316
L2490:
	.dbline 3725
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
	breq X557
	xjmp L2515
X557:
X381:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,53
	breq X558
	xjmp L2515
X558:
X382:
	.dbline 3725
	.dbline 3726
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3727
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3728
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
	.dbline 3730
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
	.dbline 3731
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
	.dbline 3733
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
	.dbline 3735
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
	.dbline 3736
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
	.dbline 3738
; 			//save_settings_output = INVERT_DATA(MOb_buffer[MOB_index].buffer[5]);
; 			}
	xjmp L316
L2515:
	.dbline 3740
; 		
; 		 else{
	.dbline 3742
; 		 	 //ERROR_LED_ON;
; 			 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3743
; 		 	 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3745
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
	.dbline 3746
; 		 	 }
	.dbline 3747
; 		 break;
	xjmp L316
L2541:
	.dbline 3750
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3751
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
	brne L2542
X383:
	.dbline 3751
	.dbline 3752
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
	.dbline 3753
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3754
; 		 	}
	xjmp L316
L2542:
	.dbline 3755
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
	brne L2546
X384:
	.dbline 3755
	.dbline 3756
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
	.dbline 3757
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3758
; 		 	}
	xjmp L316
L2546:
	.dbline 3760
; 		 
; 		 else{
	.dbline 3762
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3763
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3765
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
	.dbline 3766
; 			  }
	.dbline 3767
; 		 break;
	xjmp L316
L2551:
	.dbline 3769
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3770
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 3771
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3773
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
	brne L2552
X385:
	.dbline 3773
	.dbline 3775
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
	.dbline 3777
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
	.dbline 3783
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
	.dbline 3786
; #endif
; 
; 			}
	xjmp L316
L2552:
	.dbline 3787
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
	brne L2563
X386:
	.dbline 3787
	.dbline 3789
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
	.dbline 3791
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
	.dbline 3797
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
	.dbline 3799
; #endif
; 	  		}
	xjmp L316
L2563:
	.dbline 3801
; 		 
; 		 else {
	.dbline 3803
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3804
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3806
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
	.dbline 3808
; 		 	 
; 			  }
	.dbline 3809
; 		 break;
	xjmp L316
L2575:
	.dbline 3811
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3812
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
	brne L2576
X387:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2576
X388:
	.dbline 3812
	.dbline 3813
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
	.dbline 3814
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3815
; 		 	}
	xjmp L316
L2576:
	.dbline 3816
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
	brne L2582
X389:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2582
X390:
	.dbline 3816
	.dbline 3817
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
	.dbline 3818
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3819
; 		 	}
	xjmp L316
L2582:
	.dbline 3820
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
	brne L2588
X391:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2588
X392:
	.dbline 3820
	.dbline 3821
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
	.dbline 3822
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3823
; 		 	}
	xjmp L316
L2588:
	.dbline 3845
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
; /*#ifdef RAW_DATA
; 	    else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(MenuName5, MenuName5_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif		*/	
; 		 else{
	.dbline 3847
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3848
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3850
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
	.dbline 3852
; 		 	 
; 			  }
	.dbline 3853
; 		 break;
	xjmp L316
L2595:
	.dbline 3855
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3856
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
	brne L2596
X393:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2596
X394:
	.dbline 3856
	.dbline 3857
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
	.dbline 3858
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3859
; 		 	}
	xjmp L316
L2596:
	.dbline 3860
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
	brne L2602
X395:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2602
X396:
	.dbline 3860
	.dbline 3861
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
	.dbline 3862
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3863
; 		 	}
	xjmp L316
L2602:
	.dbline 3864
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
	brne L2608
X397:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R12
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2608
X398:
	.dbline 3864
	.dbline 3865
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
	.dbline 3866
; 		 	mob_temp = MOB_index;
	sts _mob_temp,R10
	.dbline 3867
; 		 	}
	xjmp L316
L2608:
	.dbline 3888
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
; /*#ifdef RAW_DATA
; 	     else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ //checking which menu
; 		 	frame_count = MultiFrameMessageTransmission(Menu6OID, Menu6OID_Message, frame_count);
; 		 	mob_temp = MOB_index;
; 		 	}
; #endif			*/
; 		 else {
	.dbline 3890
; 		 	  //ERROR_LED_ON;
; 			  length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3891
; 		 	  frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3893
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
	.dbline 3895
; 		 	 
; 			  } 
	.dbline 3896
; 		 break;
	xjmp L316
L2615:
	.dbline 3898
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3899
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3900
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3902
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
	.dbline 3903
; 		 reboot_device = YES;
	ldi R24,1
	sts _reboot_device,R24
	.dbline 3904
; 		 break;
	xjmp L316
L2617:
	.dbline 3906
; 	case CANMSG_GET_SNMP_BASE:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3908
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3909
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3911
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
	.dbline 3912
; 		 break;
	xjmp L316
L2619:
	.dbline 3914
; 	case CANMSG_GET_SNMP_OID:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3916
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3917
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3919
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
	.dbline 3920
; 		 break;
	xjmp L316
L2621:
	.dbline 3922
; 	case CANMSG_GET_SNMP_TRAP:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3924
; 		 //COM_ERROR_LED_ON;
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3925
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3927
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
	.dbline 3928
; 		 break;
	xjmp L316
L315:
	.dbline 3931
; 	
; 	default:
; 	 	message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3933
; 		//COM_ERROR_LED_ON;
; 		length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3934
; 		frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 3936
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
	.dbline 3937
; 		}
L316:
	.dbline -2
L314:
	.dbline 0 ; func end
	adiw R28,6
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
_Parameter61B::
	.blkb 4
	.dbsym e Parameter61B _Parameter61B S[.2]
_Parameter61A::
	.blkb 4
	.dbsym e Parameter61A _Parameter61A S[.2]
_Parameter619::
	.blkb 4
	.dbsym e Parameter619 _Parameter619 S[.2]
_Parameter618::
	.blkb 4
	.dbsym e Parameter618 _Parameter618 S[.2]
_Parameter617::
	.blkb 4
	.dbsym e Parameter617 _Parameter617 S[.2]
_Parameter616::
	.blkb 4
	.dbsym e Parameter616 _Parameter616 S[.2]
_Parameter615::
	.blkb 4
	.dbsym e Parameter615 _Parameter615 S[.2]
_Parameter614::
	.blkb 4
	.dbsym e Parameter614 _Parameter614 S[.2]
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
