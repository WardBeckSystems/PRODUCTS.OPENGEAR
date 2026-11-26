	.module CAN.c
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
_CAN_FRAME_ID_LOW::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e CAN_FRAME_ID_LOW _CAN_FRAME_ID_LOW i
_CAN_FRAME_ID_HIGH::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e CAN_FRAME_ID_HIGH _CAN_FRAME_ID_HIGH i
_receptions::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e receptions _receptions c
_allow_tx::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e allow_tx _allow_tx c
_command_response::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e command_response _command_response c
_initial_start::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e initial_start _initial_start c
_time_elasped::
	.blkb 4
	.area idata
	.word 8000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e time_elasped _time_elasped l
_timer_constant::
	.blkb 4
	.area idata
	.word 8000,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e timer_constant _timer_constant l
_message_index::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e message_index _message_index c
_parameter_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e parameter_change _parameter_change c
_parameter_refresh::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e parameter_refresh _parameter_refresh c
_parameter_tx_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e parameter_tx_complete _parameter_tx_complete c
_MenuName_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,10
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 32,'I
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e MenuName_Message _MenuName_Message A[14:14]c
_MenuName1_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,14
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 32,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'i
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'g
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e MenuName1_Message _MenuName1_Message A[18:18]c
_MenuName0_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,12
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 32,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e MenuName0_Message _MenuName0_Message A[16:16]c
_Menu1OID_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Menu1OID_Message _Menu1OID_Message A[12:12]c
_Menu0OID_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Menu0OID_Message _Menu0OID_Message A[12:12]c
_MenuSet_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'S,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e MenuSet_Message _MenuSet_Message A[11:11]c
_MenuSet1_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'C,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'l,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e MenuSet1_Message _MenuSet1_Message A[12:12]c
_ParamOIDS_Message::
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,10
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[24:24]c
_ParamProductName_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'D,54
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParamProductName_Message _ParamProductName_Message A[11:11]c
_ParamManuName_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 6,18
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'W,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 45,'B
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'k,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'S,'y
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 's,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'m
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 's,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParamManuName_Message _ParamManuName_Message A[22:22]c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 7,6
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'I,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 's,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParamBoardRev_Message _ParamBoardRev_Message A[10:10]c
_ParamSoftwareRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 8,5
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,46
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 48,48
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParamSoftwareRev_Message _ParamSoftwareRev_Message A[9:9]c
_ParameterProduct_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,17
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 8,'P
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'd,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'c,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterProduct_Message _ParameterProduct_Message A[21:21]c
_ParameterManu_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 6,21
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 13,'M
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'n
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterManu_Message _ParameterManu_Message A[26:26]c
_ParameterBoard_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 7,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 10,'B
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'r,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 32,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'v
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterBoard_Message _ParameterBoard_Message A[23:23]c
_ParameterSoftware_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 8,22
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,7
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 13,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'w
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'r
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'R,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'v,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[26:26]c
_Parameter1_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,34
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'N,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 32,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Parameter1_Message _Parameter1_Message A[38:38]c
_Parameter2_Message::
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,34
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,20
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'N,'o
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 32,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'L
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'o,'c
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Parameter2_Message _Parameter2_Message A[38:38]c
_Parameter3_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,54
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 12,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'O,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'p
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 33,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Parameter3_Message _Parameter3_Message A[58:58]c
_Parameter4_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,54
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 12,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,32
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'O,'u
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 't,'p
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'u,'t
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 33,4
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'A
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'E,'S
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 49,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,'R
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'f
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 50,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Parameter4_Message _Parameter4_Message A[58:58]c
_Parameter5_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 3,37
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 4,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'Q,49
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 24,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 9,'D
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'i,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'b
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'l,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'd,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 8,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'b,'l
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Parameter5_Message _Parameter5_Message A[41:41]c
_Parameter6_Message::
	.blkb 2
	.area idata
	.byte 0,3
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 4,37
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 2,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 4,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'Q,50
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 24,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 9,'D
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'i,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'a,'b
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'l,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'd,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 8,'E
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'n,'a
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'b,'l
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'e,'d
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e Parameter6_Message _Parameter6_Message A[41:41]c
	.area lit(rom, con, rel)
_crcTable::
	.word 0
	.word 4489
	.word 8978
	.word 12955
	.word 17956
	.word 22445
	.word 25910
	.word 29887
	.word -29624
	.word -25151
	.word -20646
	.word -16685
	.word -13716
	.word -9243
	.word -5762
	.word -1801
	.word 4225
	.word 264
	.word 13203
	.word 8730
	.word 22181
	.word 18220
	.word 30135
	.word 25662
	.word -25399
	.word -29376
	.word -16421
	.word -20910
	.word -9491
	.word -13468
	.word -1537
	.word -6026
	.word 8450
	.word 12427
	.word 528
	.word 5017
	.word 26406
	.word 30383
	.word 17460
	.word 21949
	.word -21174
	.word -17213
	.word -29096
	.word -24623
	.word -5266
	.word -1305
	.word -14212
	.word -9739
	.word 12675
	.word 8202
	.word 4753
	.word 792
	.word 30631
	.word 26158
	.word 21685
	.word 17724
	.word -16949
	.word -21438
	.word -24871
	.word -28848
	.word -1041
	.word -5530
	.word -9987
	.word -13964
	.word 16900
	.word 21389
	.word 24854
	.word 28831
	.word 1056
	.word 5545
	.word 10034
	.word 14011
	.word -12724
	.word -8251
	.word -4770
	.word -809
	.word -30616
	.word -26143
	.word -21638
	.word -17677
	.word 21125
	.word 17164
	.word 29079
	.word 24606
	.word 5281
	.word 1320
	.word 14259
	.word 9786
	.word -8499
	.word -12476
	.word -545
	.word -5034
	.word -26391
	.word -30368
	.word -17413
	.word -21902
	.word 25350
	.word 29327
	.word 16404
	.word 20893
	.word 9506
	.word 13483
	.word 1584
	.word 6073
	.word -4274
	.word -313
	.word -13220
	.word -8747
	.word -22166
	.word -18205
	.word -30088
	.word -25615
	.word 29575
	.word 25102
	.word 20629
	.word 16668
	.word 13731
	.word 9258
	.word 5809
	.word 1848
	.word -49
	.word -4538
	.word -8995
	.word -12972
	.word -17941
	.word -22430
	.word -25863
	.word -29840
	.word -31736
	.word -27263
	.word -22758
	.word -18797
	.word -15828
	.word -11355
	.word -7874
	.word -3913
	.word 2112
	.word 6601
	.word 11090
	.word 15067
	.word 20068
	.word 24557
	.word 28022
	.word 31999
	.word -27511
	.word -31488
	.word -18533
	.word -23022
	.word -11603
	.word -15580
	.word -3649
	.word -8138
	.word 6337
	.word 2376
	.word 15315
	.word 10842
	.word 24293
	.word 20332
	.word 32247
	.word 27774
	.word -23286
	.word -19325
	.word -31208
	.word -26735
	.word -7378
	.word -3417
	.word -16324
	.word -11851
	.word 10562
	.word 14539
	.word 2640
	.word 7129
	.word 28518
	.word 32495
	.word 19572
	.word 24061
	.word -19061
	.word -23550
	.word -26983
	.word -30960
	.word -3153
	.word -7642
	.word -12099
	.word -16076
	.word 14787
	.word 10314
	.word 6865
	.word 2904
	.word 32743
	.word 28270
	.word 23797
	.word 19836
	.word -14836
	.word -10363
	.word -6882
	.word -2921
	.word -32728
	.word -28255
	.word -23750
	.word -19789
	.word 19012
	.word 23501
	.word 26966
	.word 30943
	.word 3168
	.word 7657
	.word 12146
	.word 16123
	.word -10611
	.word -14588
	.word -2657
	.word -7146
	.word -28503
	.word -32480
	.word -19525
	.word -24014
	.word 23237
	.word 19276
	.word 31191
	.word 26718
	.word 7393
	.word 3432
	.word 16371
	.word 11898
	.word -6386
	.word -2425
	.word -15332
	.word -10859
	.word -24278
	.word -20317
	.word -32200
	.word -27727
	.word 27462
	.word 31439
	.word 18516
	.word 23005
	.word 11618
	.word 15595
	.word 3696
	.word 8185
	.word -2161
	.word -6650
	.word -11107
	.word -15084
	.word -20053
	.word -24542
	.word -27975
	.word -31952
	.word 31687
	.word 27214
	.word 22741
	.word 18780
	.word 15843
	.word 11370
	.word 7921
	.word 3960
	.dbsym e crcTable _crcTable A[512:256]kI
	.area vector(rom, abs)
	.org 72
	jmp _can_rx_isr
	.area lit(rom, con, rel)
	.area text(rom, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbfunc e can_rx_isr _can_rx_isr fV
	.even
_can_rx_isr::
	xcall push_lset
	.dbline -1
	.dbline 200
; // CAN.C
; 
; //#include <iom128v.h>
; #include <ioCAN128v.h>
; #include <macros.h>
; #include "D6201A.h"
; #include "CANmsg.h"
; #include "common.h"
; #include "paramdef.h"
; #include "OpenGear.h"
; 
; #define  NO_MOb_buffers		15
; #define  NO_TX_MObs			0
; #define  BUFFER_SIZE		8
; 
; #define  MAX_RECEPTIONS 	10
; #define  TIMER_CONSTANT		8000
; #define  FRAME_TIMER_CONSTANT 80
; 
; ///////////////////////////////////////////////////////////
; 
; unsigned int CAN_FRAME_ID_LOW = 0, CAN_FRAME_ID_HIGH = 0;
; unsigned char receptions = 0, destination_address, message_type, message_type_response, length;
; unsigned char flags, frame_count, mob_temp;
; unsigned char allow_tx = NO, command_response = NO, initial_start = NO;
; unsigned long time_elasped = TIMER_CONSTANT, timer_constant = TIMER_CONSTANT;
; unsigned char message_test_buffer[100], message_index = 0;
; unsigned char parameter_change = NO, parameter_refresh = PARAMETER_MIN;
; unsigned char parameter_tx_complete = NO;
; 
; char MenuName_Message[] = {0x00, 0x00, 0x00, 10, chC, cha, chr, chd, SPACE, chI, chn, chf, cho, NULL}; 
; char MenuName1_Message[] = {0x00, 0x01, 0x00, 14, chC, cha, chr, chd, SPACE, chS, che, cht, cht, chi, chn, chg, chs, NULL}; 
; char MenuName0_Message[] = {0x00, 0x00, 0x01, 12, chC, cha, chr, chd, SPACE, chS, cht, cha, cht, chu, chs, NULL}; 
; char Menu1OID_Message[] = {0x00, 0x01, 0x00, 4, 0x03, 0x01, 0x03, 0x02, 0x03, 0x03, 0x03, 0x04}; 
; char Menu0OID_Message[] = {0x00, 0x00, 0x00, 4, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08}; 
; 
; char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; 	 					    0x03, 0x03, 0x03, 0x04, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08}; 
; 
; //char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; //	 					    0x03, 0x03, 0x03, 0x04}; 
; 							
; char ParamProductName_Message[] = {0x00, 0x01, 0x05, 7, chD, NO6, NO2, NO0, NO1, chA, NULL};
; char ParamManuName_Message[] = {0x00, 0x01, 0x06, 18, chW, cha, chr, chd, DASH, chB, che, chc, chk, 
; 	 						   SPACE, chS, chy, chs, cht, che, chm, chs, NULL};
; char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x08, 5, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; 							
; // Product Name 
; char ParameterProduct_Message[] = {0x00, 0x01, 0x05, 17, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 8, chP, chr, cho, chd, chu, chc, cht, NULL, NULL_CONSTRAINT, 0};
; // Manufacturer Name
; char ParameterManu_Message[] = {0x00, 0x01, 0x06, 21, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
; 							che, chr, NULL, NULL_CONSTRAINT, 0};
; 
; // Board Revision 
; char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 20, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
; 							NULL_CONSTRAINT, 0};
; 
; // Software Revision
; char ParameterSoftware_Message[] = {0x00, 0x01, 0x08, 22, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, NULL_CONSTRAINT, 0};
; 
; // AES1 
; char Parameter1_Message[] = {0x00, 0x02, 0x01, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO1, NULL, CHOICE_CONSTRAINT, 20,
; 							2, 0x00, 0x00, 8, chN, cho, SPACE, chL, cho, chc, chk, NULL, 0x00, 0x01, 5, 
; 							chL, cho, chc, chk, NULL};
; // AES2
; char Parameter2_Message[] = {0x00, 0x02, 0x02, 34, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 5, chA, chE, chS, NO2, NULL, CHOICE_CONSTRAINT, 20,
; 							2, 0x00, 0x00, 8, chN, cho, SPACE, chL, cho, chc, chk, NULL, 0x00, 0x01, 5, 
; 							chL, cho, chc, chk, NULL};
; 
; // AES1 OUTPUT SELECTOR
; char Parameter3_Message[] = {0x00, 0x03, 0x01, 54, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO, 12, chA, chE, chS, NO1, SPACE, chO, chu, cht, chp, chu, cht, NULL,
; 							CHOICE_CONSTRAINT, 33, 4, 0x00, 0x00, 5, chA, chE, chS, NO1, NULL, 0x00, 0x01, 5, 
; 							chA, chE, chS, NO2, NULL, 0x00, 0x02, 5, chR, che, chf, NO1, NULL, 0x00, 0x03, 5,
; 							chR, che, chf, NO2, NULL};
; 
; /// AES2 OUTPUT SELECTOR
; char Parameter4_Message[] = {0x00, 0x03, 0x02, 54, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO, 12, chA, chE, chS, NO2, SPACE, chO, chu, cht, chp, chu, cht, NULL,
; 							CHOICE_CONSTRAINT, 33, 4, 0x00, 0x00, 5, chA, chE, chS, NO1, NULL, 0x00, 0x01, 5, 
; 							chA, chE, chS, NO2, NULL, 0x00, 0x02, 5, chR, che, chf, NO1, NULL, 0x00, 0x03, 5,
; 							chR, che, chf, NO2, NULL};
; 
; // EQUALIZER1 
; char Parameter5_Message[] = {0x00, 0x03, 0x03, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO, 4, chE, chQ, NO1, NULL, CHOICE_CONSTRAINT, 24,
; 							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
; 							chE, chn, cha, chb, chl, che, chd, NULL};
; 
; // EQUALIZER2 
; char Parameter6_Message[] = {0x00, 0x03, 0x04, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_RADIO, 4, chE, chQ, NO2, NULL, CHOICE_CONSTRAINT, 24,
; 							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
; 							chE, chn, cha, chb, chl, che, chd, NULL};
; 
; 							
; 							
; extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active, select1, select2;
; extern unsigned char paes1_lock, paes2_lock, peq1_active, peq2_active, pselect1, pselect2;
; extern unsigned char reboot_device;
; 
; typedef struct {
; 		unsigned int length;
; 		unsigned int CRC;
; 		} MultiFrameMessage;
; 		
; MultiFrameMessage Parameter1, Parameter2, Parameter3;
; MultiFrameMessage Parameter4, Parameter5, Parameter6;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu0OID, Menu1OID, MenuSet, MenuSet1;
; MultiFrameMessage MenuName, MenuName0, MenuName1;
; MultiFrameMessage ParameterProduct, ParameterBoard, ParameterSoftware, ParameterManu;
; MultiFrameMessage ParamProductName, ParamBoardRev, ParamSoftwareRev, ParamManuName;
; 
; typedef struct {
; 		unsigned char length;
; 		//unsigned char idtag1;
; 		//unsigned char idtag2;
; 		//unsigned char idtag3;
; 		//unsigned char idtag4;
; 		unsigned char destination_address;
; 		unsigned char source_address;
; 		unsigned char priority;
; 		unsigned char flags;
; 		unsigned char message_type;
; 		unsigned char buffer[BUFFER_SIZE];
; 		} CanBuffer;
; CanBuffer MOb_buffer[NO_MOb_buffers];
; 
; void CANinit(void);
; void CANreset(void);
; #ifndef INTERRUPT
; void CANRX(void);
; #endif
; #ifdef INTERRUPT
; void CANRX(unsigned char MOB_identifier);
; #endif
; 
; int getMessageCrc(char* data, int length, int crc);
; //void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type);
; void CANTX(unsigned char MOB_identifier);
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index);
; void DATA_SETUP(void);
; 
; // Table used for computing the CRC
; const int crcTable[] =
; {
;  0x0000, 0x1189, 0x2312, 0x329B, 0x4624, 0x57AD, 0x6536, 0x74BF,
;  0x8C48, 0x9DC1, 0xAF5A, 0xBED3, 0xCA6C, 0xDBE5, 0xE97E, 0xF8F7,
;  0x1081, 0x0108, 0x3393, 0x221A, 0x56A5, 0x472C, 0x75B7, 0x643E,
;  0x9CC9, 0x8D40, 0xBFDB, 0xAE52, 0xDAED, 0xCB64, 0xF9FF, 0xE876,
;  0x2102, 0x308B, 0x0210, 0x1399, 0x6726, 0x76AF, 0x4434, 0x55BD,
;  0xAD4A, 0xBCC3, 0x8E58, 0x9FD1, 0xEB6E, 0xFAE7, 0xC87C, 0xD9F5,
;  0x3183, 0x200A, 0x1291, 0x0318, 0x77A7, 0x662E, 0x54B5, 0x453C,
;  0xBDCB, 0xAC42, 0x9ED9, 0x8F50, 0xFBEF, 0xEA66, 0xD8FD, 0xC974,
;  0x4204, 0x538D, 0x6116, 0x709F, 0x0420, 0x15A9, 0x2732, 0x36BB,
;  0xCE4C, 0xDFC5, 0xED5E, 0xFCD7, 0x8868, 0x99E1, 0xAB7A, 0xBAF3,
;  0x5285, 0x430C, 0x7197, 0x601E, 0x14A1, 0x0528, 0x37B3, 0x263A,
;  0xDECD, 0xCF44, 0xFDDF, 0xEC56, 0x98E9, 0x8960, 0xBBFB, 0xAA72,
;  0x6306, 0x728F, 0x4014, 0x519D, 0x2522, 0x34AB, 0x0630, 0x17B9,
;  0xEF4E, 0xFEC7, 0xCC5C, 0xDDD5, 0xA96A, 0xB8E3, 0x8A78, 0x9BF1,
;  0x7387, 0x620E, 0x5095, 0x411C, 0x35A3, 0x242A, 0x16B1, 0x0738,
;  0xFFCF, 0xEE46, 0xDCDD, 0xCD54, 0xB9EB, 0xA862, 0x9AF9, 0x8B70,
;  0x8408, 0x9581, 0xA71A, 0xB693, 0xC22C, 0xD3A5, 0xE13E, 0xF0B7,
;  0x0840, 0x19C9, 0x2B52, 0x3ADB, 0x4E64, 0x5FED, 0x6D76, 0x7CFF,
;  0x9489, 0x8500, 0xB79B, 0xA612, 0xD2AD, 0xC324, 0xF1BF, 0xE036,
;  0x18C1, 0x0948, 0x3BD3, 0x2A5A, 0x5EE5, 0x4F6C, 0x7DF7, 0x6C7E,
;  0xA50A, 0xB483, 0x8618, 0x9791, 0xE32E, 0xF2A7, 0xC03C, 0xD1B5,
;  0x2942, 0x38CB, 0x0A50, 0x1BD9, 0x6F66, 0x7EEF, 0x4C74, 0x5DFD,
;  0xB58B, 0xA402, 0x9699, 0x8710, 0xF3AF, 0xE226, 0xD0BD, 0xC134,
;  0x39C3, 0x284A, 0x1AD1, 0x0B58, 0x7FE7, 0x6E6E, 0x5CF5, 0x4D7C,
;  0xC60C, 0xD785, 0xE51E, 0xF497, 0x8028, 0x91A1, 0xA33A, 0xB2B3,
;  0x4A44, 0x5BCD, 0x6956, 0x78DF, 0x0C60, 0x1DE9, 0x2F72, 0x3EFB,
;  0xD68D, 0xC704, 0xF59F, 0xE416, 0x90A9, 0x8120, 0xB3BB, 0xA232,
;  0x5AC5, 0x4B4C, 0x79D7, 0x685E, 0x1CE1, 0x0D68, 0x3FF3, 0x2E7A,
;  0xE70E, 0xF687, 0xC41C, 0xD595, 0xA12A, 0xB0A3, 0x8238, 0x93B1,
;  0x6B46, 0x7ACF, 0x4854, 0x59DD, 0x2D62, 0x3CEB, 0x0E70, 0x1FF9,
;  0xF78F, 0xE606, 0xD49D, 0xC514, 0xB1AB, 0xA022, 0x92B9, 0x8330,
;  0x7BC7, 0x6A4E, 0x58D5, 0x495C, 0x3DE3, 0x2C6A, 0x1EF1, 0x0F78
; };
; 
; /** Compute the CRC for a byte - private inline version */
; #define updateCrc(data, crc) (((crc >> 8) & 0xff) ^ crcTable [(crc ^ data) & 0xff])
; 
; #ifdef INTERRUPT
; /** CAN interrupt handler **/
; #pragma interrupt_handler can_rx_isr:iv_CAN
; void can_rx_isr(void)
; {
	.dbline 201
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L4
X0:
	.dbline 201
	.dbline 202
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 203
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 204
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 205
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 206
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 207
; 	}
	xjmp L5
L4:
	.dbline 208
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L6
X1:
	.dbline 208
	.dbline 209
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 210
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 211
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 212
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 213
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 214
; 	}
	xjmp L7
L6:
	.dbline 215
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L8
X2:
	.dbline 215
	.dbline 216
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 217
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 218
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 219
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 220
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 221
; 	}
	xjmp L9
L8:
	.dbline 222
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L10
X3:
	.dbline 222
	.dbline 223
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 224
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 225
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 226
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 227
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 228
; 	}
	xjmp L11
L10:
	.dbline 229
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L12
X4:
	.dbline 229
	.dbline 230
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 231
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 232
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 233
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 234
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 235
; 	}
	xjmp L13
L12:
	.dbline 243
; /* else if ((CANSIT1 & BIT1) == BIT1){	// MOb9 interrupt (SIT9=1)
;  	CANPAGE = (0x09 << 4);		// select MOb9
; 	CANSTMOB = 0x00;   			// reset MOb9 status
; 	CANRX(9);
; 	CANCDMOB = 0x88;			// reception enable
; 	CANTX(9);
; 	}*/
;  else if ((CANSIT1 & BIT0) == BIT0){	// MOb8 interrupt (SIT8=1)
	lds R24,225
	andi R24,1
	cpi R24,1
	brne L14
X5:
	.dbline 243
	.dbline 244
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 245
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 246
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 247
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 249
; 	//CANTX(9);
; 	}
	xjmp L15
L14:
	.dbline 250
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L16
X6:
	.dbline 250
	.dbline 251
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 252
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 253
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 254
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 256
; 	//CANTX(9);
; 	}
	xjmp L17
L16:
	.dbline 257
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L18
X7:
	.dbline 257
	.dbline 258
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 259
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 260
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 261
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 263
; 	//CANTX(9);
; 	}
	xjmp L19
L18:
	.dbline 264
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L20
X8:
	.dbline 264
	.dbline 265
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 266
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 267
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 268
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 270
; 	//CANTX(9);
; 	}
	xjmp L21
L20:
	.dbline 271
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L22
X9:
	.dbline 271
	.dbline 272
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 273
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 274
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 275
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 277
; 	//CANTX(9);
; 	}
	xjmp L23
L22:
	.dbline 278
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L24
X10:
	.dbline 278
	.dbline 279
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 280
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 281
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 282
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 284
; 	//CANTX(9);
; 	}
	xjmp L25
L24:
	.dbline 285
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L26
X11:
	.dbline 285
	.dbline 286
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 287
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 288
; 	CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 289
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 290
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 291
; 	}
	xjmp L27
L26:
	.dbline 292
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L28
X12:
	.dbline 292
	.dbline 293
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 294
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 295
; 	CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 296
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 297
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 298
; 	}
	xjmp L29
L28:
	.dbline 299
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L30
X13:
	.dbline 299
	.dbline 300
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 301
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 302
; 	CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 303
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 304
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 305
; 	}
L30:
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
L7:
L5:
	.dbline -2
L3:
	.dbline 0 ; func end
	xcall pop_lset
	reti
	.dbend
	.dbfunc e CANRX _CANRX fV
; message_length -> R22
;              i -> R20
; MOB_identifier -> R10
	.even
_CANRX::
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 310
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 311
;  unsigned char message_length = 0;
	clr R22
	.dbline 312
;  unsigned char i = 0;
	clr R20
	.dbline 314
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 315
;  MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 317
;   	 
;  if ((message_length != 0) && (MOb_buffer[MOB_identifier].destination_address == mod_address)){
	tst R22
	brne X19
	xjmp L34
X19:
X14:
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R3,_mod_address
	cp R2,R3
	breq X20
	xjmp L34
X20:
X15:
	.dbline 317
	.dbline 319
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 320
; 	 ERROR_LED_OFF;
	cbi 0x5,1
	.dbline 321
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 322
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 324
; 		 
; 	 MOb_buffer[MOB_identifier].length = message_length;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	std z+0,R22
	.dbline 326
; 	  
;   	 MOb_buffer[MOB_identifier].flags = ((CANIDT4 & 0xF8) >> 3);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R24,240
	andi R24,248
	lsr R24
	lsr R24
	lsr R24
	std z+0,R24
	.dbline 327
;   	 MOb_buffer[MOB_identifier].message_type = CANIDT3;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,241
	std z+0,R2
	.dbline 328
;   	 MOb_buffer[MOB_identifier].destination_address = (CANIDT2 & 0x3F);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,63
	std z+0,R24
	.dbline 329
;   	 MOb_buffer[MOB_identifier].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R24,242
	andi R24,192
	mov R2,R24
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lds R24,243
	andi R24,15
	lsl R24
	lsl R24
	or R24,R2
	std z+0,R24
	.dbline 330
; 	 MOb_buffer[MOB_identifier].priority = ((CANIDT1 & 0xC0) >> 6);
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	lds R24,243
	andi R24,192
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	lsr R24
	std z+0,R24
	.dbline 332
; 	 	 
; 	 destination_address = MOb_buffer[MOB_identifier].source_address;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _destination_address,R2
	.dbline 333
; 	 message_type = MOb_buffer[MOB_identifier].message_type;
	ldi R24,14
	mul R24,R10
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _message_type,R2
	.dbline 335
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 336
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L44
X16:
	.dbline 337
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L45
L44:
	.dbline 339
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L45:
	.dbline 341
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L49
L46:
	.dbline 341
	.dbline 342
; 	   	  WDR();
	wdr
	.dbline 343
; 		  MOb_buffer[MOB_identifier].buffer[i] = 0x00;
	ldi R24,14
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R20
	clr R31
	add R30,R2
	adc R31,R3
	clr R2
	std z+0,R2
	.dbline 344
; 		  }
L47:
	.dbline 341
	inc R20
L49:
	.dbline 341
	cpi R20,8
	brlo L46
X17:
	.dbline 345
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L54
L51:
	.dbline 345
	.dbline 346
; 	   	  WDR();
	wdr
	.dbline 347
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 348
; 		  MOb_buffer[MOB_identifier].buffer[i] = CANMSG;
	ldi R24,14
	mul R24,R10
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R20
	clr R31
	add R30,R2
	adc R31,R3
	lds R2,250
	std z+0,R2
	.dbline 349
; 		  }
L52:
	.dbline 345
	inc R20
L54:
	.dbline 345
	cp R20,R22
	brlo L51
X18:
	.dbline 351
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 352
; 	 }
L34:
	.dbline -2
L32:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r message_length 22 c
	.dbsym r i 20 c
	.dbsym r MOB_identifier 10 c
	.dbend
	.dbfunc e getMessageCrc _getMessageCrc fI
;           temp -> R22
;             ix -> R20,R21
;            crc -> R10,R11
;         length -> R14,R15
;           data -> R12,R13
	.even
_getMessageCrc::
	xcall push_xgsetF0FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+10
	ldd R11,y+11
	.dbline -1
	.dbline 375
; 	 
; 	 
; /* else{
;     if (receptions >= MAX_RECEPTIONS){
;   	 allow_tx = YES;
; 	 receptions = 0;
; 	 }
;     else
;      receptions++;*/
;   //}
; }
; 
; #endif
; 
; /************************************************************
; * Compute the CRC for a message (array of bytes).
; * @param data - byte array to process
; * @param length - number of bytes to process
; * @param crc - the starting crc value
; * @return - the updated crc value
; */
; int getMessageCrc(char* data, int length, int crc)
; {
	.dbline 379
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L60
L57:
	.dbline 379
	.dbline 380
;  	 crc = updateCrc(data[ix], crc);
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R2,z+0
	clr R3
	movw R18,R10
	eor R18,R2
	eor R19,R3
	andi R19,0
	ldi R16,2
	ldi R17,0
	xcall empy16s
	movw R30,R16
	ldi R24,<_crcTable
	ldi R25,>_crcTable
	add R30,R24
	adc R31,R25
	lpm R2,Z+
	lpm R3,Z
	movw R24,R10
	mov R24,R25
	clr R25
	sbrc R24,7
	com R25
	andi R25,0
	movw R10,R24
	eor R10,R2
	eor R11,R3
	.dbline 381
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 382
; 	 }
L58:
	.dbline 379
	subi R20,255  ; offset = 1
	sbci R21,255
L60:
	.dbline 379
	cp R20,R14
	cpc R21,R15
	brlt L57
X21:
	.dbline 383
;  return crc;
	movw R16,R10
	.dbline -2
L56:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r temp 22 c
	.dbsym r ix 20 I
	.dbsym r crc 10 I
	.dbsym r length 14 I
	.dbsym r data 12 pc
	.dbend
	.dbfunc e CANreset _CANreset fV
;              i -> R16
;              j -> R18
	.even
_CANreset::
	.dbline -1
	.dbline 387
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 388
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 388
	clr R18
	xjmp L63
L62:
	.dbline 389
;  while (i < 2){   //RX MObs
	.dbline 390
;  	 WDR();
	wdr
	.dbline 392
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 394
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 396
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 403
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 404
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 405
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 406
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 407
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 410
; 	 //MOb_buffer[i].destination_address = mod_address;
; 	 //MOb_buffer[i].source_address = 0x11;
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 419
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 425
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 426
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 428
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 431
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 434
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 437
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 438
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 440
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 441
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 443
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 444
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 446
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L74
L71:
	.dbline 447
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L72:
	.dbline 446
	inc R18
L74:
	.dbline 446
	cpi R18,8
	brlo L71
X22:
	.dbline 448
;  	 i++;
	inc R16
	.dbline 449
; 	 }
L63:
	.dbline 389
	cpi R16,2
	brsh X30
	xjmp L62
X30:
X23:
	xjmp L76
L75:
	.dbline 452
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 453
;  	 WDR();
	wdr
	.dbline 455
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 457
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 459
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 466
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 467
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 468
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 469
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 470
; 	 MOb_buffer[i].source_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 471
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 474
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[i].flags << 3);
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	sts 240,R2
	.dbline 477
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[i].message_type;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 480
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
	ldi R24,14
	mul R24,R16
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,3
	mov R2,R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	or R3,R2
	sts 242,R3
	.dbline 483
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
	ldi R24,14
	mul R24,R16
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,60
	lsr R24
	lsr R24
	or R24,R2
	sts 243,R24
	.dbline 491
; 	  
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 //CANIDM2 = 0xFF;
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 492
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 493
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 494
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 496
; 	 
; 	 WDR();
	wdr
	.dbline 499
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 500
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 502
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 503
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 505
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 506
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 508
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L92
L89:
	.dbline 509
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L90:
	.dbline 508
	inc R18
L92:
	.dbline 508
	cpi R18,8
	brlo L89
X24:
	.dbline 510
;      i++;
	inc R16
	.dbline 511
;  	 }
L76:
	.dbline 452
	cpi R16,10
	brsh X31
	xjmp L75
X31:
X25:
	xjmp L94
L93:
	.dbline 514
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 515
;  	 WDR();
	wdr
	.dbline 517
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 519
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 521
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 528
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 529
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 530
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 531
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 532
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 533
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 543
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 553
; 	  	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  
; 	 
; 	 
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 556
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 557
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 559
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 562
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 565
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 566
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 568
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 569
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 571
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 572
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 574
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L105
L102:
	.dbline 575
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L103:
	.dbline 574
	inc R18
L105:
	.dbline 574
	cpi R18,8
	brlo L102
X26:
	.dbline 576
;      i++;
	inc R16
	.dbline 577
;  	 }
L94:
	.dbline 514
	cpi R16,14
	brsh X32
	xjmp L93
X32:
X27:
	xjmp L107
L106:
	.dbline 579
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 580
;  	 WDR();
	wdr
	.dbline 582
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 584
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 586
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 593
;  	 // CAN Identifier Tag Registers
;  	 //CANIDT4 = 0x00;
;  	 //CANIDT3 = 0x00;
;  	 //CANIDT2 = 0x00;
;  	 //CANIDT1 = 0x00;
; 	 
; 	 MOb_buffer[i].length = 6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldi R24,6
	std z+0,R24
	.dbline 594
; 	 MOb_buffer[i].flags = 3;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldi R24,3
	std z+0,R24
	.dbline 595
; 	 MOb_buffer[i].message_type = 0x10;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldi R24,16
	std z+0,R24
	.dbline 596
; 	 MOb_buffer[i].destination_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 597
; 	 MOb_buffer[i].source_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 598
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 608
; 	   
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  //CANIDT4 = (MOb_buffer[i].flags << 3);
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  //CANIDT3 = MOb_buffer[i].message_type;
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  //CANIDT2 = MOb_buffer[i].destination_address | ((MOb_buffer[i].source_address & 0x03) << 6);
; 	  CANIDT2 = MOb_buffer[i].destination_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 242,R2
	.dbline 618
; 	  	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  
; 	 
; 	 
;  	 // CAN Identifier Mask Registers
;  	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 621
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 622
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 624
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 627
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 630
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 631
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 633
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 634
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 636
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 637
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 639
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L118
L115:
	.dbline 640
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L116:
	.dbline 639
	inc R18
L118:
	.dbline 639
	cpi R18,8
	brlo L115
X28:
	.dbline 641
;      i++;
	inc R16
	.dbline 642
;  	 }
L107:
	.dbline 579
	cpi R16,14
	brne X33
	xjmp L106
X33:
X29:
	.dbline -2
L61:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbsym r j 18 c
	.dbend
	.dbfunc e CANinit _CANinit fV
;           temp -> <dead>
	.even
_CANinit::
	.dbline -1
	.dbline 647
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 650
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 651
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 654
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 655
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 657
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 660
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 662
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 664
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 666
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 668
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 669
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 670
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 684
;  // CAN Timer Control Register
; // CANTCON = 0x00;
;  // CAN Timer Registers
; // CANTIMH = 0x00;
; // CANTIML = 0x00;
;  // CAN TTC Timer Registers
; // CANTTCH = 0x00;
; // CANTTCL = 0x00;
;  // CAN Transmit Error Counter Register
; // CANTEC = 0x00;
;  // CAN Receive Error Counter Register
; // CANREC = 0x00;*/
;    
;    DATA_SETUP();
	xcall _DATA_SETUP
	.dbline -2
L119:
	.dbline 0 ; func end
	ret
	.dbsym l temp 1 c
	.dbend
	.dbfunc e DATA_SETUP _DATA_SETUP fV
;           temp -> R20
	.even
_DATA_SETUP::
	xcall push_xgset300C
	sbiw R28,2
	.dbline -1
	.dbline 690
;    
;       
; }
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 693
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 694
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 695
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
	.dbline 697
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 698
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 699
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
	.dbline 701
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 702
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 703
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
	.dbline 705
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 706
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 707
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
	.dbline 709
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 710
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 711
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
	.dbline 713
; 
;    temp = sizeof(Menu0OID_Message);
	.dbline 714
;    Menu0OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu0OID+1,R3
	sts _Menu0OID,R2
	.dbline 715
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
	.dbline 717
; 
;    temp = sizeof(Menu1OID_Message);
	.dbline 718
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 719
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
	.dbline 721
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,24
	.dbline 722
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 723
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
	.dbline 725
;    
;    temp = sizeof(Parameter1_Message);
	ldi R20,38
	.dbline 726
;    Parameter1.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter1+1,R3
	sts _Parameter1,R2
	.dbline 727
;    Parameter1.CRC = getMessageCrc(Parameter1_Message, Parameter1.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter1
	lds R19,_Parameter1+1
	ldi R16,<_Parameter1_Message
	ldi R17,>_Parameter1_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter1+2+1,R11
	sts _Parameter1+2,R10
	.dbline 729
;    
;    temp = sizeof(Parameter2_Message);
	.dbline 730
;    Parameter2.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2+1,R3
	sts _Parameter2,R2
	.dbline 731
;    Parameter2.CRC = getMessageCrc(Parameter2_Message, Parameter2.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter2
	lds R19,_Parameter2+1
	ldi R16,<_Parameter2_Message
	ldi R17,>_Parameter2_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter2+2+1,R11
	sts _Parameter2+2,R10
	.dbline 733
;    
;    temp = sizeof(Parameter3_Message);
	ldi R20,58
	.dbline 734
;    Parameter3.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3+1,R3
	sts _Parameter3,R2
	.dbline 735
;    Parameter3.CRC = getMessageCrc(Parameter3_Message, Parameter3.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter3
	lds R19,_Parameter3+1
	ldi R16,<_Parameter3_Message
	ldi R17,>_Parameter3_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter3+2+1,R11
	sts _Parameter3+2,R10
	.dbline 737
;    
;    temp = sizeof(Parameter4_Message);
	.dbline 738
;    Parameter4.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter4+1,R3
	sts _Parameter4,R2
	.dbline 739
;    Parameter4.CRC = getMessageCrc(Parameter4_Message, Parameter4.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter4
	lds R19,_Parameter4+1
	ldi R16,<_Parameter4_Message
	ldi R17,>_Parameter4_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter4+2+1,R11
	sts _Parameter4+2,R10
	.dbline 741
;    
;    temp = sizeof(Parameter5_Message);
	ldi R20,41
	.dbline 742
;    Parameter5.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter5+1,R3
	sts _Parameter5,R2
	.dbline 743
;    Parameter5.CRC = getMessageCrc(Parameter5_Message, Parameter5.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter5
	lds R19,_Parameter5+1
	ldi R16,<_Parameter5_Message
	ldi R17,>_Parameter5_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter5+2+1,R11
	sts _Parameter5+2,R10
	.dbline 745
;    
;    temp = sizeof(Parameter6_Message);
	.dbline 746
;    Parameter6.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter6+1,R3
	sts _Parameter6,R2
	.dbline 747
;    Parameter6.CRC = getMessageCrc(Parameter6_Message, Parameter6.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_Parameter6
	lds R19,_Parameter6+1
	ldi R16,<_Parameter6_Message
	ldi R17,>_Parameter6_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _Parameter6+2+1,R11
	sts _Parameter6+2,R10
	.dbline 749
;    
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,21
	.dbline 750
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 751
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
	.dbline 753
;    
;    temp = sizeof(ParameterBoard_Message);
	ldi R20,23
	.dbline 754
;    ParameterBoard.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterBoard+1,R3
	sts _ParameterBoard,R2
	.dbline 755
;    ParameterBoard.CRC = getMessageCrc(ParameterBoard_Message, ParameterBoard.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParameterBoard
	lds R19,_ParameterBoard+1
	ldi R16,<_ParameterBoard_Message
	ldi R17,>_ParameterBoard_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParameterBoard+2+1,R11
	sts _ParameterBoard+2,R10
	.dbline 757
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,26
	.dbline 758
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 759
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
	.dbline 761
; 
;    temp = sizeof(ParameterManu_Message);
	.dbline 762
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 763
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
	.dbline 765
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 766
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 767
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
	.dbline 769
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,22
	.dbline 770
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 771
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
	.dbline 773
;    
;    temp = sizeof(ParamBoardRev_Message);
	ldi R20,10
	.dbline 774
;    ParamBoardRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamBoardRev+1,R3
	sts _ParamBoardRev,R2
	.dbline 775
;    ParamBoardRev.CRC = getMessageCrc(ParamBoardRev_Message, ParamBoardRev.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamBoardRev
	lds R19,_ParamBoardRev+1
	ldi R16,<_ParamBoardRev_Message
	ldi R17,>_ParamBoardRev_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamBoardRev+2+1,R11
	sts _ParamBoardRev+2,R10
	.dbline 777
;   	
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 778
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 779
;    ParamSoftwareRev.CRC = getMessageCrc(ParamSoftwareRev_Message, ParamSoftwareRev.length, 0);
	clr R2
	std y+1,R3
	std y+0,R2
	lds R18,_ParamSoftwareRev
	lds R19,_ParamSoftwareRev+1
	ldi R16,<_ParamSoftwareRev_Message
	ldi R17,>_ParamSoftwareRev_Message
	xcall _getMessageCrc
	movw R10,R16
	sts _ParamSoftwareRev+2+1,R11
	sts _ParamSoftwareRev+2,R10
	.dbline -2
L120:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgset300C
	.dbsym r temp 20 c
	.dbend
	.dbfunc e CANTX _CANTX fV
;              j -> R12
; message_length -> R20
;              i -> R10
; MOB_identifier -> R16
	.even
_CANTX::
	xcall push_xgset303C
	.dbline -1
	.dbline 866
;   	   
; }
;  
; #ifndef INTERRUPT
; /**********************************************************/
; void CANRX(void)
; {
;  unsigned char message_length = 0;
;  unsigned char i = 0, j = NO_TX_MObs;
;   
;  while (j < NO_MOb_buffers){
;  	 WDR();
; 	 // CAN Page MOb Register
;  	 //CANPAGE = (0x00 | j);
; 	 CANPAGE = (j << 4);
; 	 
;  	 if ((CANSTMOB & BIT5) != 0){
;  	   if ((CANSTMOB & BIT7) != 0){
; 	   	  CANSTMOB = 0x00;
; 		  NOP();
; 		  }
; 	   else{
; 	   	  //CANSTMOB = 0x00;
; 		  message_length = (CANCDMOB & 0x0F);
; 	  	  if (message_length != 0){
; 		  	 MOb_buffer[j].length = message_length;
; 		  
; 		  	 //MOb_buffer[j].idtag4 = ((CANIDT4 & 0xF8) >> 3);
; 		  	 //MOb_buffer[j].idtag3 = CANIDT3;
; 		  	 //MOb_buffer[j].idtag2 = CANIDT2;
; 		  	 //MOb_buffer[j].idtag1 = CANIDT1;
; 		  
; 		  	 MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 		  	 MOb_buffer[j].message_type = CANIDT3;
; 		  	 MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 		  	 MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 6);
; 			 MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 		  	 
; 		  
; 		  	 for (i = 0; i < BUFFER_SIZE; i++){
; 	  	  	  WDR();
; 			  MOb_buffer[j].buffer[i] = 0x00;
; 		  	  }
; 	      	 for (i = 0; i < message_length; i++){
; 	  	  	  WDR();
; 			  CANPAGE = (CANPAGE | i);
; 			  MOb_buffer[j].buffer[i] = CANMSG;
; 		  	  }
; 	      	 //CANreset();
; 	  	  	 //CANPAGE = 0x00;
;  	  	  	 }
; 			}
; 	   }
; 	j++;
; 	}
; }
; #endif
; 
; /**********************************************************
; Priority b15,b14 of CAN_HIGH
; Version b13,b12 of CAN_HIGH =0
; Source Add b11-b6 of CAN_HIGH
; Dest. Add b5-b0 of CAN_HIGH
; 
; Mess. Type b15-b8 of CAN_LOW
; Flags      b7-b0 of CAN_LOW
; *
; void CAN_FRAME_ID_SETUP(unsigned char destination, unsigned char message_type)
; {
;  CAN_FRAME_ID_HIGH = 0;
;  CAN_FRAME_ID_LOW = 0;
;  
;  // add source address to CAN FRAME
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | mod_address;
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH << 6;
;  
;  // add destination address to CAN FRAME
;  CAN_FRAME_ID_HIGH = CAN_FRAME_ID_HIGH | destination;
;  
;  // add message type to CAN FRAME
;  CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW | message_type;
;  CAN_FRAME_ID_LOW = CAN_FRAME_ID_LOW << 8;
;  
; }
; /**********************************************************/
; void CANTX(unsigned char MOB_identifier)
; {
	.dbline 867
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 868
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 868
	clr R12
	.dbline 871
;  
; // j = NO_TX_MObs;
;  if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X37
	xjmp L144
X37:
X34:
	.dbline 871
	.dbline 872
;  	 WDR();
	wdr
	.dbline 874
; 	 
; 	 MOb_buffer[MOB_identifier].length = length;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	lds R2,_length
	std z+0,R2
	.dbline 875
; 	 MOb_buffer[MOB_identifier].flags = flags;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	lds R2,_flags
	std z+0,R2
	.dbline 876
; 	 MOb_buffer[MOB_identifier].message_type = message_type_response;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	lds R2,_message_type_response
	std z+0,R2
	.dbline 877
; 	 MOb_buffer[MOB_identifier].destination_address = destination_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	lds R2,_destination_address
	std z+0,R2
	.dbline 879
; 	 //MOb_buffer[MOB_identifier].destination_address = CANADDR_TRAP;
; 	 MOb_buffer[MOB_identifier].source_address = mod_address;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	add R30,R24
	adc R31,R25
	lds R2,_mod_address
	std z+0,R2
	.dbline 880
; 	 MOb_buffer[MOB_identifier].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 884
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 886
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L154
L151:
	.dbline 886
	.dbline 887
; 	   	  WDR();
	wdr
	.dbline 888
; 		  CANMSG = MOb_buffer[MOB_identifier].buffer[i];
	ldi R24,14
	mul R24,R16
	movw R2,R0
	ldi R24,<_MOb_buffer+6
	ldi R25,>_MOb_buffer+6
	add R2,R24
	adc R3,R25
	mov R30,R10
	clr R31
	add R30,R2
	adc R31,R3
	ldd R2,z+0
	sts 250,R2
	.dbline 889
; 	  	  }
L152:
	.dbline 886
	inc R10
L154:
	.dbline 886
	lds R2,_length
	cp R10,R2
	brlo L151
X35:
	.dbline 892
; 	
;    	  //MOb_buffer[j].flags = ((CANIDT4 & 0xF8) >> 3);
; 	  CANIDT4 = (MOb_buffer[MOB_identifier].flags << 3);
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+4
	ldi R25,>_MOb_buffer+4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	sts 240,R2
	.dbline 895
; 	  
; 	  //MOb_buffer[j].message_type = CANIDT3;
; 	  CANIDT3 = MOb_buffer[MOB_identifier].message_type;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+5
	ldi R25,>_MOb_buffer+5
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts 241,R2
	.dbline 898
; 	  
; 	  //MOb_buffer[j].destination_address = (CANIDT2 & 0x3F);
; 	  CANIDT2 = MOb_buffer[MOB_identifier].destination_address | ((MOb_buffer[MOB_identifier].source_address & 0x03) << 6);
	ldi R24,14
	mul R24,R16
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,3
	mov R2,R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R3,z+0
	or R3,R2
	sts 242,R3
	.dbline 901
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  CANIDT1 = ((MOb_buffer[MOB_identifier].source_address & 0x3C) >> 2) | (MOb_buffer[MOB_identifier].priority << 6);
	ldi R24,14
	mul R24,R16
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	ldi R24,<_MOb_buffer+2
	ldi R25,>_MOb_buffer+2
	movw R30,R0
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	andi R24,60
	lsr R24
	lsr R24
	or R24,R2
	sts 243,R24
	.dbline 906
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 907
; 	  CANCDMOB = CANCDMOB | MOb_buffer[MOB_identifier].length | BIT6;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer
	ldi R25,>_MOb_buffer
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	lds R24,239
	or R24,R2
	ori R24,64
	sts 239,R24
	xjmp L163
L162:
	.dbline 910
; 	  
; 	  while ((CANSTMOB & BIT6) == 0x00)
; 	  		WDR();
	wdr
L163:
	.dbline 909
	lds R2,238
	sbrs R2,6
	rjmp L162
X36:
	.dbline 912
; 	
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 913
; 	}
L144:
	.dbline -2
L143:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r j 12 c
	.dbsym r message_length 20 c
	.dbsym r i 10 c
	.dbsym r MOB_identifier 16 c
	.dbend
	.dbfunc e CAN_TX_TIMER _CAN_TX_TIMER fV
	.even
_CAN_TX_TIMER::
	xcall push_xgsetF000
	.dbline -1
	.dbline 917
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 918
;  if (allow_tx == NO){
	lds R2,_allow_tx
	tst R2
	breq X52
	xjmp L166
X52:
X38:
	.dbline 918
	.dbline 920
;  	//if (time_elasped >= TIMER_CONSTANT){
; 	if (time_elasped >= timer_constant){
	lds R4,_timer_constant+2
	lds R5,_timer_constant+2+1
	lds R2,_timer_constant
	lds R3,_timer_constant+1
	lds R8,_time_elasped+2
	lds R9,_time_elasped+2+1
	lds R6,_time_elasped
	lds R7,_time_elasped+1
	cp R6,R2
	cpc R7,R3
	cpc R8,R4
	cpc R9,R5
	brsh X53
	xjmp L168
X53:
X39:
	.dbline 920
	.dbline 921
; 	   allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 922
; 	   if ((frame_count == 0) && (initial_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X54
	xjmp L170
X54:
X40:
	lds R2,_initial_start
	tst R2
	brne L170
X41:
	.dbline 922
	.dbline 923
; 	   	  COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 924
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 926
; 		  //destination_address = GEAR_CONTROLLER;
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 928
; 			
; 		  message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 929
; 	   	  length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 930
; 		  MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 932
; 		  // OID for which the value will be provided
; 		  MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 933
; 		  MOb_buffer[9].buffer[2] = 0x01; // Device Name OID = 2.1
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 935
; 		  // data field length  = 1
; 		  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 937
; 		  // value
; 		  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 938
; 		  MOb_buffer[9].buffer[5] = 0x00;
	sts _MOb_buffer+126+6+5,R2
	.dbline 940
; 		    
; 		  timer_constant = TIMER_CONSTANT;
	ldi R20,64
	ldi R21,31
	ldi R22,0
	ldi R23,0
	sts _timer_constant+1,R21
	sts _timer_constant,R20
	sts _timer_constant+2+1,R23
	sts _timer_constant+2,R22
	.dbline 941
; 		  initial_start = YES;
	ldi R24,1
	sts _initial_start,R24
	.dbline 943
; 			
; 		  CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 944
; 	   	  time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 945
; 	   	  }
	xjmp L167
L170:
	.dbline 946
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X55
	xjmp L189
X55:
X42:
	.dbline 946
	.dbline 947
;     		COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 948
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 950
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 952
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R2,_parameter_refresh
	tst R2
	brne L191
X43:
	.dbline 952
	.dbline 953
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 954
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 955
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 957
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 958
; 			   MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 960
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 962
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L204
X44:
	.dbline 962
	.dbline 963
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 964
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 965
; 			   	  }
	xjmp L192
L204:
	.dbline 966
; 			   else{
	.dbline 967
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 968
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 969
; 			   	  }
	.dbline 970
; 			   }
	xjmp L192
L191:
	.dbline 972
; 			
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	brne L218
X45:
	.dbline 972
	.dbline 973
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 974
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 975
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 977
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 978
; 			   MOb_buffer[9].buffer[2] = 0x02;
	sts _MOb_buffer+126+6+2,R24
	.dbline 980
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	sts _MOb_buffer+126+6+3,R24
	.dbline 982
; 		 	   // value
; 		 	   if (aes2_lock != NO_LOCK){  // AES1
	lds R2,_aes2_lock
	tst R2
	breq L231
X46:
	.dbline 982
	.dbline 983
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 984
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 985
; 			   	  }
	xjmp L219
L231:
	.dbline 986
; 			   else{
	.dbline 987
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 988
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 989
; 			   	  }
	.dbline 990
; 			   }
	xjmp L219
L218:
	.dbline 992
; 			
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,2
	brne L245
X47:
	.dbline 992
	.dbline 993
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 994
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 995
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 997
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 998
; 			   MOb_buffer[9].buffer[2] = 0x03;
	sts _MOb_buffer+126+6+2,R24
	.dbline 1000
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1002
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L258
X48:
	.dbline 1002
	.dbline 1003
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 1004
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1005
; 			   	  }
	xjmp L246
L258:
	.dbline 1006
; 			   else{
	.dbline 1007
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1008
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 1009
; 			   	  }
	.dbline 1010
; 			   }
	xjmp L246
L245:
	.dbline 1012
; 			
; 			else if (parameter_refresh == EQ2_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,3
	brne L272
X49:
	.dbline 1012
	.dbline 1013
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1014
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1015
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1017
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 1018
; 			   MOb_buffer[9].buffer[2] = 0x04;
	ldi R24,4
	sts _MOb_buffer+126+6+2,R24
	.dbline 1020
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1022
; 		 	   // value
; 		 	   if (eq2_active == YES){  // EQ2
	lds R24,_eq2_active
	cpi R24,1
	brne L285
X50:
	.dbline 1022
	.dbline 1023
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 1024
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1025
; 			   	  }
	xjmp L286
L285:
	.dbline 1026
; 			   else{
	.dbline 1027
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1028
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 1029
; 			   	  }
L286:
	.dbline 1030
; 			   }
L272:
L246:
L219:
L192:
	.dbline 1032
; 			            
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1033
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1035
; 			
; 			timer_constant = TIMER_CONSTANT;
	ldi R20,64
	ldi R21,31
	ldi R22,0
	ldi R23,0
	sts _timer_constant+1,R21
	sts _timer_constant,R20
	sts _timer_constant+2+1,R23
	sts _timer_constant+2,R22
	.dbline 1036
; 			initial_start = YES;
	sts _initial_start,R24
	.dbline 1038
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 1039
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 1041
; 	   
; 	   		}
	xjmp L167
L189:
	.dbline 1042
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L167
X51:
	.dbline 1042
	.dbline 1043
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1045
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 1046
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 1048
; 	   
; 			}
	.dbline 1067
; 	   
; /*	   else{
; 	   	    //COM_ACTIVITY_LED_OFF;
; 	   		destination_address = CANADDR_TRAP;
; 	   		message_type = CANMSG_REPORT_PARAM;
; 	   		length = 6;
; 			flags = 3;
; 			MOb_buffer[9].buffer[0] = 0x00;
; 			MOb_buffer[9].buffer[1] = 0x01;
; 			MOb_buffer[9].buffer[2] = 0x01;
; 			MOb_buffer[9].buffer[3] = 0x02;
; 			MOb_buffer[9].buffer[4] = 0x00;
; 			MOb_buffer[9].buffer[5] = 0x00;
; 			timer_constant = TIMER_CONSTANT;
; 			}
; /*		   
; 	   CANTX(9);
; 	   time_elasped = 0;*/
; 	   }
	xjmp L167
L168:
	.dbline 1068
;     else{
	.dbline 1069
;        time_elasped++;
	ldi R20,1
	ldi R21,0
	ldi R22,0
	ldi R23,0
	lds R4,_time_elasped+2
	lds R5,_time_elasped+2+1
	lds R2,_time_elasped
	lds R3,_time_elasped+1
	add R2,R20
	adc R3,R21
	adc R4,R22
	adc R5,R23
	sts _time_elasped+1,R3
	sts _time_elasped,R2
	sts _time_elasped+2+1,R5
	sts _time_elasped+2,R4
	.dbline 1070
; 	   COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 1071
; 	   }
	.dbline 1072
; 	}
	xjmp L167
L166:
	.dbline 1074
;  else
;  	 time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
L167:
	.dbline -2
L165:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;      MOB_index -> R16
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset300C
	.dbline -1
	.dbline 1078
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1079
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1080
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,67
	ldi R30,0
	cpc R21,R30
	brne X239
	xjmp L3496
X239:
X56:
	cpi R20,69
	ldi R30,0
	cpc R21,R30
	breq L305
X57:
	cpi R20,70
	ldi R30,0
	cpc R21,R30
	brne X240
	xjmp L314
X240:
X58:
	cpi R20,71
	ldi R30,0
	cpc R21,R30
	brne X241
	xjmp L436
X241:
X59:
	cpi R20,73
	ldi R30,0
	cpc R21,R30
	brne X242
	xjmp L2183
X242:
X60:
	cpi R20,74
	ldi R30,0
	cpc R21,R30
	brne X243
	xjmp L2712
X243:
X61:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	brne X244
	xjmp L2893
X244:
X62:
	cpi R20,81
	ldi R30,0
	cpc R21,R30
	brne X245
	xjmp L3026
X245:
X63:
	cpi R20,82
	ldi R30,0
	cpc R21,R30
	brne X246
	xjmp L3055
X246:
X64:
	cpi R20,83
	ldi R30,0
	cpc R21,R30
	brne X247
	xjmp L3320
X247:
X65:
	xjmp L302
L305:
	.dbline 1082
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1083
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1084
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1087
; 		 
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 1089
; 		 // number of parameters = 10
; 		 MOb_buffer[9].buffer[1] = 0x00; 
	sts _MOb_buffer+126+6+1,R2
	.dbline 1090
; 		 MOb_buffer[9].buffer[2] = 10;
	ldi R24,10
	sts _MOb_buffer+126+6+2,R24
	.dbline 1093
; 		 //MOb_buffer[9].buffer[2] = 0x02; 
; 		  
; 		 break;
	xjmp L303
L314:
	.dbline 1095
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1097
; 		 
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){
	ldi R24,14
	mul R24,R16
	movw R4,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X248
	xjmp L315
X248:
X66:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X249
	xjmp L315
X249:
X67:
	.dbline 1097
	.dbline 1113
; /*		 	length = 8;
; 		 	frame_count = 0;
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
; 		 	// index of first oid returned
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x00
; 			// number of oids returned
; 		 	MOb_buffer[9].buffer[3] = 0x02; 
; 		 	// array of object IDs
; 		 	MOb_buffer[9].buffer[4] = 0x02;
; 		 	MOb_buffer[9].buffer[5] = 0x01;
; 			MOb_buffer[9].buffer[6] = 0x02;
; 		 	MOb_buffer[9].buffer[7] = 0x02;*/
; 			
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X250
	xjmp L321
X250:
X68:
	.dbline 1113
	.dbline 1114
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1115
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1117
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamOIDS.length & 0xFF00) >> 8); 
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1118
; 		 	   MOb_buffer[9].buffer[1] = (ParamOIDS.length & 0x00FF);
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1120
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamOIDS.CRC & 0xFF00) >> 8); 
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1121
; 		 	   MOb_buffer[9].buffer[3] = (ParamOIDS.CRC & 0x00FF);
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1123
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+0);   //0x00
	lds R2,_ParamOIDS_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1125
; 			   // index of first oid returned
; 		 	   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1126
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1128
; 			   // number of oids returned
; 		 	   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+3);   //10
	lds R2,_ParamOIDS_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1129
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1131
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1132
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1134
; 			   
; 			   }
	xjmp L303
L321:
	.dbline 1135
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L353
X69:
	.dbline 1135
	.dbline 1136
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1137
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1139
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+4); //0x02
	lds R2,_ParamOIDS_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1140
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+5); //0x01
	lds R2,_ParamOIDS_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1142
; 		 	   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+6); //0x02
	lds R2,_ParamOIDS_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1143
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+7); //0x02
	lds R2,_ParamOIDS_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1145
; 		 	   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+8); //0x03
	lds R2,_ParamOIDS_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1146
; 		 	   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+9); //0x01
	lds R2,_ParamOIDS_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1148
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+10); //0x03
	lds R2,_ParamOIDS_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1149
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+11); //0x02
	lds R2,_ParamOIDS_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1150
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1152
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1153
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1155
; 			   
; 			   }
	xjmp L303
L353:
	.dbline 1173
; 		    
; /*			else if (frame_count == 2){
; 			   flags = 1;
; 			   length = 4;
; 		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
; 			   
; 			   frame_count = 0;
; 			   
; 			   timer_constant = TIMER_CONSTANT;
; 			   
; 			   }*/
; 		    
; 			
; 			else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L386
X70:
	.dbline 1173
	.dbline 1174
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1175
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1176
; 		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
	lds R2,_ParamOIDS_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1177
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
	lds R2,_ParamOIDS_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1179
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
	lds R2,_ParamOIDS_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1180
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
	lds R2,_ParamOIDS_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1182
; 			   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+16); //0x01
	lds R2,_ParamOIDS_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1183
; 			   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+17); //0x05
	lds R2,_ParamOIDS_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1185
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+18); //0x01
	lds R2,_ParamOIDS_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1186
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+19); //0x06
	lds R2,_ParamOIDS_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1188
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1190
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1191
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1193
; 			   
; 			   }
	xjmp L303
L386:
	.dbline 1195
; 		    
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X251
	xjmp L303
X251:
X71:
	.dbline 1195
	.dbline 1196
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1197
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1199
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+20); //0x01
	lds R2,_ParamOIDS_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1200
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+21); //0x07
	lds R2,_ParamOIDS_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1202
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+22); //0x01
	lds R2,_ParamOIDS_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1203
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+23); //0x08
	lds R2,_ParamOIDS_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1205
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1207
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1209
; 			   
; 			   }
	.dbline 1212
; 		    
; 			
; 			}
	xjmp L303
L315:
	.dbline 1214
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1215
; 		 break;
	xjmp L303
L436:
	.dbline 1217
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1219
; 		 //OID for which descriptor
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,14
	mul R24,R16
	movw R2,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X252
	xjmp L437
X252:
X72:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X253
	xjmp L437
X253:
X73:
	.dbline 1219
	.dbline 1220
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X254
	xjmp L443
X254:
X74:
	.dbline 1220
	.dbline 1221
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1222
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1224
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter1.length & 0xFF00) >> 8); 
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1225
; 		 	   MOb_buffer[9].buffer[1] = (Parameter1.length & 0x00FF);
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1227
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter1.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1228
; 		 	   MOb_buffer[9].buffer[3] = (Parameter1.CRC & 0x00FF);
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1230
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+0);   //0x00
	lds R2,_Parameter1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1232
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1233
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1235
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter1_Message+3);   //13
	lds R2,_Parameter1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1236
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1238
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1239
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1241
; 			   
; 			   }
	xjmp L303
L443:
	.dbline 1242
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L475
X75:
	.dbline 1242
	.dbline 1243
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1244
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1246
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+4); //0x01
	lds R2,_Parameter1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1248
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1250
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1252
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+7); //ACCESS_READONLY
	lds R2,_Parameter1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1254
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+8); //0x00
	lds R2,_Parameter1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1256
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+9); //WIDGET_NONE
	lds R2,_Parameter1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1258
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+10); //5
	lds R2,_Parameter1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1260
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+11); //chA
	lds R2,_Parameter1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1261
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1263
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1264
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1266
; 			   
; 			   }
	xjmp L303
L475:
	.dbline 1267
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L508
X76:
	.dbline 1267
	.dbline 1268
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1269
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1270
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+12); //chE
	lds R2,_Parameter1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1271
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter1_Message+13); //chS
	lds R2,_Parameter1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1272
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter1_Message+14); //NO1
	lds R2,_Parameter1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1273
; 			   MOb_buffer[9].buffer[3] = *(Parameter1_Message+15); //NULL
	lds R2,_Parameter1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1275
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1277
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+17); //20
	lds R2,_Parameter1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1279
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+18); //2
	lds R2,_Parameter1_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1281
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+19); //0x00
	lds R2,_Parameter1_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1283
; 		 	   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1284
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1285
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1287
; 			   
; 			   }
	xjmp L303
L508:
	.dbline 1288
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L541
X77:
	.dbline 1288
	.dbline 1289
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1290
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1292
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+20); //0x00
	lds R2,_Parameter1_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1294
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+21); //8
	lds R2,_Parameter1_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1296
; 		 	   // No Lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+22); //chN
	lds R2,_Parameter1_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1297
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+23); //cho
	lds R2,_Parameter1_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1298
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+24); //SPACE
	lds R2,_Parameter1_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1299
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+25); //chL
	lds R2,_Parameter1_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1300
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+26); //cho
	lds R2,_Parameter1_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1301
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+27); //chc
	lds R2,_Parameter1_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1302
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1304
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1305
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1307
; 			   
; 			   }
	xjmp L303
L541:
	.dbline 1308
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L574
X78:
	.dbline 1308
	.dbline 1309
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1310
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1311
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+28); //chK
	lds R2,_Parameter1_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1312
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+29); //NULL
	lds R2,_Parameter1_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1314
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+30); //0x00
	lds R2,_Parameter1_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1315
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+31); //0x01
	lds R2,_Parameter1_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1317
; 			   //length = 5
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+32); //5
	lds R2,_Parameter1_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1319
; 			   // Lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+33); //chL
	lds R2,_Parameter1_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1320
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+34); //cho
	lds R2,_Parameter1_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1321
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+35); //chc
	lds R2,_Parameter1_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1322
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1324
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1325
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1327
; 			   
; 			   }
	xjmp L303
L574:
	.dbline 1328
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X255
	xjmp L303
X255:
X79:
	.dbline 1328
	.dbline 1329
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1330
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1331
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+36); //chk
	lds R2,_Parameter1_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1332
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+37); //NULL
	lds R2,_Parameter1_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1334
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1336
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1338
; 			   
; 			   }
	.dbline 1340
; 		    
; 			}
	xjmp L303
L437:
	.dbline 1341
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X256
	xjmp L616
X256:
X80:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X257
	xjmp L616
X257:
X81:
	.dbline 1341
	.dbline 1342
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X258
	xjmp L622
X258:
X82:
	.dbline 1342
	.dbline 1343
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1344
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1346
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter2.length & 0xFF00) >> 8); 
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1347
; 		 	   MOb_buffer[9].buffer[1] = (Parameter2.length & 0x00FF);
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1349
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter2.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1350
; 		 	   MOb_buffer[9].buffer[3] = (Parameter2.CRC & 0x00FF);
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1352
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+0);   //0x00
	lds R2,_Parameter2_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1354
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1355
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1357
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter2_Message+3);   //13
	lds R2,_Parameter2_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1358
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1360
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1361
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1363
; 			   
; 			   }
	xjmp L303
L622:
	.dbline 1364
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L654
X83:
	.dbline 1364
	.dbline 1365
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1366
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1368
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+4); //0x01
	lds R2,_Parameter2_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1370
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter2_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1372
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter2_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1374
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+7); //ACCESS_READONLY
	lds R2,_Parameter2_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1376
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+8); //0x00
	lds R2,_Parameter2_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1378
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+9); //WIDGET_NONE
	lds R2,_Parameter2_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1380
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+10); //5
	lds R2,_Parameter2_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1382
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+11); //chA
	lds R2,_Parameter2_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1383
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1385
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1386
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1388
; 			   
; 			   }
	xjmp L303
L654:
	.dbline 1389
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L687
X84:
	.dbline 1389
	.dbline 1390
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1391
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1392
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+12); //chE
	lds R2,_Parameter2_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1393
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+13); //chS
	lds R2,_Parameter2_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1394
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+14); //NO2
	lds R2,_Parameter2_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1395
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+15); //NULL
	lds R2,_Parameter2_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1397
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter2_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1399
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+17); //20
	lds R2,_Parameter2_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1401
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+18); //2
	lds R2,_Parameter2_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1403
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+19); //0x00
	lds R2,_Parameter2_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1404
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1406
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1408
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1410
; 			   
; 			   }
	xjmp L303
L687:
	.dbline 1412
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L720
X85:
	.dbline 1412
	.dbline 1413
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1414
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1416
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+20); //0x00
	lds R2,_Parameter2_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1418
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+21); //8
	lds R2,_Parameter2_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1420
; 		 	   // lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+22); //chN
	lds R2,_Parameter2_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1421
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+23); //cho
	lds R2,_Parameter2_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1422
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+24); //SPACE
	lds R2,_Parameter2_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1423
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+25); //chL
	lds R2,_Parameter2_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1424
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+26); //cho
	lds R2,_Parameter2_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1425
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+27); //chc
	lds R2,_Parameter2_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1426
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1428
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1429
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1431
; 			   
; 			   }
	xjmp L303
L720:
	.dbline 1432
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L753
X86:
	.dbline 1432
	.dbline 1433
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1434
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1435
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+28); //chk
	lds R2,_Parameter2_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1436
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+29); //NULL
	lds R2,_Parameter2_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1438
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+30); //0x00
	lds R2,_Parameter2_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1439
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+31); //0x01
	lds R2,_Parameter2_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1441
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+32); //5
	lds R2,_Parameter2_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1443
; 			   //lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+33); //chL
	lds R2,_Parameter2_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1444
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+34); //cho
	lds R2,_Parameter2_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1445
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+35); //chc
	lds R2,_Parameter2_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1446
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1448
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1449
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1451
; 			   
; 			   }
	xjmp L303
L753:
	.dbline 1452
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X259
	xjmp L303
X259:
X87:
	.dbline 1452
	.dbline 1453
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1454
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1455
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+36); //chk
	lds R2,_Parameter2_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1456
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+37); //NULL
	lds R2,_Parameter2_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1458
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1460
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1461
; 			   }
	.dbline 1462
; 			}
	xjmp L303
L616:
	.dbline 1463
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X260
	xjmp L795
X260:
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X261
	xjmp L795
X261:
X89:
	.dbline 1463
	.dbline 1464
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X262
	xjmp L801
X262:
X90:
	.dbline 1464
	.dbline 1465
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1466
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1468
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter3.length & 0xFF00) >> 8); 
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1469
; 		 	   MOb_buffer[9].buffer[1] = (Parameter3.length & 0x00FF);
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1471
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter3.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1472
; 		 	   MOb_buffer[9].buffer[3] = (Parameter3.CRC & 0x00FF);
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1474
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+0);   //0x00
	lds R2,_Parameter3_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1476
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x03
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1477
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1479
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+3);   //54
	lds R2,_Parameter3_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1480
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1482
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1483
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1485
; 			   
; 			   }
	xjmp L303
L801:
	.dbline 1486
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L833
X91:
	.dbline 1486
	.dbline 1487
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1488
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1490
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+4); //0x00
	lds R2,_Parameter3_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1492
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter3_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1494
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter3_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1496
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter3_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter3_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1498
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+8); //0x00
	lds R2,_Parameter3_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1500
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+9); //WIDGET_COMBO
	lds R2,_Parameter3_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1502
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+10); //5
	lds R2,_Parameter3_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1504
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+11); //chA
	lds R2,_Parameter3_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1505
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1507
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1508
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1510
; 			   
; 			   }
	xjmp L303
L833:
	.dbline 1511
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L866
X92:
	.dbline 1511
	.dbline 1512
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1513
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1514
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+12); //chE
	lds R2,_Parameter3_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1515
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+13); //chS
	lds R2,_Parameter3_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1516
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+14); //NO1
	lds R2,_Parameter3_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1517
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+15); //SPACE
	lds R2,_Parameter3_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1518
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter3_Message+16); //chO
	lds R2,_Parameter3_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1519
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter3_Message+17); //chu
	lds R2,_Parameter3_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1520
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter3_Message+18); //cht
	lds R2,_Parameter3_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1521
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+19); //chp
	lds R2,_Parameter3_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1522
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1524
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1526
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1528
; 			   
; 			   }
	xjmp L303
L866:
	.dbline 1530
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L899
X93:
	.dbline 1530
	.dbline 1531
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1532
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1533
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+20); //chu
	lds R2,_Parameter3_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1534
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter3_Message+21); //cht
	lds R2,_Parameter3_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1535
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+22); //NULL
	lds R2,_Parameter3_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1537
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter3_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1539
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+24); //33
	lds R2,_Parameter3_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1541
; 		 	   // 4 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+25); //4
	lds R2,_Parameter3_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1543
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+26); //0x00
	lds R2,_Parameter3_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1544
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+27); //0x00
	lds R2,_Parameter3_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1545
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1547
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1548
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1550
; 			   
; 			   }
	xjmp L303
L899:
	.dbline 1551
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L932
X94:
	.dbline 1551
	.dbline 1552
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1553
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1555
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+28); //5
	lds R2,_Parameter3_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1557
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+29); //chA
	lds R2,_Parameter3_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1558
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+30); //chE
	lds R2,_Parameter3_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1559
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+31); //chS
	lds R2,_Parameter3_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1560
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+32); //NO1
	lds R2,_Parameter3_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1561
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+33); //NULL
	lds R2,_Parameter3_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1563
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+34); //0x00
	lds R2,_Parameter3_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1564
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+35); //0x01
	lds R2,_Parameter3_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1565
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1567
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1568
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1570
; 			   
; 			   }
	xjmp L303
L932:
	.dbline 1571
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L965
X95:
	.dbline 1571
	.dbline 1572
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1573
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1575
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+36); //5
	lds R2,_Parameter3_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1577
; 			   //AES2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+37); //chA
	lds R2,_Parameter3_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1578
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+38); //chE
	lds R2,_Parameter3_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1579
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+39); //chS
	lds R2,_Parameter3_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1580
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+40); //NO2
	lds R2,_Parameter3_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1581
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+41); //NULL
	lds R2,_Parameter3_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1583
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+42); //0x00
	lds R2,_Parameter3_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1584
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+43); //0x02
	lds R2,_Parameter3_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1586
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1588
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1589
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1590
; 			   }
	xjmp L303
L965:
	.dbline 1592
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L998
X96:
	.dbline 1592
	.dbline 1593
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1594
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1596
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+44); //5
	lds R2,_Parameter3_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1598
; 			   //REF1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+45); //chR
	lds R2,_Parameter3_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1599
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+46); //che
	lds R2,_Parameter3_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1600
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+47); //chf
	lds R2,_Parameter3_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1601
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+48); //NO1
	lds R2,_Parameter3_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1602
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+49); //NULL
	lds R2,_Parameter3_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1604
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+50); //0x00
	lds R2,_Parameter3_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1605
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+51); //0x03
	lds R2,_Parameter3_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1607
; 			   
; 			   frame_count = 7;
	ldi R24,7
	sts _frame_count,R24
	.dbline 1609
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1610
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1611
; 			   }
	xjmp L303
L998:
	.dbline 1613
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X263
	xjmp L303
X263:
X97:
	.dbline 1613
	.dbline 1614
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1615
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1617
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+52); //5
	lds R2,_Parameter3_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1619
; 			   //REF2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+53); //chR
	lds R2,_Parameter3_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1620
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+54); //che
	lds R2,_Parameter3_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1621
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+55); //chf
	lds R2,_Parameter3_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1622
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+56); //NO2
	lds R2,_Parameter3_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1623
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+57); //NULL
	lds R2,_Parameter3_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1625
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1627
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1628
; 			   }
	.dbline 1631
; 			
; 			
; 			}
	xjmp L303
L795:
	.dbline 1633
; 		
;  		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X264
	xjmp L1056
X264:
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X265
	xjmp L1056
X265:
X99:
	.dbline 1633
	.dbline 1634
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X266
	xjmp L1062
X266:
X100:
	.dbline 1634
	.dbline 1635
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1636
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1638
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter4.length & 0xFF00) >> 8); 
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1639
; 		 	   MOb_buffer[9].buffer[1] = (Parameter4.length & 0x00FF);
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1641
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter4.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1642
; 		 	   MOb_buffer[9].buffer[3] = (Parameter4.CRC & 0x00FF);
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1644
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+0);   //0x00
	lds R2,_Parameter4_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1646
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x03
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1647
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1649
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+3);   //47
	lds R2,_Parameter4_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1650
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1652
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1653
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1655
; 			   
; 			   }
	xjmp L303
L1062:
	.dbline 1656
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1094
X101:
	.dbline 1656
	.dbline 1657
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1658
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1660
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+4); //0x01
	lds R2,_Parameter4_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1662
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter4_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1664
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter4_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1666
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter4_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter4_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1668
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+8); //0x00
	lds R2,_Parameter4_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1670
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+9); //WIDGET_NONE
	lds R2,_Parameter4_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1672
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+10); //5
	lds R2,_Parameter4_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1674
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+11); //chA
	lds R2,_Parameter4_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1675
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1677
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1678
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1680
; 			   
; 			   }
	xjmp L303
L1094:
	.dbline 1681
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1127
X102:
	.dbline 1681
	.dbline 1682
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1683
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1684
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+12); //chE
	lds R2,_Parameter4_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1685
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+13); //chS
	lds R2,_Parameter4_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1686
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+14); //NO1
	lds R2,_Parameter4_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1687
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+15); //SPACE
	lds R2,_Parameter4_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1688
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter4_Message+16); //chO
	lds R2,_Parameter4_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1689
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter4_Message+17); //chu
	lds R2,_Parameter4_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1690
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter4_Message+18); //cht
	lds R2,_Parameter4_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1691
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+19); //chp
	lds R2,_Parameter4_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1692
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1694
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1696
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1698
; 			   
; 			   }
	xjmp L303
L1127:
	.dbline 1700
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1160
X103:
	.dbline 1700
	.dbline 1701
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1702
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1703
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+20); //chu
	lds R2,_Parameter4_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1704
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter4_Message+21); //cht
	lds R2,_Parameter4_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1705
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+22); //NULL
	lds R2,_Parameter4_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1707
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter4_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1709
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+24); //20
	lds R2,_Parameter4_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1711
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+25); //4
	lds R2,_Parameter4_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1713
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+26); //0x00
	lds R2,_Parameter4_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1714
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+27); //0x00
	lds R2,_Parameter4_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1715
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1717
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1718
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1720
; 			   
; 			   }
	xjmp L303
L1160:
	.dbline 1721
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1193
X104:
	.dbline 1721
	.dbline 1722
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1723
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1725
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+28); //5
	lds R2,_Parameter4_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1727
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+29); //chA
	lds R2,_Parameter4_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1728
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+30); //chE
	lds R2,_Parameter4_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1729
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+31); //chS
	lds R2,_Parameter4_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1730
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+32); //NO1
	lds R2,_Parameter4_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1731
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+33); //NULL
	lds R2,_Parameter4_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1733
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+34); //0x00
	lds R2,_Parameter4_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1734
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+35); //0x01
	lds R2,_Parameter4_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1735
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1737
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1738
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1740
; 			   
; 			   }
	xjmp L303
L1193:
	.dbline 1741
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L1226
X105:
	.dbline 1741
	.dbline 1742
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1743
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1745
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+36); //5
	lds R2,_Parameter4_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1747
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+37); //chA
	lds R2,_Parameter4_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1748
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+38); //chE
	lds R2,_Parameter4_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1749
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+39); //chS
	lds R2,_Parameter4_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1750
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+40); //NO2
	lds R2,_Parameter4_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1751
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+41); //NULL
	lds R2,_Parameter4_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1753
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+42); //0x00
	lds R2,_Parameter4_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1754
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+43); //0x02
	lds R2,_Parameter4_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1756
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1758
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1759
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1760
; 			   }
	xjmp L303
L1226:
	.dbline 1762
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L1259
X106:
	.dbline 1762
	.dbline 1763
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1764
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1766
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+44); //5
	lds R2,_Parameter4_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1768
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+45); //chR
	lds R2,_Parameter4_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1769
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+46); //che
	lds R2,_Parameter4_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1770
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+47); //chf
	lds R2,_Parameter4_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1771
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+48); //NO1
	lds R2,_Parameter4_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1772
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+49); //NULL
	lds R2,_Parameter4_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1774
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+50); //0x00
	lds R2,_Parameter4_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1775
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+51); //0x03
	lds R2,_Parameter4_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1777
; 			   
; 			   frame_count = 7;
	ldi R24,7
	sts _frame_count,R24
	.dbline 1779
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1780
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1781
; 			   }
	xjmp L303
L1259:
	.dbline 1783
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X267
	xjmp L303
X267:
X107:
	.dbline 1783
	.dbline 1784
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1785
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1787
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+52); //5
	lds R2,_Parameter4_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1789
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+53); //chR
	lds R2,_Parameter4_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1790
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+54); //che
	lds R2,_Parameter4_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1791
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+55); //chf
	lds R2,_Parameter4_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1792
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+56); //NO2
	lds R2,_Parameter4_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1793
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+57); //NULL
	lds R2,_Parameter4_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1795
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1797
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1798
; 			   }
	.dbline 1801
; 			
; 			
; 			}
	xjmp L303
L1056:
	.dbline 1802
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X268
	xjmp L1317
X268:
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X269
	xjmp L1317
X269:
X109:
	.dbline 1802
	.dbline 1803
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X270
	xjmp L1323
X270:
X110:
	.dbline 1803
	.dbline 1804
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1805
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1807
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter5.length & 0xFF00) >> 8); 
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1808
; 		 	   MOb_buffer[9].buffer[1] = (Parameter5.length & 0x00FF);
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1810
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter5.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1811
; 		 	   MOb_buffer[9].buffer[3] = (Parameter5.CRC & 0x00FF);
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1813
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+0);   //0x00
	lds R2,_Parameter5_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1815
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1816
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1818
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+3);   //13
	lds R2,_Parameter5_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1819
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1821
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1822
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1824
; 			   
; 			   }
	xjmp L303
L1323:
	.dbline 1825
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1355
X111:
	.dbline 1825
	.dbline 1826
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1827
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1829
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+4); //0x01
	lds R2,_Parameter5_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1831
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter5_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1833
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter5_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1835
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+7); //ACCESS_READONLY
	lds R2,_Parameter5_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1837
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+8); //0x00
	lds R2,_Parameter5_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1839
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+9); //WIDGET_NONE
	lds R2,_Parameter5_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1841
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+10); //5
	lds R2,_Parameter5_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1843
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+11); //chE
	lds R2,_Parameter5_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1844
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1846
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1847
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1849
; 			   
; 			   }
	xjmp L303
L1355:
	.dbline 1850
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1388
X112:
	.dbline 1850
	.dbline 1851
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1852
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1853
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+12); //chQ
	lds R2,_Parameter5_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1854
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+13); //NO1
	lds R2,_Parameter5_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1855
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+14); //NULL
	lds R2,_Parameter5_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1857
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter5_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1859
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+16); //20
	lds R2,_Parameter5_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1861
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+17); //2
	lds R2,_Parameter5_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1863
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+18); //0x00
	lds R2,_Parameter5_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1864
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+19); //0x00
	lds R2,_Parameter5_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1865
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1867
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1869
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1871
; 			   
; 			   }
	xjmp L303
L1388:
	.dbline 1873
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1421
X113:
	.dbline 1873
	.dbline 1874
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1875
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1877
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+20); //9
	lds R2,_Parameter5_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1879
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+21); //chD
	lds R2,_Parameter5_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1880
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+22); //chi
	lds R2,_Parameter5_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1881
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+23); //chs
	lds R2,_Parameter5_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1882
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+24); //cha
	lds R2,_Parameter5_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1883
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+25); //chb
	lds R2,_Parameter5_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1884
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+26); //chl
	lds R2,_Parameter5_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1885
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+27); //che
	lds R2,_Parameter5_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1886
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1888
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1889
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1891
; 			   
; 			   }
	xjmp L303
L1421:
	.dbline 1892
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1454
X114:
	.dbline 1892
	.dbline 1893
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1894
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1895
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+28); //chd
	lds R2,_Parameter5_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1896
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+29); //NULL
	lds R2,_Parameter5_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1898
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+30); //0x00
	lds R2,_Parameter5_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1899
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+31); //0x01
	lds R2,_Parameter5_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1901
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+32); //10
	lds R2,_Parameter5_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1903
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+33); //chE
	lds R2,_Parameter5_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1904
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+34); //chn
	lds R2,_Parameter5_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1905
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+35); //cha
	lds R2,_Parameter5_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1906
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1908
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1909
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1911
; 			   
; 			   }
	xjmp L303
L1454:
	.dbline 1912
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X271
	xjmp L303
X271:
X115:
	.dbline 1912
	.dbline 1913
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1914
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1915
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+36); //chb
	lds R2,_Parameter5_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1916
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+37); //chl
	lds R2,_Parameter5_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1917
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+38); //che
	lds R2,_Parameter5_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1918
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+39); //chd
	lds R2,_Parameter5_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1919
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+40); //NULL
	lds R2,_Parameter5_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1921
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1923
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1924
; 			   }
	.dbline 1925
; 			}
	xjmp L303
L1317:
	.dbline 1926
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X272
	xjmp L1508
X272:
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X273
	xjmp L1508
X273:
X117:
	.dbline 1926
	.dbline 1927
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X274
	xjmp L1514
X274:
X118:
	.dbline 1927
	.dbline 1928
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1929
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1931
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter6.length & 0xFF00) >> 8); 
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1932
; 		 	   MOb_buffer[9].buffer[1] = (Parameter6.length & 0x00FF);
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1934
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter6.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1935
; 		 	   MOb_buffer[9].buffer[3] = (Parameter6.CRC & 0x00FF);
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1937
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+0);   //0x00
	lds R2,_Parameter6_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1939
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 1940
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 1942
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+3);   //13
	lds R2,_Parameter6_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1943
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1945
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1946
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1948
; 			   
; 			   }
	xjmp L303
L1514:
	.dbline 1949
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1546
X119:
	.dbline 1949
	.dbline 1950
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1951
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1953
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+4); //0x01
	lds R2,_Parameter6_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1955
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter6_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1957
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter6_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1959
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+7); //ACCESS_READONLY
	lds R2,_Parameter6_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1961
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+8); //0x00
	lds R2,_Parameter6_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1963
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+9); //WIDGET_NONE
	lds R2,_Parameter6_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1965
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+10); //5
	lds R2,_Parameter6_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1967
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+11); //chE
	lds R2,_Parameter6_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1968
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1970
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1971
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1973
; 			   
; 			   }
	xjmp L303
L1546:
	.dbline 1974
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1579
X120:
	.dbline 1974
	.dbline 1975
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1976
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1977
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+12); //chQ
	lds R2,_Parameter6_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1978
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+13); //NO2
	lds R2,_Parameter6_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1979
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+14); //NULL
	lds R2,_Parameter6_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1981
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter6_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1983
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+16); //20
	lds R2,_Parameter6_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1985
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+17); //2
	lds R2,_Parameter6_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1987
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+18); //0x00
	lds R2,_Parameter6_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1988
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+19); //0x00
	lds R2,_Parameter6_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1989
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1991
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1993
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1995
; 			   
; 			   }
	xjmp L303
L1579:
	.dbline 1997
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1612
X121:
	.dbline 1997
	.dbline 1998
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1999
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2001
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+20); //9
	lds R2,_Parameter6_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2003
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+21); //chD
	lds R2,_Parameter6_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2004
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+22); //chi
	lds R2,_Parameter6_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2005
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+23); //chs
	lds R2,_Parameter6_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2006
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+24); //cha
	lds R2,_Parameter6_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2007
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+25); //chb
	lds R2,_Parameter6_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2008
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+26); //chl
	lds R2,_Parameter6_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 2009
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+27); //che
	lds R2,_Parameter6_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 2010
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2012
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2013
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2015
; 			   
; 			   }
	xjmp L303
L1612:
	.dbline 2016
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1645
X122:
	.dbline 2016
	.dbline 2017
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2018
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2019
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+28); //chd
	lds R2,_Parameter6_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 2020
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+29); //NULL
	lds R2,_Parameter6_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 2022
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+30); //0x00
	lds R2,_Parameter6_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 2023
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+31); //0x01
	lds R2,_Parameter6_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 2025
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+32); //10
	lds R2,_Parameter6_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 2027
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+33); //chE
	lds R2,_Parameter6_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 2028
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+34); //chn
	lds R2,_Parameter6_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 2029
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+35); //cha
	lds R2,_Parameter6_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 2030
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 2032
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2033
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2035
; 			   
; 			   }
	xjmp L303
L1645:
	.dbline 2036
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X275
	xjmp L303
X275:
X123:
	.dbline 2036
	.dbline 2037
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2038
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 2039
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+36); //chb
	lds R2,_Parameter6_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 2040
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+37); //chl
	lds R2,_Parameter6_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 2041
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+38); //che
	lds R2,_Parameter6_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 2042
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+39); //chd
	lds R2,_Parameter6_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 2043
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+40); //NULL
	lds R2,_Parameter6_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 2045
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2047
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2048
; 			   }
	.dbline 2049
; 			}
	xjmp L303
L1508:
	.dbline 2050
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X276
	xjmp L1699
X276:
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X277
	xjmp L1699
X277:
X125:
	.dbline 2050
	.dbline 2051
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X278
	xjmp L1705
X278:
X126:
	.dbline 2051
	.dbline 2052
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2053
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2055
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterProduct.length & 0xFF00) >> 8); 
	lds R24,_ParameterProduct
	lds R25,_ParameterProduct+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2056
; 		 	   MOb_buffer[9].buffer[1] = (ParameterProduct.length & 0x00FF);
	lds R24,_ParameterProduct
	lds R25,_ParameterProduct+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2058
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterProduct.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterProduct+2
	lds R25,_ParameterProduct+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2059
; 		 	   MOb_buffer[9].buffer[3] = (ParameterProduct.CRC & 0x00FF);
	lds R24,_ParameterProduct+2
	lds R25,_ParameterProduct+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2061
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+0);   //0x00
	lds R2,_ParameterProduct_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2063
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2064
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x05
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2066
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+3);   //17
	lds R2,_ParameterProduct_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2067
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2069
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2070
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2072
; 			   
; 			   }
	xjmp L303
L1705:
	.dbline 2073
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1737
X127:
	.dbline 2073
	.dbline 2074
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2075
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2077
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+4); //0x00
	lds R2,_ParameterProduct_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2079
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterProduct_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2081
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterProduct_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2083
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+7); //ACCESS_READONLY
	lds R2,_ParameterProduct_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2085
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+8); //0x00
	lds R2,_ParameterProduct_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2087
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+9); //WIDGET_NONE
	lds R2,_ParameterProduct_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2089
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+10); //8
	lds R2,_ParameterProduct_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2091
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+11); //chP
	lds R2,_ParameterProduct_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2092
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2094
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2095
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2097
; 			   
; 			   }
	xjmp L303
L1737:
	.dbline 2098
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1770
X128:
	.dbline 2098
	.dbline 2099
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2100
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2101
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+12); //chr
	lds R2,_ParameterProduct_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2102
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+13); //cho
	lds R2,_ParameterProduct_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2103
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+14); //chd
	lds R2,_ParameterProduct_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2104
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+15); //chu
	lds R2,_ParameterProduct_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2105
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+16); //chc
	lds R2,_ParameterProduct_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2106
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+17); //cht
	lds R2,_ParameterProduct_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2107
; 			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+18); //NULL
	lds R2,_ParameterProduct_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2109
; 			   // constraint type
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+19); //NULL_CONSTRAINT
	lds R2,_ParameterProduct_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2110
; 		 	   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2112
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2113
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2115
; 			   
; 			   }
	xjmp L303
L1770:
	.dbline 2117
; 		       
; 		    else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X279
	xjmp L303
X279:
X129:
	.dbline 2117
	.dbline 2118
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2119
; 			   length = 1;
	sts _length,R24
	.dbline 2121
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+20); //0
	lds R2,_ParameterProduct_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2123
; 			     
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2125
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2127
; 			   
; 			   }
	.dbline 2128
; 			}
	xjmp L303
L1699:
	.dbline 2130
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X280
	xjmp L1808
X280:
X130:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X281
	xjmp L1808
X281:
X131:
	.dbline 2130
	.dbline 2131
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X282
	xjmp L1814
X282:
X132:
	.dbline 2131
	.dbline 2132
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2133
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2135
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterManu.length & 0xFF00) >> 8); 
	lds R24,_ParameterManu
	lds R25,_ParameterManu+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2136
; 		 	   MOb_buffer[9].buffer[1] = (ParameterManu.length & 0x00FF);
	lds R24,_ParameterManu
	lds R25,_ParameterManu+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2138
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterManu.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterManu+2
	lds R25,_ParameterManu+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2139
; 		 	   MOb_buffer[9].buffer[3] = (ParameterManu.CRC & 0x00FF);
	lds R24,_ParameterManu+2
	lds R25,_ParameterManu+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2141
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+0);   //0x00
	lds R2,_ParameterManu_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2143
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2144
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x06
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2146
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+3);   //21
	lds R2,_ParameterManu_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2147
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2149
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2150
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2152
; 			   
; 			   }
	xjmp L303
L1814:
	.dbline 2153
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1846
X133:
	.dbline 2153
	.dbline 2154
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2155
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2157
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+4); //0x00
	lds R2,_ParameterManu_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2159
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterManu_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2161
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterManu_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2163
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+7); //ACCESS_READONLY
	lds R2,_ParameterManu_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2165
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+8); //0x00
	lds R2,_ParameterManu_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2167
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+9); //WIDGET_NONE
	lds R2,_ParameterManu_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2169
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+10); //13
	lds R2,_ParameterManu_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2171
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+11); //chM
	lds R2,_ParameterManu_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2172
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2174
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2175
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2177
; 			   
; 			   }
	xjmp L303
L1846:
	.dbline 2178
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1879
X134:
	.dbline 2178
	.dbline 2179
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2180
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2181
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+12); //cha
	lds R2,_ParameterManu_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2182
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+13); //chn
	lds R2,_ParameterManu_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2183
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+14); //chu
	lds R2,_ParameterManu_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2184
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+15); //chf
	lds R2,_ParameterManu_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2185
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+16); //cha
	lds R2,_ParameterManu_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2186
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+17); //chc
	lds R2,_ParameterManu_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2187
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+18); //cht
	lds R2,_ParameterManu_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2188
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+19); //chu
	lds R2,_ParameterManu_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2189
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2191
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2192
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2193
; 			   }
	xjmp L303
L1879:
	.dbline 2195
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X283
	xjmp L303
X283:
X135:
	.dbline 2195
	.dbline 2196
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2197
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2198
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+20); //chr
	lds R2,_ParameterManu_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2199
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+21); //che
	lds R2,_ParameterManu_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2200
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+22); //chr
	lds R2,_ParameterManu_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2201
; 			   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+23); //NULL
	lds R2,_ParameterManu_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2203
; 			   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+24); //NULL_CONSTRAINT
	lds R2,_ParameterManu_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2205
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+25); //0
	lds R2,_ParameterManu_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2207
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2209
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2211
; 			   
; 			   }
	.dbline 2212
; 			}
	xjmp L303
L1808:
	.dbline 2215
; 
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X284
	xjmp L1937
X284:
X136:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X285
	xjmp L1937
X285:
X137:
	.dbline 2215
	.dbline 2216
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X286
	xjmp L1943
X286:
X138:
	.dbline 2216
	.dbline 2217
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2218
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2220
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterBoard.length & 0xFF00) >> 8); 
	lds R24,_ParameterBoard
	lds R25,_ParameterBoard+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2221
; 		 	   MOb_buffer[9].buffer[1] = (ParameterBoard.length & 0x00FF);
	lds R24,_ParameterBoard
	lds R25,_ParameterBoard+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2223
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterBoard.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterBoard+2
	lds R25,_ParameterBoard+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2224
; 		 	   MOb_buffer[9].buffer[3] = (ParameterBoard.CRC & 0x00FF);
	lds R24,_ParameterBoard+2
	lds R25,_ParameterBoard+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2226
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+0);   //0x00
	lds R2,_ParameterBoard_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2228
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2229
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x07
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2231
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+3);   //20
	lds R2,_ParameterBoard_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2232
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2234
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2235
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2237
; 			   
; 			   }
	xjmp L303
L1943:
	.dbline 2238
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1975
X139:
	.dbline 2238
	.dbline 2239
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2240
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2242
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+4); //0x00
	lds R2,_ParameterBoard_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2244
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterBoard_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2246
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterBoard_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2248
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+7); //ACCESS_READONLY
	lds R2,_ParameterBoard_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2250
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+8); //0x00
	lds R2,_ParameterBoard_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2252
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+9); //WIDGET_NONE
	lds R2,_ParameterBoard_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2254
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+10); //8
	lds R2,_ParameterBoard_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2256
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+11); //chB
	lds R2,_ParameterBoard_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2257
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2259
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2260
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2262
; 			   
; 			   }
	xjmp L303
L1975:
	.dbline 2263
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2008
X140:
	.dbline 2263
	.dbline 2264
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2265
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2266
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+12); //cho
	lds R2,_ParameterBoard_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2267
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+13); //cha
	lds R2,_ParameterBoard_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2268
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+14); //chr
	lds R2,_ParameterBoard_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2269
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+15); //chd
	lds R2,_ParameterBoard_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2270
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+16); //SPACE
	lds R2,_ParameterBoard_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2271
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+17); //chR
	lds R2,_ParameterBoard_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2272
; 			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+18); //che
	lds R2,_ParameterBoard_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2273
; 			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+19); //chv
	lds R2,_ParameterBoard_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2274
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2276
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2277
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2278
; 			   }
	xjmp L303
L2008:
	.dbline 2280
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X287
	xjmp L303
X287:
X141:
	.dbline 2280
	.dbline 2281
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2282
; 			   length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2283
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+20); //NULL
	lds R2,_ParameterBoard_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2285
; 			   // constraint type
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+21); //NULL_CONSTRAINT
	lds R2,_ParameterBoard_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2287
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+22); //0
	lds R2,_ParameterBoard_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2288
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2290
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2292
; 			   
; 			   }
	.dbline 2293
; 			}
	xjmp L303
L1937:
	.dbline 2294
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X288
	xjmp L2054
X288:
X142:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X289
	xjmp L2054
X289:
X143:
	.dbline 2294
	.dbline 2295
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X290
	xjmp L2060
X290:
X144:
	.dbline 2295
	.dbline 2296
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2297
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2299
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterSoftware.length & 0xFF00) >> 8); 
	lds R24,_ParameterSoftware
	lds R25,_ParameterSoftware+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2300
; 		 	   MOb_buffer[9].buffer[1] = (ParameterSoftware.length & 0x00FF);
	lds R24,_ParameterSoftware
	lds R25,_ParameterSoftware+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2302
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterSoftware.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterSoftware+2
	lds R25,_ParameterSoftware+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2303
; 		 	   MOb_buffer[9].buffer[3] = (ParameterSoftware.CRC & 0x00FF);
	lds R24,_ParameterSoftware+2
	lds R25,_ParameterSoftware+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2305
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+0);   //0x00
	lds R2,_ParameterSoftware_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2307
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2308
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x08
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2310
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+3);   //22
	lds R2,_ParameterSoftware_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2311
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2313
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2314
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2316
; 			   
; 			   }
	xjmp L303
L2060:
	.dbline 2317
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2092
X145:
	.dbline 2317
	.dbline 2318
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2319
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2321
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+4); //0x00
	lds R2,_ParameterSoftware_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2323
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterSoftware_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2325
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterSoftware_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2327
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+7); //ACCESS_READONLY
	lds R2,_ParameterSoftware_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2329
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+8); //0x00
	lds R2,_ParameterSoftware_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2331
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+9); //WIDGET_NONE
	lds R2,_ParameterSoftware_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2333
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+10); //8
	lds R2,_ParameterSoftware_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2335
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+11); //chS
	lds R2,_ParameterSoftware_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2336
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2338
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2339
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2341
; 			   
; 			   }
	xjmp L303
L2092:
	.dbline 2342
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2125
X146:
	.dbline 2342
	.dbline 2343
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2344
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2345
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+12); //cho
	lds R2,_ParameterSoftware_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2346
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+13); //chf
	lds R2,_ParameterSoftware_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2347
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+14); //cht
	lds R2,_ParameterSoftware_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2348
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+15); //chw
	lds R2,_ParameterSoftware_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2349
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+16); //cha
	lds R2,_ParameterSoftware_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2350
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+17); //chr
	lds R2,_ParameterSoftware_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2351
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+18); //che
	lds R2,_ParameterSoftware_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2352
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+19); //SPACE
	lds R2,_ParameterSoftware_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2353
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2355
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2356
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2357
; 			   }
	xjmp L303
L2125:
	.dbline 2359
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X291
	xjmp L303
X291:
X147:
	.dbline 2359
	.dbline 2360
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2361
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2362
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+20); //chR
	lds R2,_ParameterSoftware_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2363
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+21); //che
	lds R2,_ParameterSoftware_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2364
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+22); //chv
	lds R2,_ParameterSoftware_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2365
; 			   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+23); //NULL
	lds R2,_ParameterSoftware_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2367
; 			   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+24); //NULL_CONSTRAINT
	lds R2,_ParameterSoftware_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2369
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+25); //0
	lds R2,_ParameterSoftware_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2372
; 			   
; 			   	   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2374
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2376
; 			   
; 			   }
	.dbline 2377
; 			}
	xjmp L303
L2054:
	.dbline 2381
; 
; 		 
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2383
; 			 
; 		 break;
	xjmp L303
L2183:
	.dbline 2419
; /*	case CANMSG_GET_PARAM_NAME:
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
; 		 	length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	// OID for which the name will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x01
; 			// length including null = 3
; 		 	MOb_buffer[9].buffer[3] = 0x03; 
; 		 	// name
; 		 	MOb_buffer[9].buffer[4] = chL;
; 		 	MOb_buffer[9].buffer[5] = chK;
; 		 	// null termination
; 		 	MOb_buffer[9].buffer[6] = 0x00;
; 			}
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
; 		 	length = 7;
; 		 	frame_count = 0;
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	// OID for which the name will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
; 			// length including null = 3
; 		 	MOb_buffer[9].buffer[3] = 0x03; 
; 		 	// name
; 		 	MOb_buffer[9].buffer[4] = chN;
; 		 	MOb_buffer[9].buffer[5] = chL;
; 		 	// null termination
; 		 	MOb_buffer[9].buffer[6] = 0x00;
; 			}
; 		 else
; 		 	 ERROR_LED_ON;
; 		 break;*/
; 	case CANMSG_GET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2420
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X292
	xjmp L2184
X292:
X148:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2184
X149:
	.dbline 2420
	.dbline 2421
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2422
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2423
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2425
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2426
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2428
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2430
; 		 	// value
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L2205
X150:
	.dbline 2430
	.dbline 2431
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2432
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2433
; 			   }
	xjmp L303
L2205:
	.dbline 2434
; 			else{
	.dbline 2435
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2436
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 2437
; 			   }
	.dbline 2438
; 			}
	xjmp L303
L2184:
	.dbline 2439
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x02) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X293
	xjmp L2219
X293:
X151:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2219
X152:
	.dbline 2439
	.dbline 2440
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2441
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2442
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2444
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2445
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2447
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2449
; 		 	// value
; 		 	if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L2240
X153:
	.dbline 2449
	.dbline 2450
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2451
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2452
; 			   }
	xjmp L303
L2240:
	.dbline 2453
; 			else{
	.dbline 2454
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2455
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 2456
; 			   }
	.dbline 2457
; 			}
	xjmp L303
L2219:
	.dbline 2458
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X294
	xjmp L2254
X294:
X154:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X295
	xjmp L2254
X295:
X155:
	.dbline 2458
	.dbline 2459
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2460
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2461
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2463
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2464
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2466
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2468
; 		 	// value
; 		 	if (select1 == OUTPUT1){  // AES1 SELECTOR
	lds R2,_select1
	tst R2
	brne L2275
X156:
	.dbline 2468
	.dbline 2469
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2470
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2471
; 			   }
	xjmp L303
L2275:
	.dbline 2472
; 			else if (select1 == OUTPUT2){
	lds R24,_select1
	cpi R24,1
	brne L2283
X157:
	.dbline 2472
	.dbline 2473
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2474
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2475
; 			   }
	xjmp L303
L2283:
	.dbline 2476
; 			else{  
	.dbline 2477
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2478
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2479
; 			   }
	.dbline 2481
; 			
; 			}
	xjmp L303
L2254:
	.dbline 2482
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X296
	xjmp L2297
X296:
X158:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X297
	xjmp L2297
X297:
X159:
	.dbline 2482
	.dbline 2483
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2484
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2485
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2487
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2488
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2490
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2492
; 		 	// value
; 		 	if (select2 == OUTPUT1){  // AES1 SELECTOR
	lds R2,_select2
	tst R2
	brne L2318
X160:
	.dbline 2492
	.dbline 2493
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2494
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2495
; 			   }
	xjmp L303
L2318:
	.dbline 2496
; 			else if (select2 == OUTPUT2){
	lds R24,_select2
	cpi R24,1
	brne L2326
X161:
	.dbline 2496
	.dbline 2497
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2498
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2499
; 			   }
	xjmp L303
L2326:
	.dbline 2500
; 			else{  
	.dbline 2501
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2502
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2503
; 			   }
	.dbline 2505
; 			
; 			}
	xjmp L303
L2297:
	.dbline 2506
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X298
	xjmp L2340
X298:
X162:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L2340
X163:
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2511
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2512
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2514
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2516
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L2361
X164:
	.dbline 2516
	.dbline 2517
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2518
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2519
; 			   }
	xjmp L303
L2361:
	.dbline 2520
; 			else{
	.dbline 2521
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2522
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2523
; 			   }
	.dbline 2524
; 			}
	xjmp L303
L2340:
	.dbline 2525
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X299
	xjmp L2375
X299:
X165:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L2375
X166:
	.dbline 2525
	.dbline 2526
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2527
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2528
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2530
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2531
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2533
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2535
; 		 	// value
; 		 	if (eq2_active == YES){
	lds R24,_eq2_active
	cpi R24,1
	brne L2396
X167:
	.dbline 2535
	.dbline 2536
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2537
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2538
; 			   }
	xjmp L303
L2396:
	.dbline 2539
; 			else{
	.dbline 2540
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2541
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2542
; 			   }
	.dbline 2543
; 			}
	xjmp L303
L2375:
	.dbline 2545
; 		 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x05)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X300
	xjmp L2410
X300:
X168:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X301
	xjmp L2410
X301:
X169:
	.dbline 2545
	.dbline 2559
; /*		 	  length = 6;
; 		 	  frame_count = 0;
; 		 	  MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	  // OID for which the value will be provided
; 		 	  MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			  MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x05
; 			  // data field length  = 2
; 		 	  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
; 		 	  // value
; 		 	  MOb_buffer[9].buffer[4] = 0x00;
; 			  MOb_buffer[9].buffer[5] = 0x00;  // ENABLED
; */			
; 
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X302
	xjmp L2416
X302:
X170:
	.dbline 2559
	.dbline 2560
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2561
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2563
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamProductName.length & 0xFF00) >> 8); 
	lds R24,_ParamProductName
	lds R25,_ParamProductName+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2564
; 		 	   MOb_buffer[9].buffer[1] = (ParamProductName.length & 0x00FF);
	lds R24,_ParamProductName
	lds R25,_ParamProductName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2566
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamProductName.CRC & 0xFF00) >> 8); 
	lds R24,_ParamProductName+2
	lds R25,_ParamProductName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2567
; 		 	   MOb_buffer[9].buffer[3] = (ParamProductName.CRC & 0x00FF);
	lds R24,_ParamProductName+2
	lds R25,_ParamProductName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2569
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+0);   //0x00
	lds R2,_ParamProductName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2571
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2572
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x05
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2574
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamProductName_Message+3);   //7
	lds R2,_ParamProductName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2575
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2577
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2578
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2580
; 			   
; 			   }
	xjmp L303
L2416:
	.dbline 2581
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X303
	xjmp L303
X303:
X171:
	.dbline 2581
	.dbline 2582
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2583
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2584
; 		 	   MOb_buffer[9].buffer[0] = *(ParamProductName_Message+4); //chD
	lds R2,_ParamProductName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2585
; 			   MOb_buffer[9].buffer[1] = *(ParamProductName_Message+5); //NO6
	lds R2,_ParamProductName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2586
; 		 	   MOb_buffer[9].buffer[2] = *(ParamProductName_Message+6); //NO2
	lds R2,_ParamProductName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2587
; 			   MOb_buffer[9].buffer[3] = *(ParamProductName_Message+7); //NO0
	lds R2,_ParamProductName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2588
; 		 	   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+8); //NO1
	lds R2,_ParamProductName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2589
; 		 	   MOb_buffer[9].buffer[5] = *(ParamProductName_Message+9); //chA
	lds R2,_ParamProductName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2590
; 			   MOb_buffer[9].buffer[6] = *(ParamProductName_Message+10); //NULL
	lds R2,_ParamProductName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2591
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2593
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2595
; 			   
; 			   }
	.dbline 2596
; 			}
	xjmp L303
L2410:
	.dbline 2598
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x06)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X304
	xjmp L2477
X304:
X172:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X305
	xjmp L2477
X305:
X173:
	.dbline 2598
	.dbline 2612
; /*		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x06
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		 	MOb_buffer[9].buffer[4] = 0x00;
; 			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
; */		 
; 
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X306
	xjmp L2483
X306:
X174:
	.dbline 2612
	.dbline 2613
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2614
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2616
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamManuName.length & 0xFF00) >> 8); 
	lds R24,_ParamManuName
	lds R25,_ParamManuName+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2617
; 		 	   MOb_buffer[9].buffer[1] = (ParamManuName.length & 0x00FF);
	lds R24,_ParamManuName
	lds R25,_ParamManuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2619
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamManuName.CRC & 0xFF00) >> 8); 
	lds R24,_ParamManuName+2
	lds R25,_ParamManuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2620
; 		 	   MOb_buffer[9].buffer[3] = (ParamManuName.CRC & 0x00FF);
	lds R24,_ParamManuName+2
	lds R25,_ParamManuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2622
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+0);   //0x00
	lds R2,_ParamManuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2624
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2625
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x06
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2627
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+3);   //8
	lds R2,_ParamManuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2628
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2630
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2631
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2633
; 			   
; 			   }
	xjmp L303
L2483:
	.dbline 2634
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2515
X175:
	.dbline 2634
	.dbline 2635
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2636
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2637
; 		 	   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+4); //chW
	lds R2,_ParamManuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2638
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+5); //cha
	lds R2,_ParamManuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2639
; 			   MOb_buffer[9].buffer[2] = *(ParamManuName_Message+6); //chr
	lds R2,_ParamManuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2640
; 		 	   MOb_buffer[9].buffer[3] = *(ParamManuName_Message+7); //chd
	lds R2,_ParamManuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2641
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+8); //DASH
	lds R2,_ParamManuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2642
; 			   MOb_buffer[9].buffer[5] = *(ParamManuName_Message+9); //chB
	lds R2,_ParamManuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2643
; 			   MOb_buffer[9].buffer[6] = *(ParamManuName_Message+10); //che
	lds R2,_ParamManuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2644
; 			   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+11); //chc
	lds R2,_ParamManuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2645
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2647
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2648
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2650
; 			   
; 			   }
	xjmp L303
L2515:
	.dbline 2652
; 			
; 			else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2548
X176:
	.dbline 2652
	.dbline 2653
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2654
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2655
; 		 	   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+12); //chk
	lds R2,_ParamManuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2656
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+13); //SPACE
	lds R2,_ParamManuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2657
; 			   MOb_buffer[9].buffer[2] = *(ParamManuName_Message+14); //chS
	lds R2,_ParamManuName_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2658
; 		 	   MOb_buffer[9].buffer[3] = *(ParamManuName_Message+15); //chy
	lds R2,_ParamManuName_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2659
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+16); //chs
	lds R2,_ParamManuName_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2660
; 			   MOb_buffer[9].buffer[5] = *(ParamManuName_Message+17); //cht
	lds R2,_ParamManuName_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2661
; 			   MOb_buffer[9].buffer[6] = *(ParamManuName_Message+18); //che
	lds R2,_ParamManuName_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2662
; 			   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+19); //chm
	lds R2,_ParamManuName_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2663
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2665
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2666
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2668
; 			   
; 			   }
	xjmp L303
L2548:
	.dbline 2669
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X307
	xjmp L303
X307:
X177:
	.dbline 2669
	.dbline 2670
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2671
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 2673
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+20); //chs
	lds R2,_ParamManuName_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2674
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+21); //NULL
	lds R2,_ParamManuName_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2676
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2678
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2680
; 			   
; 			   }
	.dbline 2683
; 			
; 			
; 			}
	xjmp L303
L2477:
	.dbline 2685
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x07)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X308
	xjmp L2590
X308:
X178:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X309
	xjmp L2590
X309:
X179:
	.dbline 2685
	.dbline 2698
; /*		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x07
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		    MOb_buffer[9].buffer[4] = 0x00;
; 			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED*/
; 					 
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X310
	xjmp L2596
X310:
X180:
	.dbline 2698
	.dbline 2699
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2700
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2702
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamBoardRev.length & 0xFF00) >> 8); 
	lds R24,_ParamBoardRev
	lds R25,_ParamBoardRev+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2703
; 		 	   MOb_buffer[9].buffer[1] = (ParamBoardRev.length & 0x00FF);
	lds R24,_ParamBoardRev
	lds R25,_ParamBoardRev+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2705
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamBoardRev.CRC & 0xFF00) >> 8); 
	lds R24,_ParamBoardRev+2
	lds R25,_ParamBoardRev+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2706
; 		 	   MOb_buffer[9].buffer[3] = (ParamBoardRev.CRC & 0x00FF);
	lds R24,_ParamBoardRev+2
	lds R25,_ParamBoardRev+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2708
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+0);   //0x00
	lds R2,_ParamBoardRev_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2710
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2711
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x07
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2713
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamBoardRev_Message+3);   //6
	lds R2,_ParamBoardRev_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2714
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2716
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2717
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2719
; 			   
; 			   }
	xjmp L303
L2596:
	.dbline 2720
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X311
	xjmp L303
X311:
X181:
	.dbline 2720
	.dbline 2721
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2722
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2723
; 		 	   MOb_buffer[9].buffer[0] = *(ParamBoardRev_Message+4); //chI
	lds R2,_ParamBoardRev_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2724
; 			   MOb_buffer[9].buffer[1] = *(ParamBoardRev_Message+5); //chs
	lds R2,_ParamBoardRev_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2725
; 			   MOb_buffer[9].buffer[2] = *(ParamBoardRev_Message+6); //chs
	lds R2,_ParamBoardRev_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2726
; 		 	   MOb_buffer[9].buffer[3] = *(ParamBoardRev_Message+7); //DOT
	lds R2,_ParamBoardRev_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2727
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+8); //0x30+ISSUE
	lds R2,_ParamBoardRev_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2728
; 			   MOb_buffer[9].buffer[5] = *(ParamBoardRev_Message+9); //NULL
	lds R2,_ParamBoardRev_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2729
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2731
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2733
; 			   
; 			   }
	.dbline 2734
; 			}
	xjmp L303
L2590:
	.dbline 2736
; 
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x08)){ 
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X312
	xjmp L2653
X312:
X182:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X313
	xjmp L2653
X313:
X183:
	.dbline 2736
	.dbline 2750
; /*		 	length = 6;
; 		 	frame_count = 0;
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x08
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
; 		 	// value
; 		 	MOb_buffer[9].buffer[4] = 0x00;
; 			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
; */		 
; 
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X314
	xjmp L2659
X314:
X184:
	.dbline 2750
	.dbline 2751
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2752
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2754
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamSoftwareRev.length & 0xFF00) >> 8); 
	lds R24,_ParamSoftwareRev
	lds R25,_ParamSoftwareRev+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2755
; 		 	   MOb_buffer[9].buffer[1] = (ParamSoftwareRev.length & 0x00FF);
	lds R24,_ParamSoftwareRev
	lds R25,_ParamSoftwareRev+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2757
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamSoftwareRev.CRC & 0xFF00) >> 8); 
	lds R24,_ParamSoftwareRev+2
	lds R25,_ParamSoftwareRev+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2758
; 		 	   MOb_buffer[9].buffer[3] = (ParamSoftwareRev.CRC & 0x00FF);
	lds R24,_ParamSoftwareRev+2
	lds R25,_ParamSoftwareRev+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2760
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamSoftwareRev_Message+0);   //0x00
	lds R2,_ParamSoftwareRev_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2762
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2763
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x08
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 2765
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamSoftwareRev_Message+3);   //5
	lds R2,_ParamSoftwareRev_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2766
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2768
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2769
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2771
; 			   
; 			   }
	xjmp L303
L2659:
	.dbline 2772
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X315
	xjmp L303
X315:
X185:
	.dbline 2772
	.dbline 2773
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2774
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 2775
; 		 	   MOb_buffer[9].buffer[0] = *(ParamSoftwareRev_Message+4); //NO1
	lds R2,_ParamSoftwareRev_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2776
; 			   MOb_buffer[9].buffer[1] = *(ParamSoftwareRev_Message+5); //DOT
	lds R2,_ParamSoftwareRev_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2777
; 			   MOb_buffer[9].buffer[2] = *(ParamSoftwareRev_Message+6); //NO0
	lds R2,_ParamSoftwareRev_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2778
; 		 	   MOb_buffer[9].buffer[3] = *(ParamSoftwareRev_Message+7); //0x30+SOFTWARE_REVISION
	lds R2,_ParamSoftwareRev_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2779
; 			   MOb_buffer[9].buffer[4] = *(ParamSoftwareRev_Message+8); //NULL
	lds R2,_ParamSoftwareRev_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2780
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2782
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2784
; 			   
; 			   }
	.dbline 2785
; 			}
	xjmp L303
L2653:
	.dbline 2787
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2788
; 		 break;
	xjmp L303
L2712:
	.dbline 2790
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2791
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X316
	xjmp L2713
X316:
X186:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X317
	xjmp L2713
X317:
X187:
	.dbline 2791
	.dbline 2792
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2793
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2794
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2796
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2797
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2799
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2801
; 		 	// value
; 		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2734
X188:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2734
X189:
	.dbline 2801
	.dbline 2802
; 		 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 2803
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2804
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2805
; 			   }
	xjmp L303
L2734:
	.dbline 2806
; 			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2746
X190:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2746
X191:
	.dbline 2806
	.dbline 2807
; 			   select1 = OUTPUT2;
	ldi R24,1
	sts _select1,R24
	.dbline 2808
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2809
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	sts _MOb_buffer+126+6+5,R24
	.dbline 2810
; 			   }
	xjmp L303
L2746:
	.dbline 2811
; 			else{
	.dbline 2812
; 		 	   select1 = OUTPUT1;
	clr R2
	sts _select1,R2
	.dbline 2813
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2814
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2815
; 			   }
	.dbline 2816
; 			}
	xjmp L303
L2713:
	.dbline 2817
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x02)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X318
	xjmp L2764
X318:
X192:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X319
	xjmp L2764
X319:
X193:
	.dbline 2817
	.dbline 2818
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2819
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2820
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2822
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2823
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2825
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2827
; 		 	// value
; 		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x00)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2785
X194:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2785
X195:
	.dbline 2827
	.dbline 2828
; 		 	   select2 = OUTPUT1;
	clr R2
	sts _select2,R2
	.dbline 2829
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2830
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2831
; 			   }
	xjmp L303
L2785:
	.dbline 2832
; 			else if((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x01)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2797
X196:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2797
X197:
	.dbline 2832
	.dbline 2833
; 			   select2 = OUTPUT2;
	ldi R24,1
	sts _select2,R24
	.dbline 2834
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2835
; 			   MOb_buffer[9].buffer[5] = 0x01;  // OUTPUT2
	sts _MOb_buffer+126+6+5,R24
	.dbline 2836
; 			   }
	xjmp L303
L2797:
	.dbline 2837
; 			else{
	.dbline 2838
; 		 	   select2 = OUTPUT1;
	clr R2
	sts _select2,R2
	.dbline 2839
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2840
; 			   MOb_buffer[9].buffer[5] = 0x00;  // OUTPUT1
	sts _MOb_buffer+126+6+5,R2
	.dbline 2841
; 			   }
	.dbline 2842
; 			}
	xjmp L303
L2764:
	.dbline 2843
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x03)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X320
	xjmp L2815
X320:
X198:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X321
	xjmp L2815
X321:
X199:
	.dbline 2843
	.dbline 2844
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2845
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2846
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2848
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2849
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2851
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2853
; 		 	// value
; 		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2836
X200:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2836
X201:
	.dbline 2853
	.dbline 2854
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 2855
; 			   peq1_active = NO;
	sts _peq1_active,R2
	.dbline 2856
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2857
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2858
; 			   }
	xjmp L303
L2836:
	.dbline 2859
; 			else{
	.dbline 2860
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 2861
; 			   peq1_active = YES;
	sts _peq1_active,R24
	.dbline 2862
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2863
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	sts _MOb_buffer+126+6+5,R24
	.dbline 2864
; 			   }
	.dbline 2865
; 			}
	xjmp L303
L2815:
	.dbline 2866
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x03) && (MOb_buffer[MOB_index].buffer[2] == 0x04)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X322
	xjmp L2854
X322:
X202:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X323
	xjmp L2854
X323:
X203:
	.dbline 2866
	.dbline 2867
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2868
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2869
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2871
; 		 	// OID for which the value will be provided
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2872
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x02
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2874
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2876
; 		 	// value
; 		 	if ((MOb_buffer[MOB_index].buffer[4] == 0x00) && (MOb_buffer[MOB_index].buffer[5] == 0x0)){
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+4
	ldi R25,>_MOb_buffer+6+4
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2875
X204:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2875
X205:
	.dbline 2876
	.dbline 2877
; 		 	   eq2_active = NO;
	clr R2
	sts _eq2_active,R2
	.dbline 2878
; 			   peq2_active = NO;
	sts _peq2_active,R2
	.dbline 2879
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2880
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2881
; 			   }
	xjmp L303
L2875:
	.dbline 2882
; 			else{
	.dbline 2883
; 			   eq2_active = YES;
	ldi R24,1
	sts _eq2_active,R24
	.dbline 2884
; 			   peq2_active = YES;
	sts _peq2_active,R24
	.dbline 2885
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2886
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	sts _MOb_buffer+126+6+5,R24
	.dbline 2887
; 			   }
	.dbline 2888
; 			}
	xjmp L303
L2854:
	.dbline 2890
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2891
; 		 break;
	xjmp L303
L2893:
	.dbline 2894
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2895
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X324
	xjmp L2894
X324:
X206:
	.dbline 2895
	.dbline 2896
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X325
	xjmp L2898
X325:
X207:
	.dbline 2896
	.dbline 2897
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2898
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2899
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2901
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2902
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2905
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((MenuSet.length & 0xFF00) >> 8); 
	lds R24,_MenuSet
	lds R25,_MenuSet+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2906
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet.length & 0x00FF);
	lds R24,_MenuSet
	lds R25,_MenuSet+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2908
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2909
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet.CRC & 0x00FF);
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2911
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+0);   //0x00
	lds R2,_MenuSet_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2913
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2915
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+2);   //0x00
	lds R2,_MenuSet_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2917
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet_Message+3);   //7
	lds R2,_MenuSet_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2918
; 			   }
	xjmp L303
L2898:
	.dbline 2919
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X326
	xjmp L303
X326:
X208:
	.dbline 2919
	.dbline 2920
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2921
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2922
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2924
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2926
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+4); //chS
	lds R2,_MenuSet_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2927
; 			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+5); //cht
	lds R2,_MenuSet_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2928
; 			   MOb_buffer[9].buffer[2] = *(MenuSet_Message+6); //cha
	lds R2,_MenuSet_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2929
; 			   MOb_buffer[9].buffer[3] = *(MenuSet_Message+7); //cht
	lds R2,_MenuSet_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2930
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+8); //chu
	lds R2,_MenuSet_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2931
; 			   MOb_buffer[9].buffer[5] = *(MenuSet_Message+9); //chs
	lds R2,_MenuSet_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2932
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+10); //NULL
	lds R2,_MenuSet_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2933
; 			   } 
	.dbline 2934
; 			}
	xjmp L303
L2894:
	.dbline 2936
; 		 
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X327
	xjmp L2958
X327:
X209:
	.dbline 2936
	.dbline 2937
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X328
	xjmp L2962
X328:
X210:
	.dbline 2937
	.dbline 2938
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2939
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2940
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2942
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2943
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2946
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((MenuSet1.length & 0xFF00) >> 8); 
	lds R24,_MenuSet1
	lds R25,_MenuSet1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2947
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet1.length & 0x00FF);
	lds R24,_MenuSet1
	lds R25,_MenuSet1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2949
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2950
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet1.CRC & 0x00FF);
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2952
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+0);   //0x00
	lds R2,_MenuSet1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2954
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 2956
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+2);   //0x00
	lds R2,_MenuSet1_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2958
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+3);   //8
	lds R2,_MenuSet1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2959
; 			   }
	xjmp L303
L2962:
	.dbline 2960
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X329
	xjmp L303
X329:
X211:
	.dbline 2960
	.dbline 2961
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2962
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2963
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2965
; 			  
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 2967
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet1_Message+4); //chC
	lds R2,_MenuSet1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2968
; 			   MOb_buffer[9].buffer[1] = *(MenuSet1_Message+5); //cho
	lds R2,_MenuSet1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2969
; 			   MOb_buffer[9].buffer[2] = *(MenuSet1_Message+6); //chn
	lds R2,_MenuSet1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2970
; 		 	   MOb_buffer[9].buffer[3] = *(MenuSet1_Message+7); //cht
	lds R2,_MenuSet1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2971
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+8); //chr
	lds R2,_MenuSet1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2972
; 			   MOb_buffer[9].buffer[5] = *(MenuSet1_Message+9); //cho
	lds R2,_MenuSet1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2973
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+10); //chl
	lds R2,_MenuSet1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2974
; 			   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+11); //NULL
	lds R2,_MenuSet1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2975
; 			   } 
	.dbline 2976
; 			}
	xjmp L303
L2958:
	.dbline 2979
; 			
; 		 
; 		 else {
	.dbline 2980
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2981
; 			  }
	.dbline 2982
; 		 break;
	xjmp L303
L3026:
	.dbline 2984
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2985
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2986
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2988
; 		 
; 		 if (MOb_buffer[MOB_index].buffer[1] == 0x00){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3027
X212:
	.dbline 2988
	.dbline 2990
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 2992
; 		 	// which group is being reported
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2994
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+2,R24
	.dbline 2995
; 			}
	xjmp L303
L3027:
	.dbline 2996
; 		 else if (MOb_buffer[MOB_index].buffer[1] == 0x01){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3041
X213:
	.dbline 2996
	.dbline 2998
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3000
; 		 	// which group is being reported
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 3002
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 3003
; 			}
	xjmp L303
L3041:
	.dbline 3005
; 		 
; 		 else {
	.dbline 3006
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3007
; 			  }
	.dbline 3008
; 		 break;
	xjmp L303
L3055:
	.dbline 3010
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3011
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X330
	xjmp L3056
X330:
X214:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X331
	xjmp L3056
X331:
X215:
	.dbline 3011
	.dbline 3012
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X332
	xjmp L3062
X332:
X216:
	.dbline 3012
	.dbline 3013
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3014
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3015
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3017
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3018
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3021
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((MenuName.length & 0xFF00) >> 8); 
	lds R24,_MenuName
	lds R25,_MenuName+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 3022
; 		 	   MOb_buffer[9].buffer[1] = (MenuName.length & 0x00FF);
	lds R24,_MenuName
	lds R25,_MenuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3024
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3025
; 		 	   MOb_buffer[9].buffer[3] = (MenuName.CRC & 0x00FF);
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3027
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+0);   //0x00
	lds R2,_MenuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3029
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 3031
; 			   // which menu
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 3033
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName_Message+3);   //10
	lds R2,_MenuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3034
; 			   }
	xjmp L303
L3062:
	.dbline 3035
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3094
X217:
	.dbline 3035
	.dbline 3036
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3037
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3038
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3040
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3041
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3043
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+4); //chC
	lds R2,_MenuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3044
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+5); //cha
	lds R2,_MenuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3045
; 			   MOb_buffer[9].buffer[2] = *(MenuName_Message+6); //chr
	lds R2,_MenuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3046
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName_Message+7); //chd
	lds R2,_MenuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3047
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+8); //SPACE
	lds R2,_MenuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3048
; 			   MOb_buffer[9].buffer[5] = *(MenuName_Message+9); //chI
	lds R2,_MenuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3049
; 			   MOb_buffer[9].buffer[6] = *(MenuName_Message+10); //chn
	lds R2,_MenuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3050
; 			   MOb_buffer[9].buffer[7] = *(MenuName_Message+11); //chf
	lds R2,_MenuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3051
; 			   } 
	xjmp L303
L3094:
	.dbline 3052
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X333
	xjmp L303
X333:
X218:
	.dbline 3052
	.dbline 3053
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3054
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 3055
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3057
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3059
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+12); //cho
	lds R2,_MenuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3060
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+13); //NULL
	lds R2,_MenuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3061
; 			   }
	.dbline 3062
; 			}
	xjmp L303
L3056:
	.dbline 3063
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X334
	xjmp L3136
X334:
X219:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X335
	xjmp L3136
X335:
X220:
	.dbline 3063
	.dbline 3064
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X336
	xjmp L3142
X336:
X221:
	.dbline 3064
	.dbline 3065
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3066
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3067
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3069
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3070
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3073
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((MenuName1.length & 0xFF00) >> 8); 
	lds R24,_MenuName1
	lds R25,_MenuName1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 3074
; 		 	   MOb_buffer[9].buffer[1] = (MenuName1.length & 0x00FF);
	lds R24,_MenuName1
	lds R25,_MenuName1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3076
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3077
; 		 	   MOb_buffer[9].buffer[3] = (MenuName1.CRC & 0x00FF);
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3079
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+0);   //0x00
	lds R2,_MenuName1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3081
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 3083
; 			   // which menu
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 3085
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName1_Message+3);   //14
	lds R2,_MenuName1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3086
; 			   }
	xjmp L303
L3142:
	.dbline 3087
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3174
X222:
	.dbline 3087
	.dbline 3088
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3089
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3090
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3092
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3093
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3095
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+4); //chC
	lds R2,_MenuName1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3096
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+5); //cha
	lds R2,_MenuName1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3097
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+6); //chr
	lds R2,_MenuName1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3098
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName1_Message+7); //chd
	lds R2,_MenuName1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3099
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+8); //SPACE
	lds R2,_MenuName1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3100
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+9); //chS
	lds R2,_MenuName1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3101
; 			   MOb_buffer[9].buffer[6] = *(MenuName1_Message+10); //che
	lds R2,_MenuName1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3102
; 			   MOb_buffer[9].buffer[7] = *(MenuName1_Message+11); //cht
	lds R2,_MenuName1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3103
; 			   } 
	xjmp L303
L3174:
	.dbline 3104
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X337
	xjmp L303
X337:
X223:
	.dbline 3104
	.dbline 3105
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3106
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3107
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3109
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3111
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+12); //cht
	lds R2,_MenuName1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3112
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+13); //chi
	lds R2,_MenuName1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3113
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+14); //chn
	lds R2,_MenuName1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 3114
; 			   MOb_buffer[9].buffer[3] = *(MenuName1_Message+15); //chg
	lds R2,_MenuName1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 3115
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+16); //chs
	lds R2,_MenuName1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 3116
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+17); //NULL
	lds R2,_MenuName1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 3117
; 			   }
	.dbline 3118
; 			}
	xjmp L303
L3136:
	.dbline 3120
; 		
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X338
	xjmp L3232
X338:
X224:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X339
	xjmp L3232
X339:
X225:
	.dbline 3120
	.dbline 3121
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X340
	xjmp L3238
X340:
X226:
	.dbline 3121
	.dbline 3122
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3123
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3124
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3126
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3127
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3130
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((MenuName0.length & 0xFF00) >> 8); 
	lds R24,_MenuName0
	lds R25,_MenuName0+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 3131
; 		 	   MOb_buffer[9].buffer[1] = (MenuName0.length & 0x00FF);
	lds R24,_MenuName0
	lds R25,_MenuName0+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3133
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName0.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3134
; 		 	   MOb_buffer[9].buffer[3] = (MenuName0.CRC & 0x00FF);
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3136
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+0);   //0x00
	lds R2,_MenuName0_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3138
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 3140
; 			   // which menu
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 3142
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName0_Message+3);   //12
	lds R2,_MenuName0_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3143
; 			   }
	xjmp L303
L3238:
	.dbline 3144
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3270
X227:
	.dbline 3144
	.dbline 3145
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3146
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3147
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3149
; 			  
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3150
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3152
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+4); //chC
	lds R2,_MenuName0_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3153
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+5); //cha
	lds R2,_MenuName0_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3154
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+6); //chr
	lds R2,_MenuName0_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3155
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName0_Message+7); //chd
	lds R2,_MenuName0_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3156
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+8); //SPACE
	lds R2,_MenuName0_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3157
; 			   MOb_buffer[9].buffer[5] = *(MenuName0_Message+9); //chS
	lds R2,_MenuName0_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3158
; 			   MOb_buffer[9].buffer[6] = *(MenuName0_Message+10); //cht
	lds R2,_MenuName0_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3159
; 			   MOb_buffer[9].buffer[7] = *(MenuName0_Message+11); //cha
	lds R2,_MenuName0_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3160
; 			   } 
	xjmp L303
L3270:
	.dbline 3161
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X341
	xjmp L303
X341:
X228:
	.dbline 3161
	.dbline 3162
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3163
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3164
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3166
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3168
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+12); //cht
	lds R2,_MenuName0_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3169
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+13); //chu
	lds R2,_MenuName0_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3170
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+14); //chs
	lds R2,_MenuName0_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 3171
; 			   MOb_buffer[9].buffer[3] = *(MenuName0_Message+15); //NULL
	lds R2,_MenuName0_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 3172
; 			   }
	.dbline 3173
; 			}
	xjmp L303
L3232:
	.dbline 3176
; 		
; 		 
; 		 else{
	.dbline 3177
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3178
; 			  }
	.dbline 3179
; 		 break;
	xjmp L303
L3320:
	.dbline 3181
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3182
; 		 if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X342
	xjmp L3321
X342:
X229:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X343
	xjmp L3321
X343:
X230:
	.dbline 3182
	.dbline 3183
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X344
	xjmp L3327
X344:
X231:
	.dbline 3183
	.dbline 3184
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3185
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3186
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3188
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3189
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3192
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Menu0OID.length & 0xFF00) >> 8); 
	lds R24,_Menu0OID
	lds R25,_Menu0OID+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 3193
; 		 	   MOb_buffer[9].buffer[1] = (Menu0OID.length & 0x00FF);
	lds R24,_Menu0OID
	lds R25,_Menu0OID+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3195
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Menu0OID.CRC & 0xFF00) >> 8); 
	lds R24,_Menu0OID+2
	lds R25,_Menu0OID+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3196
; 		 	   MOb_buffer[9].buffer[3] = (Menu0OID.CRC & 0x00FF);
	lds R24,_Menu0OID+2
	lds R25,_Menu0OID+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3198
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Menu0OID_Message+0);   //0x00
	lds R2,_Menu0OID_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3200
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 3202
; 			   // which menu
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 3204
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(Menu0OID_Message+3);   //4
	lds R2,_Menu0OID_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3205
; 			   }
	xjmp L303
L3327:
	.dbline 3206
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X345
	xjmp L303
X345:
X232:
	.dbline 3206
	.dbline 3207
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3208
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3209
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3211
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3213
; 			  
; 			   MOb_buffer[9].buffer[0] = *(Menu0OID_Message+4); //0x01
	lds R2,_Menu0OID_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3214
; 			   MOb_buffer[9].buffer[1] = *(Menu0OID_Message+5); //0x05
	lds R2,_Menu0OID_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3215
; 			   MOb_buffer[9].buffer[2] = *(Menu0OID_Message+6); //0x01
	lds R2,_Menu0OID_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3216
; 			   MOb_buffer[9].buffer[3] = *(Menu0OID_Message+7); //0x06
	lds R2,_Menu0OID_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3217
; 			   MOb_buffer[9].buffer[4] = *(Menu0OID_Message+8); //0x01
	lds R2,_Menu0OID_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3218
; 			   MOb_buffer[9].buffer[5] = *(Menu0OID_Message+9); //0x07
	lds R2,_Menu0OID_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3219
; 			   MOb_buffer[9].buffer[6] = *(Menu0OID_Message+10); //0x01
	lds R2,_Menu0OID_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3220
; 			   MOb_buffer[9].buffer[7] = *(Menu0OID_Message+11); //0x08
	lds R2,_Menu0OID_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3221
; 			   }
	.dbline 3222
; 			}
	xjmp L303
L3321:
	.dbline 3223
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x00) && (MOb_buffer[MOB_index].buffer[2] == 0x01)){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X346
	xjmp L3392
X346:
X233:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3392
X234:
	.dbline 3223
	.dbline 3224
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3225
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3226
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; // which menu group is being reported
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 3227
; 		 	MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; // which group is being reported
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 3228
; 		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 2
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 3229
; 			MOb_buffer[9].buffer[4] = 0x02;
	sts _MOb_buffer+126+6+4,R24
	.dbline 3230
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0201
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 3231
; 			MOb_buffer[9].buffer[6] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+6,R24
	.dbline 3232
; 		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0202
	sts _MOb_buffer+126+6+7,R24
	.dbline 3233
; 			}
	xjmp L303
L3392:
	.dbline 3234
; 		 else if ((MOb_buffer[MOB_index].buffer[1] == 0x01) && (MOb_buffer[MOB_index].buffer[2] == 0x00)){ //checking which menu
	ldi R24,14
	mul R24,R16
	movw R10,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X347
	xjmp L3425
X347:
X235:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X348
	xjmp L3425
X348:
X236:
	.dbline 3234
	.dbline 3242
; /*		 	length = 4;
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
; 		 	MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; // which menu group is being reported
; 		 	MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; // which group is being reported
; 		 	MOb_buffer[9].buffer[3] = 0x04; // number of objects in submenu is 4
; 		 	MOb_buffer[9].buffer[4] = 0x03;
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0301*/
; 			if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X349
	xjmp L3431
X349:
X237:
	.dbline 3242
	.dbline 3243
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3244
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3245
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3247
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3248
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3251
; 			  
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Menu1OID.length & 0xFF00) >> 8); 
	lds R24,_Menu1OID
	lds R25,_Menu1OID+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 3252
; 		 	   MOb_buffer[9].buffer[1] = (Menu1OID.length & 0x00FF);
	lds R24,_Menu1OID
	lds R25,_Menu1OID+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3254
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Menu1OID.CRC & 0xFF00) >> 8); 
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3255
; 		 	   MOb_buffer[9].buffer[3] = (Menu1OID.CRC & 0x00FF);
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3257
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+0);   //0x00
	lds R2,_Menu1OID_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3259
; 			   // which group is being reported
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x00
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+5,R2
	.dbline 3261
; 			   // which menu
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+6,R2
	.dbline 3263
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+3);   //4
	lds R2,_Menu1OID_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3264
; 			   }
	xjmp L303
L3431:
	.dbline 3265
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X350
	xjmp L303
X350:
X238:
	.dbline 3265
	.dbline 3266
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3267
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3268
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3270
; 			   
; 			   timer_constant = TIMER_CONSTANT;
	ldi R24,64
	ldi R25,31
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 3272
; 			  
; 			   MOb_buffer[9].buffer[0] = *(Menu1OID_Message+4); //0x03
	lds R2,_Menu1OID_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3273
; 			   MOb_buffer[9].buffer[1] = *(Menu1OID_Message+5); //0x01
	lds R2,_Menu1OID_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3274
; 			   MOb_buffer[9].buffer[2] = *(Menu1OID_Message+6); //0x03
	lds R2,_Menu1OID_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3275
; 			   MOb_buffer[9].buffer[3] = *(Menu1OID_Message+7); //0x02
	lds R2,_Menu1OID_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3276
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+8); //0x03
	lds R2,_Menu1OID_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3277
; 			   MOb_buffer[9].buffer[5] = *(Menu1OID_Message+9); //0x03
	lds R2,_Menu1OID_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3278
; 			   MOb_buffer[9].buffer[6] = *(Menu1OID_Message+10); //0x03
	lds R2,_Menu1OID_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3279
; 			   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+11); //0x04
	lds R2,_Menu1OID_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3280
; 			   }
	.dbline 3281
; 			}
	xjmp L303
L3425:
	.dbline 3283
; 		
; 		 else {
	.dbline 3284
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3285
; 			  } 
	.dbline 3286
; 		 break;
	xjmp L303
L3496:
	.dbline 3288
; 	case CANMSG_REBOOT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3289
; 		 length = 1;
	ldi R24,1
	sts _length,R24
	.dbline 3290
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3292
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 3293
; 		 reboot_device = YES;
	sts _reboot_device,R24
	.dbline 3294
; 		 break;
	xjmp L303
L302:
	.dbline 3297
; 	
; 	default:
; 	 	ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3298
; 		}
L303:
	.dbline -2
L301:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r MOB_index 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
_MOb_buffer::
	.blkb 210
	.dbstruct 0 14 .2
	.dbfield 0 length c
	.dbfield 1 destination_address c
	.dbfield 2 source_address c
	.dbfield 3 priority c
	.dbfield 4 flags c
	.dbfield 5 message_type c
	.dbfield 6 buffer A[8:8]c
	.dbend
	.dbsym e MOb_buffer _MOb_buffer A[210:15]S[.2]
_ParamManuName::
	.blkb 4
	.dbstruct 0 4 .1
	.dbfield 0 length i
	.dbfield 2 CRC i
	.dbend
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
_Menu1OID::
	.blkb 4
	.dbsym e Menu1OID _Menu1OID S[.1]
_Menu0OID::
	.blkb 4
	.dbsym e Menu0OID _Menu0OID S[.1]
_ParamOIDS::
	.blkb 4
	.dbsym e ParamOIDS _ParamOIDS S[.1]
_Parameter6::
	.blkb 4
	.dbsym e Parameter6 _Parameter6 S[.1]
_Parameter5::
	.blkb 4
	.dbsym e Parameter5 _Parameter5 S[.1]
_Parameter4::
	.blkb 4
	.dbsym e Parameter4 _Parameter4 S[.1]
_Parameter3::
	.blkb 4
	.dbsym e Parameter3 _Parameter3 S[.1]
_Parameter2::
	.blkb 4
	.dbsym e Parameter2 _Parameter2 S[.1]
_Parameter1::
	.blkb 4
	.dbsym e Parameter1 _Parameter1 S[.1]
_message_test_buffer::
	.blkb 100
	.dbsym e message_test_buffer _message_test_buffer A[100:100]c
_mob_temp::
	.blkb 1
	.dbsym e mob_temp _mob_temp c
_frame_count::
	.blkb 1
	.dbsym e frame_count _frame_count c
_flags::
	.blkb 1
	.dbsym e flags _flags c
_length::
	.blkb 1
	.dbsym e length _length c
_message_type_response::
	.blkb 1
	.dbsym e message_type_response _message_type_response c
_message_type::
	.blkb 1
	.dbsym e message_type _message_type c
_destination_address::
	.blkb 1
	.dbsym e destination_address _destination_address c
; }
; 		
;   
