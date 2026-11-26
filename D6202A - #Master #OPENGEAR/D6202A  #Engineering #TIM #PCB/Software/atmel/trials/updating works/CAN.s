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
	.byte 0,6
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
	.dbsym e ParamOIDS_Message _ParamOIDS_Message A[16:16]c
_ParamProductName_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 5,1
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
	.byte 6,1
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
	.byte 'B,'e
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'k,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParamManuName_Message _ParamManuName_Message A[12:12]c
_ParamBoardRev_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 7,1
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
	.byte 8,1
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
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,27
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
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 11,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 7,'D
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 54,50
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 48,49
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 'A,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterProduct_Message _ParameterProduct_Message A[32:32]c
_ParameterManu_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 6,42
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
	.byte 2,21
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,17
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
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterManu_Message _ParameterManu_Message A[47:47]c
_ParameterBoard_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 7,28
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
	.byte 0,2
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 10,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 6,'I
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 's,'s
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 46,50
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.dbsym e ParameterBoard_Message _ParameterBoard_Message A[33:33]c
_ParameterSoftware_Message::
	.blkb 2
	.area idata
	.byte 0,1
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 8,31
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
	.byte 2,8
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 1,0
	.area data(ram, con, rel)
	.dbfile H:\OPENGE~1\D62XX\D6201A\Software\atmel\test\CAN.c
	.blkb 2
	.area idata
	.byte 0,5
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
	.dbsym e ParameterSoftware_Message _ParameterSoftware_Message A[35:35]c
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
	.byte 0,1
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
	.byte 0,1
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
	.dbline 198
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
; 
; char MenuSet_Message[] = {0x00, 0x00, 0x00, 7, chS, cht, cha, cht, chu, chs, NULL};
; char MenuSet1_Message[] = {0x00, 0x01, 0x00, 8, chC, cho, chn, cht, chr, cho, chl, NULL};
; 
; //char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 10, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; //	 					    0x03, 0x03, 0x03, 0x04, 0x01, 0x05, 0x01, 0x06, 0x01, 0x07, 0x01, 0x08}; 
; 
; char ParamOIDS_Message[] = {0x00, 0x00, 0x00, 6, 0x02, 0x01, 0x02, 0x02, 0x03, 0x01, 0x03, 0x02,
; 	 					    0x03, 0x03, 0x03, 0x04}; 
; 							
; char ParamProductName_Message[] = {0x00, 0x01, 0x05, STRING_PARAM_SIZE, chD, NO6, NO2, NO0, NO1, chA, NULL};
; char ParamManuName_Message[] = {0x00, 0x01, 0x06, STRING_PARAM_SIZE, chW, cha, chr, chd, chB, che, chk, NULL};
; char ParamBoardRev_Message[] = {0x00, 0x01, 0x07, STRING_PARAM_SIZE, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
; char ParamSoftwareRev_Message[] = {0x00, 0x01, 0x08, STRING_PARAM_SIZE, NO1, DOT, NO0, 0x30+SOFTWARE_VERSION, NULL};
; 							
; // Product Name 
; char ParameterProduct_Message[] = {0x00, 0x02, 0x01, 27, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 8, chP, chr, cho, chd, chu, chc, cht, NULL, CHOICE_CONSTRAINT, 11,
; 							1, 0x00, 0x00, 7, chD, NO6, NO2, NO0, NO1, chA, NULL};
; // Manufacturer Name
; char ParameterManu_Message[] = {0x00, 0x01, 0x06, 42, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 13, chM, cha, chn, chu, chf, cha, chc, cht, chu, chr, 
; 							che, chr, NULL, CHOICE_CONSTRAINT, 21, 1, 0x00, 0x00, 17, chW, cha, chr, chd, 
; 							DASH, chB, che, chc, chk, SPACE, chS, chy, chs, cht, che, chm, NULL};
; 
; // Board Revision 
; char ParameterBoard_Message[] = {0x00, 0x01, 0x07, 28, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 10, chB, cho, cha, chr, chd, SPACE, chR, che, chv, NULL, 
; 							CHOICE_CONSTRAINT, 10, 1, 0x00, 0x00, 6, chI, chs, chs, DOT, 0x30+BOARD_ISSUE, NULL};
; 
; // Software Revision
; char ParameterSoftware_Message[] = {0x00, 0x01, 0x08, 31, 0x00, STRING_PARAM_TYPE, STRING_PARAM_SIZE, ACCESS_READONLY,
; 		 	  				0x00, WIDGET_NONE, 13, chS, cho, chf, cht, chw, cha, chr, che, SPACE, 
; 							chR, che, chv, NULL, CHOICE_CONSTRAINT, 8, 1, 0x00, 0x00, 5, NO1, DOT, NO0, 
; 							0x30+SOFTWARE_VERSION, NULL};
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
; 		 	  				0x00, WIDGET_COMBO, 4, chE, chQ, NO1, NULL, CHOICE_CONSTRAINT, 24,
; 							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
; 							chE, chn, cha, chb, chl, che, chd, NULL};
; 
; // EQUALIZER2 
; char Parameter6_Message[] = {0x00, 0x03, 0x04, 37, 0x00, INT16_PARAM_TYPE, INT16_PARAM_SIZE, ACCESS_READWRITE,
; 		 	  				0x00, WIDGET_COMBO, 4, chE, chQ, NO2, NULL, CHOICE_CONSTRAINT, 24,
; 							2, 0x00, 0x00, 9, chD, chi, chs, cha, chb, chl, che, chd, NULL, 0x00, 0x01, 8, 
; 							chE, chn, cha, chb, chl, che, chd, NULL};
; 
; 							
; 							
; extern unsigned char mod_address, aes1_lock, aes2_lock, eq1_active, eq2_active;
; typedef struct {
; 		unsigned int length;
; 		unsigned int CRC;
; 		} MultiFrameMessage;
; 		
; MultiFrameMessage Parameter1, Parameter2, Parameter3;
; MultiFrameMessage Parameter4, Parameter5, Parameter6;
; MultiFrameMessage ParamOIDS;
; MultiFrameMessage Menu1OID, MenuSet, MenuSet1;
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
	.dbline 199
;  if ((CANSIT1 & BIT6) == BIT6){	// MOb14 interrupt (SIT14=1)
	lds R24,225
	andi R24,64
	cpi R24,64
	brne L4
X0:
	.dbline 199
	.dbline 200
;  	CANPAGE = (0x0E << 4);		// select MOb14
	ldi R24,224
	sts 237,R24
	.dbline 201
; 	CANSTMOB = 0x00;   			// reset MOb14 status
	clr R2
	sts 238,R2
	.dbline 202
; 	CANRX(14);
	ldi R16,14
	xcall _CANRX
	.dbline 203
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 204
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 205
; 	}
	xjmp L5
L4:
	.dbline 206
;  else if ((CANSIT1 & BIT5) == BIT5){	// MOb13 interrupt (SIT13=1)
	lds R24,225
	andi R24,32
	cpi R24,32
	brne L6
X1:
	.dbline 206
	.dbline 207
;  	CANPAGE = (0x0D << 4);		// select MOb13
	ldi R24,208
	sts 237,R24
	.dbline 208
; 	CANSTMOB = 0x00;   			// reset MOb13 status
	clr R2
	sts 238,R2
	.dbline 209
; 	CANRX(13);
	ldi R16,13
	xcall _CANRX
	.dbline 210
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 211
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 212
; 	}
	xjmp L7
L6:
	.dbline 213
;  else if ((CANSIT1 & BIT4) == BIT4){	// MOb12 interrupt (SIT12=1)
	lds R24,225
	andi R24,16
	cpi R24,16
	brne L8
X2:
	.dbline 213
	.dbline 214
;  	CANPAGE = (0x0C << 4);		// select MOb12
	ldi R24,192
	sts 237,R24
	.dbline 215
; 	CANSTMOB = 0x00;   			// reset MOb12 status
	clr R2
	sts 238,R2
	.dbline 216
; 	CANRX(12);
	ldi R16,12
	xcall _CANRX
	.dbline 217
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 218
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 219
; 	}
	xjmp L9
L8:
	.dbline 220
;  else if ((CANSIT1 & BIT3) == BIT3){	// MOb11 interrupt (SIT11=1)
	lds R24,225
	andi R24,8
	cpi R24,8
	brne L10
X3:
	.dbline 220
	.dbline 221
;  	CANPAGE = (0x0B << 4);		// select MOb11
	ldi R24,176
	sts 237,R24
	.dbline 222
; 	CANSTMOB = 0x00;   			// reset MOb11 status
	clr R2
	sts 238,R2
	.dbline 223
; 	CANRX(11);
	ldi R16,11
	xcall _CANRX
	.dbline 224
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 225
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 226
; 	}
	xjmp L11
L10:
	.dbline 227
;  else if ((CANSIT1 & BIT2) == BIT2){	// MOb10 interrupt (SIT10=1)
	lds R24,225
	andi R24,4
	cpi R24,4
	brne L12
X4:
	.dbline 227
	.dbline 228
;  	CANPAGE = (0x0A << 4);		// select MOb10
	ldi R24,160
	sts 237,R24
	.dbline 229
; 	CANSTMOB = 0x00;   			// reset MOb10 status
	clr R2
	sts 238,R2
	.dbline 230
; 	CANRX(10);
	ldi R16,10
	xcall _CANRX
	.dbline 231
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 232
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 233
; 	}
	xjmp L13
L12:
	.dbline 241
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
	.dbline 241
	.dbline 242
;  	CANPAGE = (0x08 << 4);		// select MOb8
	ldi R24,128
	sts 237,R24
	.dbline 243
; 	CANSTMOB = 0x00;   			// reset MOb8 status
	clr R2
	sts 238,R2
	.dbline 244
; 	CANRX(8);
	ldi R16,8
	xcall _CANRX
	.dbline 245
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 247
; 	//CANTX(9);
; 	}
	xjmp L15
L14:
	.dbline 248
;  else if ((CANSIT2 & BIT7) == BIT7){	// MOb7 interrupt (SIT7=1)
	lds R24,224
	andi R24,128
	cpi R24,128
	brne L16
X6:
	.dbline 248
	.dbline 249
;  	CANPAGE = (0x07 << 4);		// select MOb7
	ldi R24,112
	sts 237,R24
	.dbline 250
; 	CANSTMOB = 0x00;   			// reset MOb7 status
	clr R2
	sts 238,R2
	.dbline 251
; 	CANRX(7);
	ldi R16,7
	xcall _CANRX
	.dbline 252
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 254
; 	//CANTX(9);
; 	}
	xjmp L17
L16:
	.dbline 255
;  else if ((CANSIT2 & BIT6) == BIT6){	// MOb6 interrupt (SIT6=1)
	lds R24,224
	andi R24,64
	cpi R24,64
	brne L18
X7:
	.dbline 255
	.dbline 256
;  	CANPAGE = (0x06 << 4);		// select MOb6
	ldi R24,96
	sts 237,R24
	.dbline 257
; 	CANSTMOB = 0x00;   			// reset MOb6 status
	clr R2
	sts 238,R2
	.dbline 258
; 	CANRX(6);
	ldi R16,6
	xcall _CANRX
	.dbline 259
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 261
; 	//CANTX(9);
; 	}
	xjmp L19
L18:
	.dbline 262
;  else if ((CANSIT2 & BIT5) == BIT5){	// MOb5 interrupt (SIT5=1)
	lds R24,224
	andi R24,32
	cpi R24,32
	brne L20
X8:
	.dbline 262
	.dbline 263
;  	CANPAGE = (0x05 << 4);		// select MOb5
	ldi R24,80
	sts 237,R24
	.dbline 264
; 	CANSTMOB = 0x00;   			// reset MOb5 status
	clr R2
	sts 238,R2
	.dbline 265
; 	CANRX(5);
	ldi R16,5
	xcall _CANRX
	.dbline 266
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 268
; 	//CANTX(9);
; 	}
	xjmp L21
L20:
	.dbline 269
;  else if ((CANSIT2 & BIT4) == BIT4){	// MOb4 interrupt (SIT4=1)
	lds R24,224
	andi R24,16
	cpi R24,16
	brne L22
X9:
	.dbline 269
	.dbline 270
;  	CANPAGE = (0x04 << 4);		// select MOb4
	ldi R24,64
	sts 237,R24
	.dbline 271
; 	CANSTMOB = 0x00;   			// reset MOb4 status
	clr R2
	sts 238,R2
	.dbline 272
; 	CANRX(4);
	ldi R16,4
	xcall _CANRX
	.dbline 273
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 275
; 	//CANTX(9);
; 	}
	xjmp L23
L22:
	.dbline 276
;  else if ((CANSIT2 & BIT3) == BIT3){	// MOb3 interrupt (SIT3=1)
	lds R24,224
	andi R24,8
	cpi R24,8
	brne L24
X10:
	.dbline 276
	.dbline 277
;  	CANPAGE = (0x03 << 4);		// select MOb3
	ldi R24,48
	sts 237,R24
	.dbline 278
; 	CANSTMOB = 0x00;   			// reset MOb3 status
	clr R2
	sts 238,R2
	.dbline 279
; 	CANRX(3);
	ldi R16,3
	xcall _CANRX
	.dbline 280
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 282
; 	//CANTX(9);
; 	}
	xjmp L25
L24:
	.dbline 283
;  else if ((CANSIT2 & BIT2) == BIT2){	// MOb2 interrupt (SIT2=1)
	lds R24,224
	andi R24,4
	cpi R24,4
	brne L26
X11:
	.dbline 283
	.dbline 284
;  	CANPAGE = (0x02 << 4);		// select MOb2
	ldi R24,32
	sts 237,R24
	.dbline 285
; 	CANSTMOB = 0x00;   			// reset MOb2 status
	clr R2
	sts 238,R2
	.dbline 286
; 	CANRX(2);
	ldi R16,2
	xcall _CANRX
	.dbline 287
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 288
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 289
; 	}
	xjmp L27
L26:
	.dbline 290
;  else if ((CANSIT2 & BIT1) == BIT1){	// MOb1 interrupt (SIT1=1)
	lds R24,224
	andi R24,2
	cpi R24,2
	brne L28
X12:
	.dbline 290
	.dbline 291
;  	CANPAGE = (0x01 << 4);		// select MOb1
	ldi R24,16
	sts 237,R24
	.dbline 292
; 	CANSTMOB = 0x00;   			// reset MOb1 status
	clr R2
	sts 238,R2
	.dbline 293
; 	CANRX(1);
	ldi R16,1
	xcall _CANRX
	.dbline 294
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 295
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 296
; 	}
	xjmp L29
L28:
	.dbline 297
;  else if ((CANSIT2 & BIT0) == BIT0){	// MOb0 interrupt (SIT0=1)
	lds R24,224
	andi R24,1
	cpi R24,1
	brne L30
X13:
	.dbline 297
	.dbline 298
;  	CANPAGE = (0x00 << 4);		// select MOb0
	clr R2
	sts 237,R2
	.dbline 299
; 	CANSTMOB = 0x00;   			// reset MOb0 status
	sts 238,R2
	.dbline 300
; 	CANRX(0);
	clr R16
	xcall _CANRX
	.dbline 301
; 	CANCDMOB = 0x88;			// reception enable
	ldi R24,136
	sts 239,R24
	.dbline 302
; 	CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 303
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
	.dbline 308
; }
; 
; /**********************************************************/
; void CANRX(unsigned char MOB_identifier)
; {
	.dbline 309
;  unsigned char message_length = 0;
	clr R22
	.dbline 310
;  unsigned char i = 0;
	clr R20
	.dbline 312
;   
;  message_length = (CANCDMOB & 0x0F);
	lds R22,239
	andi R22,15
	.dbline 313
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
	.dbline 315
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
	.dbline 315
	.dbline 317
;  //if (message_length != 0){
;   	 allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 318
; 	 ERROR_LED_OFF;
	cbi 0x5,1
	.dbline 319
; 	 command_response = YES;
	sts _command_response,R24
	.dbline 320
; 	 COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 322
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
	.dbline 324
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
	.dbline 325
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
	.dbline 326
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
	.dbline 327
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
	.dbline 328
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
	.dbline 330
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
	.dbline 331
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
	.dbline 333
; 	 
; 	 message_test_buffer[message_index] = message_type;
	ldi R24,<_message_test_buffer
	ldi R25,>_message_test_buffer
	lds R30,_message_index
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 334
; 	 if (message_index < (sizeof(message_test_buffer)))
	lds R24,_message_index
	cpi R24,100
	brsh L44
X16:
	.dbline 335
; 	 	message_index++;
	subi R24,255    ; addi 1
	sts _message_index,R24
	xjmp L45
L44:
	.dbline 337
; 	 else
; 	 	 message_index = 0;
	clr R2
	sts _message_index,R2
L45:
	.dbline 339
; 	 
;   	 for (i = 0; i < BUFFER_SIZE; i++){
	clr R20
	xjmp L49
L46:
	.dbline 339
	.dbline 340
; 	   	  WDR();
	wdr
	.dbline 341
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
	.dbline 342
; 		  }
L47:
	.dbline 339
	inc R20
L49:
	.dbline 339
	cpi R20,8
	brlo L46
X17:
	.dbline 343
; 	 for (i = 0; i < message_length; i++){
	clr R20
	xjmp L54
L51:
	.dbline 343
	.dbline 344
; 	   	  WDR();
	wdr
	.dbline 345
; 		  CANPAGE = (CANPAGE | i);
	lds R2,237
	or R2,R20
	sts 237,R2
	.dbline 346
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
	.dbline 347
; 		  }
L52:
	.dbline 343
	inc R20
L54:
	.dbline 343
	cp R20,R22
	brlo L51
X18:
	.dbline 349
; 	 
; 	 DASHBOARD_RESPONSE_SETUP(MOB_identifier);
	mov R16,R10
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 350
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
	.dbline 373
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
	.dbline 377
;  int ix;
;  char temp;
;  
;  for (ix = 0; ix < length; ix++){
	clr R20
	clr R21
	xjmp L60
L57:
	.dbline 377
	.dbline 378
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
	.dbline 379
; 	 temp = data[ix];
	movw R30,R20
	add R30,R12
	adc R31,R13
	ldd R22,z+0
	.dbline 380
; 	 }
L58:
	.dbline 377
	subi R20,255  ; offset = 1
	sbci R21,255
L60:
	.dbline 377
	cp R20,R14
	cpc R21,R15
	brlt L57
X21:
	.dbline 381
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
	.dbline 385
; }
; /***********************************************************/
; void CANreset(void)
; {
	.dbline 386
;  unsigned char i = 0, j = 0;
	clr R16
	.dbline 386
	clr R18
	xjmp L63
L62:
	.dbline 387
;  while (i < 2){   //RX MObs
	.dbline 388
;  	 WDR();
	wdr
	.dbline 390
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 392
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 394
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x96;
	ldi R24,150
	sts 239,R24
	.dbline 401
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
	.dbline 402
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
	.dbline 403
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
	.dbline 404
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
	.dbline 405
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
	.dbline 408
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
	.dbline 417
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
	.dbline 423
; 	  
; 	  //MOb_buffer[j].source_address = ((CANIDT1 & 0x0F) << 2) | ((CANIDT2 & 0xC0) >> 2);
; 	  //CANIDT1 = ((MOb_buffer[i].source_address & 0x3C) >> 2) | (MOb_buffer[i].priority << 6);
; 	  	 
;  	 // CAN Identifier Mask Registers
;  	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 424
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 426
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 429
; 	 //CANIDM4 = 0xFF;
;  	 //CANIDM3 = 0xFF;
;  	 CANIDM2 = 0x3F;
	ldi R24,63
	sts 246,R24
	.dbline 432
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 WDR();
	wdr
	.dbline 435
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 436
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 438
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 439
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 441
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 442
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 444
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L74
L71:
	.dbline 445
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L72:
	.dbline 444
	inc R18
L74:
	.dbline 444
	cpi R18,8
	brlo L71
X22:
	.dbline 446
;  	 i++;
	inc R16
	.dbline 447
; 	 }
L63:
	.dbline 387
	cpi R16,2
	brsh X30
	xjmp L62
X30:
X23:
	xjmp L76
L75:
	.dbline 450
;  
;  #ifdef RECEIVE_MOB
;  while (i < 10){  //TX MObs
	.dbline 451
;  	 WDR();
	wdr
	.dbline 453
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 455
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 457
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x46;
	ldi R24,70
	sts 239,R24
	.dbline 464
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
	.dbline 465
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
	.dbline 466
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
	.dbline 467
; 	 MOb_buffer[i].destination_address = GEAR_CONTROLLER;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+1
	ldi R25,>_MOb_buffer+1
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 468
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
	.dbline 469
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
	.dbline 472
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
	.dbline 475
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
	.dbline 478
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
	.dbline 481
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
	.dbline 489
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
	.dbline 490
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 491
;  	 CANIDM2 = 0x00;
	sts 246,R2
	.dbline 492
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 494
; 	 
; 	 WDR();
	wdr
	.dbline 497
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 498
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 500
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 501
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 503
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 504
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 506
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L92
L89:
	.dbline 507
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L90:
	.dbline 506
	inc R18
L92:
	.dbline 506
	cpi R18,8
	brlo L89
X24:
	.dbline 508
;      i++;
	inc R16
	.dbline 509
;  	 }
L76:
	.dbline 450
	cpi R16,10
	brsh X31
	xjmp L75
X31:
X25:
	xjmp L94
L93:
	.dbline 512
;   #endif
;   
;   while (i < (NO_MOb_buffers-1)){  //RX MObs
	.dbline 513
;  	 WDR();
	wdr
	.dbline 515
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 517
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 519
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 526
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
	.dbline 527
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
	.dbline 528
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
	.dbline 529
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
	.dbline 530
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
	.dbline 531
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 541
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
	.dbline 551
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
	.dbline 554
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 555
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 557
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 560
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 563
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 564
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 566
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 567
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 569
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 570
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 572
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L105
L102:
	.dbline 573
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L103:
	.dbline 572
	inc R18
L105:
	.dbline 572
	cpi R18,8
	brlo L102
X26:
	.dbline 574
;      i++;
	inc R16
	.dbline 575
;  	 }
L94:
	.dbline 512
	cpi R16,14
	brsh X32
	xjmp L93
X32:
X27:
	xjmp L107
L106:
	.dbline 577
; 	 
;   while (i == (NO_MOb_buffers-1)){  //RX MObs
	.dbline 578
;  	 WDR();
	wdr
	.dbline 580
; 	 // CAN Page MOb Register
;  	 CANPAGE = (0x00 | (i << 4));
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 582
;  	 // CAN MOb Status Register
;  	 CANSTMOB = 0x00;
	clr R2
	sts 238,R2
	.dbline 584
;  	 // CAN MOb Control and DLC Register
;  	 CANCDMOB = 0x98;
	ldi R24,152
	sts 239,R24
	.dbline 591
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
	.dbline 592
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
	.dbline 593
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
	.dbline 594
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
	.dbline 595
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
	.dbline 596
; 	 MOb_buffer[i].priority = 0x00;
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+3
	ldi R25,>_MOb_buffer+3
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 606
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
	.dbline 616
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
	.dbline 619
;  	 //CANIDM1 = 0xFF;
; 	 
; 	 CANIDM4 = 0x00;
	clr R2
	sts 244,R2
	.dbline 620
;  	 CANIDM3 = 0x00;
	sts 245,R2
	.dbline 622
;  	 //CANIDM2 = 0x00;
;  	 CANIDM1 = 0x00;
	sts 247,R2
	.dbline 625
; 	 
; 	 
; 	 WDR();
	wdr
	.dbline 628
; 	 
; 	 // CAN Enable MOb Registers
; 	 CANEN2 = 0xFF;
	ldi R24,255
	sts 220,R24
	.dbline 629
; 	 CANEN1 = 0xFF;
	sts 221,R24
	.dbline 631
;  	 // CAN Enable Interrupt MOb Registers
; 	 CANIE2 = 0xFF;
	sts 222,R24
	.dbline 632
; 	 CANIE1 = 0xFF;
	sts 223,R24
	.dbline 634
;  	 // CAN Status Interrupt MOb Registers
; 	 CANSIT2 = 0x00;
	sts 224,R2
	.dbline 635
; 	 CANSIT1 = 0x00;
	sts 225,R2
	.dbline 637
; 
; 	 for (j=0; j < BUFFER_SIZE; j++)
	clr R18
	xjmp L118
L115:
	.dbline 638
; 	 	 CANMSG = 0;
	clr R2
	sts 250,R2
L116:
	.dbline 637
	inc R18
L118:
	.dbline 637
	cpi R18,8
	brlo L115
X28:
	.dbline 639
;      i++;
	inc R16
	.dbline 640
;  	 }
L107:
	.dbline 577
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
	.dbline 645
; 
; }
; /***********************************************************/
; void CANinit(void)
; {
	.dbline 648
;  unsigned char temp;
;  
;  CANreset();
	xcall _CANreset
	.dbline 649
;  CANPAGE = 0x00;
	clr R2
	sts 237,R2
	.dbline 652
;  
;  // CAN Time Stamp Registers
;  CANSTMH = 0x00;
	sts 249,R2
	.dbline 653
;  CANSTML = 0x00;
	sts 248,R2
	.dbline 655
;  // CAN Highest Priority MOb Register
;  CANHPMOB = 0x00;
	sts 236,R2
	.dbline 658
;  // CAN General Control Register
;  //CANGCON = 0x0A;  // LISTENING MODE
;  CANGCON = 0x02;  // NON-LISTENING MODE
	ldi R24,2
	sts 216,R24
	.dbline 660
;  // CAN General Status Register
;  CANGSTA = 0x04;
	ldi R24,4
	sts 217,R24
	.dbline 662
;  // CAN General Interrupt Table
;  CANGIT = 0x80;	//pg 253
	ldi R24,128
	sts 218,R24
	.dbline 664
;  // CAN General Interrupt Enable Register
;  CANGIE = 0xA0; 	//pg 253
	ldi R24,160
	sts 219,R24
	.dbline 666
;  // CAN bitrate = 1 Mbps for a 8.000 MHz clock
;  CANBT1 = 0x00;
	sts 226,R2
	.dbline 667
;  CANBT2 = 0x04;
	ldi R24,4
	sts 227,R24
	.dbline 668
;  CANBT3 = 0x13;
	ldi R24,19
	sts 228,R24
	.dbline 682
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
	.dbline 688
;    
;       
; }
; /***********************************************************/
; void DATA_SETUP(void)
; {
	.dbline 691
;    unsigned char temp;
;    
;    temp = sizeof(MenuSet_Message);
	ldi R20,11
	.dbline 692
;    MenuSet.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet+1,R3
	sts _MenuSet,R2
	.dbline 693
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
	.dbline 695
;    
;    temp = sizeof(MenuName_Message);
	ldi R20,14
	.dbline 696
;    MenuName.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName+1,R3
	sts _MenuName,R2
	.dbline 697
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
	.dbline 699
;    
;    temp = sizeof(MenuName0_Message);
	ldi R20,16
	.dbline 700
;    MenuName0.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName0+1,R3
	sts _MenuName0,R2
	.dbline 701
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
	.dbline 703
;   
;    temp = sizeof(MenuName1_Message);
	ldi R20,18
	.dbline 704
;    MenuName1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuName1+1,R3
	sts _MenuName1,R2
	.dbline 705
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
	.dbline 707
;    
;    temp = sizeof(MenuSet1_Message);
	ldi R20,12
	.dbline 708
;    MenuSet1.length = temp;
	mov R2,R20
	clr R3
	sts _MenuSet1+1,R3
	sts _MenuSet1,R2
	.dbline 709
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
	.dbline 711
; 
;    temp = sizeof(Menu1OID_Message);
	.dbline 712
;    Menu1OID.length = temp;
	mov R2,R20
	clr R3
	sts _Menu1OID+1,R3
	sts _Menu1OID,R2
	.dbline 713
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
	.dbline 715
; 
;    temp = sizeof(ParamOIDS_Message);
	ldi R20,16
	.dbline 716
;    ParamOIDS.length = temp;
	mov R2,R20
	clr R3
	sts _ParamOIDS+1,R3
	sts _ParamOIDS,R2
	.dbline 717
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
	.dbline 719
;    
;    temp = sizeof(Parameter1_Message);
	ldi R20,38
	.dbline 720
;    Parameter1.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter1+1,R3
	sts _Parameter1,R2
	.dbline 721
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
	.dbline 723
;    
;    temp = sizeof(Parameter2_Message);
	.dbline 724
;    Parameter2.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter2+1,R3
	sts _Parameter2,R2
	.dbline 725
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
	.dbline 727
;    
;    temp = sizeof(Parameter3_Message);
	ldi R20,58
	.dbline 728
;    Parameter3.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter3+1,R3
	sts _Parameter3,R2
	.dbline 729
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
	.dbline 731
;    
;    temp = sizeof(Parameter4_Message);
	.dbline 732
;    Parameter4.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter4+1,R3
	sts _Parameter4,R2
	.dbline 733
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
	.dbline 735
;    
;    temp = sizeof(Parameter5_Message);
	ldi R20,41
	.dbline 736
;    Parameter5.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter5+1,R3
	sts _Parameter5,R2
	.dbline 737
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
	.dbline 739
;    
;    temp = sizeof(Parameter6_Message);
	.dbline 740
;    Parameter6.length = temp;
	mov R2,R20
	clr R3
	sts _Parameter6+1,R3
	sts _Parameter6,R2
	.dbline 741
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
	.dbline 743
;    
;    temp = sizeof(ParameterProduct_Message);
	ldi R20,32
	.dbline 744
;    ParameterProduct.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterProduct+1,R3
	sts _ParameterProduct,R2
	.dbline 745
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
	.dbline 747
;    
;    temp = sizeof(ParameterBoard_Message);
	ldi R20,33
	.dbline 748
;    ParameterBoard.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterBoard+1,R3
	sts _ParameterBoard,R2
	.dbline 749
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
	.dbline 751
;    
;    temp = sizeof(ParameterSoftware_Message);
	ldi R20,35
	.dbline 752
;    ParameterSoftware.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterSoftware+1,R3
	sts _ParameterSoftware,R2
	.dbline 753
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
	.dbline 755
; 
;    temp = sizeof(ParameterManu_Message);
	ldi R20,47
	.dbline 756
;    ParameterManu.length = temp;
	mov R2,R20
	clr R3
	sts _ParameterManu+1,R3
	sts _ParameterManu,R2
	.dbline 757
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
	.dbline 759
;    
;    temp = sizeof(ParamProductName_Message);
	ldi R20,11
	.dbline 760
;    ParamProductName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamProductName+1,R3
	sts _ParamProductName,R2
	.dbline 761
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
	.dbline 763
;     
;    temp = sizeof(ParamManuName_Message);
	ldi R20,12
	.dbline 764
;    ParamManuName.length = temp;
	mov R2,R20
	clr R3
	sts _ParamManuName+1,R3
	sts _ParamManuName,R2
	.dbline 765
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
	.dbline 767
;    
;    temp = sizeof(ParamBoardRev_Message);
	ldi R20,10
	.dbline 768
;    ParamBoardRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamBoardRev+1,R3
	sts _ParamBoardRev,R2
	.dbline 769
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
	.dbline 771
;   	
;    temp = sizeof(ParamSoftwareRev_Message);
	ldi R20,9
	.dbline 772
;    ParamSoftwareRev.length = temp;
	mov R2,R20
	clr R3
	sts _ParamSoftwareRev+1,R3
	sts _ParamSoftwareRev,R2
	.dbline 773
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
	.dbline 860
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
	.dbline 861
;  unsigned char message_length = 6;
	ldi R20,6
	.dbline 862
;  unsigned char i = 0, j = NO_TX_MObs;
	clr R10
	.dbline 862
	clr R12
	.dbline 865
;  
; // j = NO_TX_MObs;
;  if (allow_tx == YES){
	lds R24,_allow_tx
	cpi R24,1
	breq X37
	xjmp L143
X37:
X34:
	.dbline 865
	.dbline 866
;  	 WDR();
	wdr
	.dbline 868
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
	.dbline 869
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
	.dbline 870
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
	.dbline 871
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
	.dbline 873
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
	.dbline 874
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
	.dbline 878
; 		
; 	 
; 	  // CAN Page MOb Register
;  	  CANPAGE = (MOB_identifier << 4);
	mov R24,R16
	andi R24,#0x0F
	swap R24
	sts 237,R24
	.dbline 880
; 	 
;    	  for (i = 0; i < length; i++){
	xjmp L153
L150:
	.dbline 880
	.dbline 881
; 	   	  WDR();
	wdr
	.dbline 882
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
	.dbline 883
; 	  	  }
L151:
	.dbline 880
	inc R10
L153:
	.dbline 880
	lds R2,_length
	cp R10,R2
	brlo L150
X35:
	.dbline 886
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
	.dbline 889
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
	.dbline 892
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
	.dbline 895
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
	.dbline 900
; 	  
; 	  //MOb_buffer[j].priority = ((CANIDT1 & 0xC0) >> 6);
; 	  
; 	  //message_length = (CANCDMOB & 0x0F);
; 	  CANCDMOB = BIT4;
	ldi R24,16
	sts 239,R24
	.dbline 901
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
	xjmp L162
L161:
	.dbline 904
; 	  
; 	  while ((CANSTMOB & BIT6) == 0x00)
; 	  		WDR();
	wdr
L162:
	.dbline 903
	lds R2,238
	sbrs R2,6
	rjmp L161
X36:
	.dbline 906
; 	
; 	  allow_tx = NO;
	clr R2
	sts _allow_tx,R2
	.dbline 907
; 	}
L143:
	.dbline -2
L142:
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
	.dbline 911
; }
; /********************************************************************/
; void CAN_TX_TIMER(void)
; {
	.dbline 912
;  if (allow_tx == NO){
	lds R2,_allow_tx
	tst R2
	breq X52
	xjmp L165
X52:
X38:
	.dbline 912
	.dbline 914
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
	xjmp L167
X53:
X39:
	.dbline 914
	.dbline 915
; 	   allow_tx = YES;
	ldi R24,1
	sts _allow_tx,R24
	.dbline 916
; 	   if ((frame_count == 0) && (initial_start == NO)){
	lds R2,_frame_count
	tst R2
	breq X54
	xjmp L169
X54:
X40:
	lds R2,_initial_start
	tst R2
	breq X55
	xjmp L169
X55:
X41:
	.dbline 916
	.dbline 917
; 	   	  COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 918
; 	   	  destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 920
; 		  //destination_address = GEAR_CONTROLLER;
; 		  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 922
; 			
; 		  message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 923
; 	   	  length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 924
; 		  MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 926
; 		  // OID for which the value will be provided
; 		  MOb_buffer[9].buffer[1] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+1,R24
	.dbline 927
; 		  MOb_buffer[9].buffer[2] = 0x05; // Device Name OID = 1.5
	ldi R24,5
	sts _MOb_buffer+126+6+2,R24
	.dbline 929
; 		  // data field length  = 1
; 		  MOb_buffer[9].buffer[3] = STRING_PARAM_SIZE; 
	ldi R24,1
	sts _MOb_buffer+126+6+3,R24
	.dbline 931
; 		  // value
; 		  MOb_buffer[9].buffer[4] = chD;
	ldi R24,68
	sts _MOb_buffer+126+6+4,R24
	.dbline 932
; 		  MOb_buffer[9].buffer[5] = NO6;  
	ldi R24,54
	sts _MOb_buffer+126+6+5,R24
	.dbline 933
; 		  MOb_buffer[9].buffer[6] = chA;
	ldi R24,65
	sts _MOb_buffer+126+6+6,R24
	.dbline 934
; 		  MOb_buffer[9].buffer[7] = NULL;  
	sts _MOb_buffer+126+6+7,R2
	.dbline 935
; 		  timer_constant = TIMER_CONSTANT;
	ldi R20,64
	ldi R21,31
	ldi R22,0
	ldi R23,0
	sts _timer_constant+1,R21
	sts _timer_constant,R20
	sts _timer_constant+2+1,R23
	sts _timer_constant+2,R22
	.dbline 936
; 		  initial_start = YES;
	ldi R24,1
	sts _initial_start,R24
	.dbline 938
; 			
; 		  CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 939
; 	   	  time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 940
; 	   	  }
	xjmp L166
L169:
	.dbline 941
; 	   else if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X56
	xjmp L194
X56:
X42:
	.dbline 941
	.dbline 942
;     		COM_ACTIVITY_LED_ON;
	sbi 0x5,0
	.dbline 943
; 	   		destination_address = CANADDR_TRAP;
	ldi R24,2
	sts _destination_address,R24
	.dbline 945
; 			//destination_address = GEAR_CONTROLLER;
; 			flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 947
; 			
; 			if (parameter_refresh == AES1_LOCK){ 
	lds R2,_parameter_refresh
	tst R2
	brne L196
X43:
	.dbline 947
	.dbline 948
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 949
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 950
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 952
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 953
; 			   MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 955
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 957
; 		 	   // value
; 		 	   if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L209
X44:
	.dbline 957
	.dbline 958
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 959
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 960
; 			   	  }
	xjmp L197
L209:
	.dbline 961
; 			   else{
	.dbline 962
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 963
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 964
; 			   	  }
	.dbline 965
; 			   }
	xjmp L197
L196:
	.dbline 967
; 			
; 			else if (parameter_refresh == AES2_LOCK){ 
	lds R24,_parameter_refresh
	cpi R24,1
	brne L223
X45:
	.dbline 967
	.dbline 968
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 969
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 970
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 972
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+1,R24
	.dbline 973
; 			   MOb_buffer[9].buffer[2] = 0x02;
	sts _MOb_buffer+126+6+2,R24
	.dbline 975
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	sts _MOb_buffer+126+6+3,R24
	.dbline 977
; 		 	   // value
; 		 	   if (aes2_lock != NO_LOCK){  // AES1
	lds R2,_aes2_lock
	tst R2
	breq L236
X46:
	.dbline 977
	.dbline 978
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 979
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 980
; 			   	  }
	xjmp L224
L236:
	.dbline 981
; 			   else{
	.dbline 982
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 983
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 984
; 			   	  }
	.dbline 985
; 			   }
	xjmp L224
L223:
	.dbline 987
; 			
; 			else if (parameter_refresh == EQ1_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,2
	brne L250
X47:
	.dbline 987
	.dbline 988
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 989
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 990
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 992
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 993
; 			   MOb_buffer[9].buffer[2] = 0x03;
	sts _MOb_buffer+126+6+2,R24
	.dbline 995
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 997
; 		 	   // value
; 		 	   if (eq1_active == YES){  // EQ1
	lds R24,_eq1_active
	cpi R24,1
	brne L263
X48:
	.dbline 997
	.dbline 998
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 999
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1000
; 			   	  }
	xjmp L251
L263:
	.dbline 1001
; 			   else{
	.dbline 1002
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1003
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 1004
; 			   	  }
	.dbline 1005
; 			   }
	xjmp L251
L250:
	.dbline 1007
; 			
; 			else if (parameter_refresh == EQ2_ENABLE){ 
	lds R24,_parameter_refresh
	cpi R24,3
	brne L277
X49:
	.dbline 1007
	.dbline 1008
; 			   message_type_response = CANMSG_REPORT_PARAM;
	ldi R24,16
	sts _message_type_response,R24
	.dbline 1009
; 	   		   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1010
; 		 	   MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 1012
; 		 	   // OID for which the value will be provided
; 		 	   MOb_buffer[9].buffer[1] = 0x03;
	ldi R24,3
	sts _MOb_buffer+126+6+1,R24
	.dbline 1013
; 			   MOb_buffer[9].buffer[2] = 0x04;
	ldi R24,4
	sts _MOb_buffer+126+6+2,R24
	.dbline 1015
; 			   // data field length  = 2
; 		 	   MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 1017
; 		 	   // value
; 		 	   if (eq2_active == YES){  // EQ2
	lds R24,_eq2_active
	cpi R24,1
	brne L290
X50:
	.dbline 1017
	.dbline 1018
; 			   	  MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 1019
; 			   	  MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 1020
; 			   	  }
	xjmp L291
L290:
	.dbline 1021
; 			   else{
	.dbline 1022
; 			      MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 1023
; 			   	  MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 1024
; 			   	  }
L291:
	.dbline 1025
; 			   }
L277:
L251:
L224:
L197:
	.dbline 1027
; 			            
; 			parameter_tx_complete = YES;
	ldi R24,1
	sts _parameter_tx_complete,R24
	.dbline 1028
; 			parameter_change = NO;
	clr R2
	sts _parameter_change,R2
	.dbline 1030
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
	.dbline 1031
; 			initial_start = YES;
	sts _initial_start,R24
	.dbline 1033
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 1034
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 1036
; 	   
; 	   		}
	xjmp L166
L194:
	.dbline 1037
; 	   else if (frame_count != 0){
	lds R2,_frame_count
	tst R2
	breq L166
X51:
	.dbline 1037
	.dbline 1038
; 	   		DASHBOARD_RESPONSE_SETUP(mob_temp);
	lds R16,_mob_temp
	xcall _DASHBOARD_RESPONSE_SETUP
	.dbline 1040
; 			
; 			CANTX(9);
	ldi R16,9
	xcall _CANTX
	.dbline 1041
; 	   		time_elasped = 0;
	ldi R20,0
	ldi R21,0
	ldi R22,0
	ldi R23,0
	sts _time_elasped+1,R21
	sts _time_elasped,R20
	sts _time_elasped+2+1,R23
	sts _time_elasped+2,R22
	.dbline 1043
; 	   
; 			}
	.dbline 1062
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
	xjmp L166
L167:
	.dbline 1063
;     else{
	.dbline 1064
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
	.dbline 1065
; 	   COM_ACTIVITY_LED_OFF;
	cbi 0x5,0
	.dbline 1066
; 	   }
	.dbline 1067
; 	}
	xjmp L166
L165:
	.dbline 1069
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
L166:
	.dbline -2
L164:
	.dbline 0 ; func end
	xjmp pop_xgsetF000
	.dbend
	.dbfunc e DASHBOARD_RESPONSE_SETUP _DASHBOARD_RESPONSE_SETUP fV
;      MOB_index -> R16
	.even
_DASHBOARD_RESPONSE_SETUP::
	xcall push_xgset300C
	.dbline -1
	.dbline 1073
; }
; /**********************************************************************/
; void DASHBOARD_RESPONSE_SETUP(unsigned char MOB_index)
; {
	.dbline 1074
;  flags = 3;
	ldi R24,3
	sts _flags,R24
	.dbline 1075
;  switch(message_type){
	lds R20,_message_type
	clr R21
	cpi R20,69
	ldi R30,0
	cpc R21,R30
	breq L310
X57:
	cpi R20,70
	ldi R30,0
	cpc R21,R30
	brne X220
	xjmp L319
X220:
X58:
	cpi R20,71
	ldi R30,0
	cpc R21,R30
	brne X221
	xjmp L425
X221:
X59:
	cpi R20,73
	ldi R30,0
	cpc R21,R30
	brne X222
	xjmp L2349
X222:
X60:
	cpi R20,74
	ldi R30,0
	cpc R21,R30
	brne X223
	xjmp L2652
X223:
X61:
	cpi R20,80
	ldi R30,0
	cpc R21,R30
	brne X224
	xjmp L2785
X224:
X62:
	cpi R20,81
	ldi R30,0
	cpc R21,R30
	brne X225
	xjmp L2918
X225:
X63:
	cpi R20,82
	ldi R30,0
	cpc R21,R30
	brne X226
	xjmp L2947
X226:
X64:
	cpi R20,83
	ldi R30,0
	cpc R21,R30
	brne X227
	xjmp L3212
X227:
X65:
	xjmp L307
L310:
	.dbline 1077
;  	case CANMSG_GET_NUMPARAMS:
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 1078
; 		 frame_count = 0;  // reset count
	clr R2
	sts _frame_count,R2
	.dbline 1081
; 		 
; 		 // return code
; 		 MOb_buffer[9].buffer[0] = 0x00; 
	sts _MOb_buffer+126+6,R2
	.dbline 1083
; 		 // number of parameters = 0x0001
; 		 MOb_buffer[9].buffer[1] = 0x00; 
	sts _MOb_buffer+126+6+1,R2
	.dbline 1084
; 		 MOb_buffer[9].buffer[2] = 0x06;
	ldi R24,6
	sts _MOb_buffer+126+6+2,R24
	.dbline 1086
; 		 //MOb_buffer[9].buffer[2] = 0x02; 
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1088
; 		  
; 		 break;
	xjmp L308
L319:
	.dbline 1090
; 	case CANMSG_GET_PARAM_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1092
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
	breq X228
	xjmp L320
X228:
X66:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R4
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X229
	xjmp L320
X229:
X67:
	.dbline 1092
	.dbline 1108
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
	breq X230
	xjmp L326
X230:
X68:
	.dbline 1108
	.dbline 1109
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1110
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1112
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamOIDS.length & 0xFF00) >> 8); 
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1113
; 		 	   MOb_buffer[9].buffer[1] = (ParamOIDS.length & 0x00FF);
	lds R24,_ParamOIDS
	lds R25,_ParamOIDS+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1115
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamOIDS.CRC & 0xFF00) >> 8); 
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1116
; 		 	   MOb_buffer[9].buffer[3] = (ParamOIDS.CRC & 0x00FF);
	lds R24,_ParamOIDS+2
	lds R25,_ParamOIDS+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1118
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+0);   //0x00
	lds R2,_ParamOIDS_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1120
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
	.dbline 1121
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
	.dbline 1123
; 			   // number of oids returned
; 		 	   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+3);   //6
	lds R2,_ParamOIDS_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1124
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1126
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
	.dbline 1127
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1129
; 			   
; 			   }
	xjmp L308
L326:
	.dbline 1130
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L358
X69:
	.dbline 1130
	.dbline 1131
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1132
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1134
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+4); //0x02
	lds R2,_ParamOIDS_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1135
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+5); //0x01
	lds R2,_ParamOIDS_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1137
; 		 	   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+6); //0x02
	lds R2,_ParamOIDS_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1138
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+7); //0x02
	lds R2,_ParamOIDS_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1140
; 		 	   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+8); //0x03
	lds R2,_ParamOIDS_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1141
; 		 	   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+9); //0x01
	lds R2,_ParamOIDS_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1143
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+10); //0x03
	lds R2,_ParamOIDS_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1144
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+11); //0x02
	lds R2,_ParamOIDS_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1145
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1147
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
	.dbline 1148
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1150
; 			   
; 			   }
	xjmp L308
L358:
	.dbline 1152
; 		    
; 			else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L391
X70:
	.dbline 1152
	.dbline 1153
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1154
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1155
; 		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
	lds R2,_ParamOIDS_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1156
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
	lds R2,_ParamOIDS_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1158
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
	lds R2,_ParamOIDS_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1159
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
	lds R2,_ParamOIDS_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1161
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1163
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
	.dbline 1165
; 			   
; 			   }
	xjmp L308
L391:
	.dbline 1190
; 		    
; 			
; /*			else if (frame_count == 2){
; 			   flags = 0;
; 			   length = 8;
; 		 	   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+12); //0x03
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+13); //0x03
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+14); //0x03
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+15); //0x04
; 			   
; 			   MOb_buffer[9].buffer[4] = *(ParamOIDS_Message+16); //0x01
; 			   MOb_buffer[9].buffer[5] = *(ParamOIDS_Message+17); //0x05
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParamOIDS_Message+18); //0x01
; 			   MOb_buffer[9].buffer[7] = *(ParamOIDS_Message+19); //0x06
; 			   
; 			   frame_count = 3;
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
; 			   mob_temp = MOB_index;
; 			   
; 			   }*/
; 		    
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	breq X231
	xjmp L308
X231:
X71:
	.dbline 1190
	.dbline 1191
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1192
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 1194
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParamOIDS_Message+20); //0x01
	lds R2,_ParamOIDS_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1195
; 			   MOb_buffer[9].buffer[1] = *(ParamOIDS_Message+21); //0x07
	lds R2,_ParamOIDS_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1197
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParamOIDS_Message+22); //0x01
	lds R2,_ParamOIDS_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1198
; 			   MOb_buffer[9].buffer[3] = *(ParamOIDS_Message+23); //0x08
	lds R2,_ParamOIDS_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1200
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1202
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
	.dbline 1204
; 			   
; 			   }
	.dbline 1207
; 		    
; 			
; 			}
	xjmp L308
L320:
	.dbline 1209
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 1210
; 		 break;
	xjmp L308
L425:
	.dbline 1212
; 	case CANMSG_GET_DESCRIPTOR:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 1214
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
	breq X232
	xjmp L426
X232:
X72:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R2
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X233
	xjmp L426
X233:
X73:
	.dbline 1214
	.dbline 1215
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X234
	xjmp L432
X234:
X74:
	.dbline 1215
	.dbline 1216
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1217
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1219
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter1.length & 0xFF00) >> 8); 
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1220
; 		 	   MOb_buffer[9].buffer[1] = (Parameter1.length & 0x00FF);
	lds R24,_Parameter1
	lds R25,_Parameter1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1222
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter1.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1223
; 		 	   MOb_buffer[9].buffer[3] = (Parameter1.CRC & 0x00FF);
	lds R24,_Parameter1+2
	lds R25,_Parameter1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1225
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+0);   //0x00
	lds R2,_Parameter1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1227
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
	.dbline 1228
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
	.dbline 1230
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter1_Message+3);   //13
	lds R2,_Parameter1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1231
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1233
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
	.dbline 1234
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1236
; 			   
; 			   }
	xjmp L308
L432:
	.dbline 1237
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L464
X75:
	.dbline 1237
	.dbline 1238
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1239
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1241
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+4); //0x01
	lds R2,_Parameter1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1243
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1245
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1247
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+7); //ACCESS_READONLY
	lds R2,_Parameter1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1249
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+8); //0x00
	lds R2,_Parameter1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1251
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+9); //WIDGET_NONE
	lds R2,_Parameter1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1253
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+10); //5
	lds R2,_Parameter1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1255
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+11); //chA
	lds R2,_Parameter1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1256
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1258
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
	.dbline 1259
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1261
; 			   
; 			   }
	xjmp L308
L464:
	.dbline 1262
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L497
X76:
	.dbline 1262
	.dbline 1263
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1264
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1265
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+12); //chE
	lds R2,_Parameter1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1266
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter1_Message+13); //chS
	lds R2,_Parameter1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1267
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter1_Message+14); //NO1
	lds R2,_Parameter1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1268
; 			   MOb_buffer[9].buffer[3] = *(Parameter1_Message+15); //NULL
	lds R2,_Parameter1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1270
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1272
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+17); //20
	lds R2,_Parameter1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1274
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+18); //2
	lds R2,_Parameter1_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1276
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+19); //0x00
	lds R2,_Parameter1_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1278
; 		 	   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1279
; 			   timer_constant = FRAME_TIMER_CONSTANT;
	ldi R24,80
	ldi R25,0
	ldi R26,0
	ldi R27,0
	sts _timer_constant+1,R25
	sts _timer_constant,R24
	sts _timer_constant+2+1,R27
	sts _timer_constant+2,R26
	.dbline 1280
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1282
; 			   
; 			   }
	xjmp L308
L497:
	.dbline 1283
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L530
X77:
	.dbline 1283
	.dbline 1284
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1285
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1287
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter1_Message+20); //0x00
	lds R2,_Parameter1_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1289
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+21); //8
	lds R2,_Parameter1_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1291
; 		 	   // No Lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+22); //chN
	lds R2,_Parameter1_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1292
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+23); //cho
	lds R2,_Parameter1_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1293
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+24); //SPACE
	lds R2,_Parameter1_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1294
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+25); //chL
	lds R2,_Parameter1_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1295
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+26); //cho
	lds R2,_Parameter1_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1296
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+27); //chc
	lds R2,_Parameter1_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1297
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1299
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
	.dbline 1300
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1302
; 			   
; 			   }
	xjmp L308
L530:
	.dbline 1303
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L563
X78:
	.dbline 1303
	.dbline 1304
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1305
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1306
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+28); //chK
	lds R2,_Parameter1_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1307
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+29); //NULL
	lds R2,_Parameter1_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1309
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter1_Message+30); //0x00
	lds R2,_Parameter1_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1310
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter1_Message+31); //0x01
	lds R2,_Parameter1_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1312
; 			   //length = 5
; 			   MOb_buffer[9].buffer[4] = *(Parameter1_Message+32); //5
	lds R2,_Parameter1_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1314
; 			   // Lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter1_Message+33); //chL
	lds R2,_Parameter1_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1315
; 			   MOb_buffer[9].buffer[6] = *(Parameter1_Message+34); //cho
	lds R2,_Parameter1_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1316
; 			   MOb_buffer[9].buffer[7] = *(Parameter1_Message+35); //chc
	lds R2,_Parameter1_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1317
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1319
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
	.dbline 1320
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1322
; 			   
; 			   }
	xjmp L308
L563:
	.dbline 1323
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X235
	xjmp L308
X235:
X79:
	.dbline 1323
	.dbline 1324
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1325
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1326
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter1_Message+36); //chk
	lds R2,_Parameter1_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1327
; 			   MOb_buffer[9].buffer[1] = *(Parameter1_Message+37); //NULL
	lds R2,_Parameter1_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1329
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1331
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
	.dbline 1333
; 			   
; 			   }
	.dbline 1335
; 		    
; 			}
	xjmp L308
L426:
	.dbline 1336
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
	breq X236
	xjmp L605
X236:
X80:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X237
	xjmp L605
X237:
X81:
	.dbline 1336
	.dbline 1337
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X238
	xjmp L611
X238:
X82:
	.dbline 1337
	.dbline 1338
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1339
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1341
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter2.length & 0xFF00) >> 8); 
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1342
; 		 	   MOb_buffer[9].buffer[1] = (Parameter2.length & 0x00FF);
	lds R24,_Parameter2
	lds R25,_Parameter2+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1344
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter2.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1345
; 		 	   MOb_buffer[9].buffer[3] = (Parameter2.CRC & 0x00FF);
	lds R24,_Parameter2+2
	lds R25,_Parameter2+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1347
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+0);   //0x00
	lds R2,_Parameter2_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1349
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
	.dbline 1350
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
	.dbline 1352
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter2_Message+3);   //13
	lds R2,_Parameter2_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1353
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1355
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
	.dbline 1356
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1358
; 			   
; 			   }
	xjmp L308
L611:
	.dbline 1359
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L643
X83:
	.dbline 1359
	.dbline 1360
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1361
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1363
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+4); //0x01
	lds R2,_Parameter2_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1365
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter2_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1367
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter2_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1369
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+7); //ACCESS_READONLY
	lds R2,_Parameter2_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1371
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+8); //0x00
	lds R2,_Parameter2_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1373
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+9); //WIDGET_NONE
	lds R2,_Parameter2_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1375
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+10); //5
	lds R2,_Parameter2_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1377
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+11); //chA
	lds R2,_Parameter2_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1378
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1380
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
	.dbline 1381
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1383
; 			   
; 			   }
	xjmp L308
L643:
	.dbline 1384
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L676
X84:
	.dbline 1384
	.dbline 1385
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1386
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1387
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+12); //chE
	lds R2,_Parameter2_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1388
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+13); //chS
	lds R2,_Parameter2_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1389
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+14); //NO2
	lds R2,_Parameter2_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1390
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+15); //NULL
	lds R2,_Parameter2_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1392
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+16); //CHOICE_CONSTRAINT
	lds R2,_Parameter2_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1394
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+17); //20
	lds R2,_Parameter2_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1396
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+18); //2
	lds R2,_Parameter2_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1398
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+19); //0x00
	lds R2,_Parameter2_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1399
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1401
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1403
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
	.dbline 1405
; 			   
; 			   }
	xjmp L308
L676:
	.dbline 1407
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L709
X85:
	.dbline 1407
	.dbline 1408
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1409
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1411
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+20); //0x00
	lds R2,_Parameter2_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1413
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+21); //8
	lds R2,_Parameter2_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1415
; 		 	   // lock
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+22); //chN
	lds R2,_Parameter2_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1416
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+23); //cho
	lds R2,_Parameter2_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1417
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+24); //SPACE
	lds R2,_Parameter2_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1418
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+25); //chL
	lds R2,_Parameter2_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1419
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+26); //cho
	lds R2,_Parameter2_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1420
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+27); //chc
	lds R2,_Parameter2_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1421
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1423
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
	.dbline 1424
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1426
; 			   
; 			   }
	xjmp L308
L709:
	.dbline 1427
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L742
X86:
	.dbline 1427
	.dbline 1428
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1429
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1430
; 			   MOb_buffer[9].buffer[0] = *(Parameter2_Message+28); //chk
	lds R2,_Parameter2_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1431
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+29); //NULL
	lds R2,_Parameter2_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1433
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter2_Message+30); //0x00
	lds R2,_Parameter2_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1434
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter2_Message+31); //0x01
	lds R2,_Parameter2_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1436
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter2_Message+32); //5
	lds R2,_Parameter2_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1438
; 			   //lock
; 			   MOb_buffer[9].buffer[5] = *(Parameter2_Message+33); //chL
	lds R2,_Parameter2_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1439
; 			   MOb_buffer[9].buffer[6] = *(Parameter2_Message+34); //cho
	lds R2,_Parameter2_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1440
; 			   MOb_buffer[9].buffer[7] = *(Parameter2_Message+35); //chc
	lds R2,_Parameter2_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1441
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1443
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
	.dbline 1444
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1446
; 			   
; 			   }
	xjmp L308
L742:
	.dbline 1447
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X239
	xjmp L308
X239:
X87:
	.dbline 1447
	.dbline 1448
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1449
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 1450
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter2_Message+36); //chk
	lds R2,_Parameter2_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1451
; 			   MOb_buffer[9].buffer[1] = *(Parameter2_Message+37); //NULL
	lds R2,_Parameter2_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1453
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1455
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
	.dbline 1456
; 			   }
	.dbline 1457
; 			}
	xjmp L308
L605:
	.dbline 1458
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
	breq X240
	xjmp L784
X240:
X88:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X241
	xjmp L784
X241:
X89:
	.dbline 1458
	.dbline 1459
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X242
	xjmp L790
X242:
X90:
	.dbline 1459
	.dbline 1460
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1461
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1463
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter3.length & 0xFF00) >> 8); 
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1464
; 		 	   MOb_buffer[9].buffer[1] = (Parameter3.length & 0x00FF);
	lds R24,_Parameter3
	lds R25,_Parameter3+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1466
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter3.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1467
; 		 	   MOb_buffer[9].buffer[3] = (Parameter3.CRC & 0x00FF);
	lds R24,_Parameter3+2
	lds R25,_Parameter3+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1469
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+0);   //0x00
	lds R2,_Parameter3_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1471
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
	.dbline 1472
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
	.dbline 1474
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+3);   //54
	lds R2,_Parameter3_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1475
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1477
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
	.dbline 1478
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1480
; 			   
; 			   }
	xjmp L308
L790:
	.dbline 1481
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L822
X91:
	.dbline 1481
	.dbline 1482
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1483
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1485
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+4); //0x00
	lds R2,_Parameter3_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1487
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+5); //INT16_PARAM_TYPE
	lds R2,_Parameter3_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1489
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+6); //INT16_PARAM_SIZE
	lds R2,_Parameter3_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1491
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter3_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter3_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1493
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+8); //0x00
	lds R2,_Parameter3_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1495
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+9); //WIDGET_COMBO
	lds R2,_Parameter3_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1497
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+10); //5
	lds R2,_Parameter3_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1499
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+11); //chA
	lds R2,_Parameter3_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1500
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1502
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
	.dbline 1503
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1505
; 			   
; 			   }
	xjmp L308
L822:
	.dbline 1506
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L855
X92:
	.dbline 1506
	.dbline 1507
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1508
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1509
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+12); //chE
	lds R2,_Parameter3_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1510
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+13); //chS
	lds R2,_Parameter3_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1511
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+14); //NO1
	lds R2,_Parameter3_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1512
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+15); //SPACE
	lds R2,_Parameter3_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1513
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter3_Message+16); //chO
	lds R2,_Parameter3_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1514
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter3_Message+17); //chu
	lds R2,_Parameter3_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1515
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter3_Message+18); //cht
	lds R2,_Parameter3_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1516
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+19); //chp
	lds R2,_Parameter3_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1517
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1519
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1521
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
	.dbline 1523
; 			   
; 			   }
	xjmp L308
L855:
	.dbline 1525
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L888
X93:
	.dbline 1525
	.dbline 1526
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1527
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1528
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter3_Message+20); //chu
	lds R2,_Parameter3_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1529
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter3_Message+21); //cht
	lds R2,_Parameter3_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1530
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+22); //NULL
	lds R2,_Parameter3_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1532
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter3_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1534
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+24); //33
	lds R2,_Parameter3_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1536
; 		 	   // 4 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+25); //4
	lds R2,_Parameter3_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1538
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+26); //0x00
	lds R2,_Parameter3_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1539
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter3_Message+27); //0x00
	lds R2,_Parameter3_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1540
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1542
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
	.dbline 1543
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1545
; 			   
; 			   }
	xjmp L308
L888:
	.dbline 1546
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L921
X94:
	.dbline 1546
	.dbline 1547
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1548
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1550
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+28); //5
	lds R2,_Parameter3_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1552
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+29); //chA
	lds R2,_Parameter3_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1553
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter3_Message+30); //chE
	lds R2,_Parameter3_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1554
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+31); //chS
	lds R2,_Parameter3_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1555
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+32); //NO1
	lds R2,_Parameter3_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1556
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+33); //NULL
	lds R2,_Parameter3_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1558
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+34); //0x00
	lds R2,_Parameter3_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1559
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+35); //0x01
	lds R2,_Parameter3_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1560
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1562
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
	.dbline 1563
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1565
; 			   
; 			   }
	xjmp L308
L921:
	.dbline 1566
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L954
X95:
	.dbline 1566
	.dbline 1567
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1568
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1570
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+36); //5
	lds R2,_Parameter3_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1572
; 			   //AES2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+37); //chA
	lds R2,_Parameter3_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1573
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+38); //chE
	lds R2,_Parameter3_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1574
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+39); //chS
	lds R2,_Parameter3_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1575
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+40); //NO2
	lds R2,_Parameter3_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1576
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+41); //NULL
	lds R2,_Parameter3_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1578
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+42); //0x00
	lds R2,_Parameter3_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1579
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+43); //0x02
	lds R2,_Parameter3_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1581
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1583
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
	.dbline 1584
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1585
; 			   }
	xjmp L308
L954:
	.dbline 1587
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L987
X96:
	.dbline 1587
	.dbline 1588
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1589
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1591
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+44); //5
	lds R2,_Parameter3_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1593
; 			   //REF1
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+45); //chR
	lds R2,_Parameter3_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1594
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+46); //che
	lds R2,_Parameter3_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1595
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+47); //chf
	lds R2,_Parameter3_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1596
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+48); //NO1
	lds R2,_Parameter3_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1597
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+49); //NULL
	lds R2,_Parameter3_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1599
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter3_Message+50); //0x00
	lds R2,_Parameter3_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1600
; 			   MOb_buffer[9].buffer[7] = *(Parameter3_Message+51); //0x03
	lds R2,_Parameter3_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1602
; 			   
; 			   frame_count = 7;
	ldi R24,7
	sts _frame_count,R24
	.dbline 1604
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
	.dbline 1605
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1606
; 			   }
	xjmp L308
L987:
	.dbline 1608
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X243
	xjmp L308
X243:
X97:
	.dbline 1608
	.dbline 1609
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1610
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1612
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter3_Message+52); //5
	lds R2,_Parameter3_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1614
; 			   //REF2
; 			   MOb_buffer[9].buffer[1] = *(Parameter3_Message+53); //chR
	lds R2,_Parameter3_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1615
; 			   MOb_buffer[9].buffer[2] = *(Parameter3_Message+54); //che
	lds R2,_Parameter3_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1616
; 			   MOb_buffer[9].buffer[3] = *(Parameter3_Message+55); //chf
	lds R2,_Parameter3_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1617
; 			   MOb_buffer[9].buffer[4] = *(Parameter3_Message+56); //NO2
	lds R2,_Parameter3_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1618
; 			   MOb_buffer[9].buffer[5] = *(Parameter3_Message+57); //NULL
	lds R2,_Parameter3_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1620
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1622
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
	.dbline 1623
; 			   }
	.dbline 1626
; 			
; 			
; 			}
	xjmp L308
L784:
	.dbline 1628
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
	breq X244
	xjmp L1045
X244:
X98:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	breq X245
	xjmp L1045
X245:
X99:
	.dbline 1628
	.dbline 1629
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X246
	xjmp L1051
X246:
X100:
	.dbline 1629
	.dbline 1630
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1631
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1633
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter4.length & 0xFF00) >> 8); 
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1634
; 		 	   MOb_buffer[9].buffer[1] = (Parameter4.length & 0x00FF);
	lds R24,_Parameter4
	lds R25,_Parameter4+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1636
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter4.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1637
; 		 	   MOb_buffer[9].buffer[3] = (Parameter4.CRC & 0x00FF);
	lds R24,_Parameter4+2
	lds R25,_Parameter4+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1639
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+0);   //0x00
	lds R2,_Parameter4_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1641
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
	.dbline 1642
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
	.dbline 1644
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+3);   //47
	lds R2,_Parameter4_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1645
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1647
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
	.dbline 1648
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1650
; 			   
; 			   }
	xjmp L308
L1051:
	.dbline 1651
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1083
X101:
	.dbline 1651
	.dbline 1652
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1653
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1655
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+4); //0x01
	lds R2,_Parameter4_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1657
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter4_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1659
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter4_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1661
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter4_Message+7); //ACCESS_READWRITE
	lds R2,_Parameter4_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1663
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+8); //0x00
	lds R2,_Parameter4_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1665
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+9); //WIDGET_NONE
	lds R2,_Parameter4_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1667
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+10); //5
	lds R2,_Parameter4_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1669
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+11); //chA
	lds R2,_Parameter4_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1670
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1672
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
	.dbline 1673
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1675
; 			   
; 			   }
	xjmp L308
L1083:
	.dbline 1676
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1116
X102:
	.dbline 1676
	.dbline 1677
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1678
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1679
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+12); //chE
	lds R2,_Parameter4_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1680
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+13); //chS
	lds R2,_Parameter4_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1681
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+14); //NO1
	lds R2,_Parameter4_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1682
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+15); //SPACE
	lds R2,_Parameter4_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1683
; 		 	   MOb_buffer[9].buffer[4] = *(Parameter4_Message+16); //chO
	lds R2,_Parameter4_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1684
; 		 	   MOb_buffer[9].buffer[5] = *(Parameter4_Message+17); //chu
	lds R2,_Parameter4_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1685
; 		 	   MOb_buffer[9].buffer[6] = *(Parameter4_Message+18); //cht
	lds R2,_Parameter4_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1686
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+19); //chp
	lds R2,_Parameter4_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1687
; 		 	   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1689
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1691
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
	.dbline 1693
; 			   
; 			   }
	xjmp L308
L1116:
	.dbline 1695
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1149
X103:
	.dbline 1695
	.dbline 1696
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1697
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1698
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter4_Message+20); //chu
	lds R2,_Parameter4_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1699
; 		 	   MOb_buffer[9].buffer[1] = *(Parameter4_Message+21); //cht
	lds R2,_Parameter4_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1700
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+22); //NULL
	lds R2,_Parameter4_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1702
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+23); //CHOICE_CONSTRAINT
	lds R2,_Parameter4_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1704
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+24); //20
	lds R2,_Parameter4_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1706
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+25); //4
	lds R2,_Parameter4_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1708
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+26); //0x00
	lds R2,_Parameter4_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1709
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter4_Message+27); //0x00
	lds R2,_Parameter4_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1710
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1712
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
	.dbline 1713
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1715
; 			   
; 			   }
	xjmp L308
L1149:
	.dbline 1716
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1182
X104:
	.dbline 1716
	.dbline 1717
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1718
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1720
; 			   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+28); //5
	lds R2,_Parameter4_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1722
; 		 	   // AES1
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+29); //chA
	lds R2,_Parameter4_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1723
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter4_Message+30); //chE
	lds R2,_Parameter4_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1724
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+31); //chS
	lds R2,_Parameter4_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1725
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+32); //NO1
	lds R2,_Parameter4_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1726
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+33); //NULL
	lds R2,_Parameter4_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1728
; 			   //second choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+34); //0x00
	lds R2,_Parameter4_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1729
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+35); //0x01
	lds R2,_Parameter4_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1730
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1732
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
	.dbline 1733
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1735
; 			   
; 			   }
	xjmp L308
L1182:
	.dbline 1736
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	brne L1215
X105:
	.dbline 1736
	.dbline 1737
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1738
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1740
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+36); //5
	lds R2,_Parameter4_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1742
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+37); //chA
	lds R2,_Parameter4_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1743
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+38); //chE
	lds R2,_Parameter4_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1744
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+39); //chS
	lds R2,_Parameter4_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1745
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+40); //NO2
	lds R2,_Parameter4_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1746
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+41); //NULL
	lds R2,_Parameter4_Message+41
	sts _MOb_buffer+126+6+5,R2
	.dbline 1748
; 			   //third choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+42); //0x00
	lds R2,_Parameter4_Message+42
	sts _MOb_buffer+126+6+6,R2
	.dbline 1749
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+43); //0x02
	lds R2,_Parameter4_Message+43
	sts _MOb_buffer+126+6+7,R2
	.dbline 1751
; 			   
; 			   frame_count = 6;
	ldi R24,6
	sts _frame_count,R24
	.dbline 1753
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
	.dbline 1754
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1755
; 			   }
	xjmp L308
L1215:
	.dbline 1757
; 			
; 			else if (frame_count == 6){
	lds R24,_frame_count
	cpi R24,6
	brne L1248
X106:
	.dbline 1757
	.dbline 1758
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1759
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1761
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+44); //5
	lds R2,_Parameter4_Message+44
	sts _MOb_buffer+126+6,R2
	.dbline 1763
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+45); //chR
	lds R2,_Parameter4_Message+45
	sts _MOb_buffer+126+6+1,R2
	.dbline 1764
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+46); //che
	lds R2,_Parameter4_Message+46
	sts _MOb_buffer+126+6+2,R2
	.dbline 1765
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+47); //chf
	lds R2,_Parameter4_Message+47
	sts _MOb_buffer+126+6+3,R2
	.dbline 1766
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+48); //NO1
	lds R2,_Parameter4_Message+48
	sts _MOb_buffer+126+6+4,R2
	.dbline 1767
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+49); //NULL
	lds R2,_Parameter4_Message+49
	sts _MOb_buffer+126+6+5,R2
	.dbline 1769
; 			   //fourth choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter4_Message+50); //0x00
	lds R2,_Parameter4_Message+50
	sts _MOb_buffer+126+6+6,R2
	.dbline 1770
; 			   MOb_buffer[9].buffer[7] = *(Parameter4_Message+51); //0x03
	lds R2,_Parameter4_Message+51
	sts _MOb_buffer+126+6+7,R2
	.dbline 1772
; 			   
; 			   frame_count = 7;
	ldi R24,7
	sts _frame_count,R24
	.dbline 1774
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
	.dbline 1775
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1776
; 			   }
	xjmp L308
L1248:
	.dbline 1778
; 			
; 			else if (frame_count == 7){
	lds R24,_frame_count
	cpi R24,7
	breq X247
	xjmp L308
X247:
X107:
	.dbline 1778
	.dbline 1779
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1780
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 1782
; 		 	   //length
; 			   MOb_buffer[9].buffer[0] = *(Parameter4_Message+52); //5
	lds R2,_Parameter4_Message+52
	sts _MOb_buffer+126+6,R2
	.dbline 1784
; 			   //lock
; 			   MOb_buffer[9].buffer[1] = *(Parameter4_Message+53); //chR
	lds R2,_Parameter4_Message+53
	sts _MOb_buffer+126+6+1,R2
	.dbline 1785
; 			   MOb_buffer[9].buffer[2] = *(Parameter4_Message+54); //che
	lds R2,_Parameter4_Message+54
	sts _MOb_buffer+126+6+2,R2
	.dbline 1786
; 			   MOb_buffer[9].buffer[3] = *(Parameter4_Message+55); //chf
	lds R2,_Parameter4_Message+55
	sts _MOb_buffer+126+6+3,R2
	.dbline 1787
; 			   MOb_buffer[9].buffer[4] = *(Parameter4_Message+56); //NO2
	lds R2,_Parameter4_Message+56
	sts _MOb_buffer+126+6+4,R2
	.dbline 1788
; 			   MOb_buffer[9].buffer[5] = *(Parameter4_Message+57); //NULL
	lds R2,_Parameter4_Message+57
	sts _MOb_buffer+126+6+5,R2
	.dbline 1790
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1792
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
	.dbline 1793
; 			   }
	.dbline 1796
; 			
; 			
; 			}
	xjmp L308
L1045:
	.dbline 1797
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
	breq X248
	xjmp L1306
X248:
X108:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X249
	xjmp L1306
X249:
X109:
	.dbline 1797
	.dbline 1798
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X250
	xjmp L1312
X250:
X110:
	.dbline 1798
	.dbline 1799
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1800
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1802
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter5.length & 0xFF00) >> 8); 
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1803
; 		 	   MOb_buffer[9].buffer[1] = (Parameter5.length & 0x00FF);
	lds R24,_Parameter5
	lds R25,_Parameter5+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1805
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter5.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1806
; 		 	   MOb_buffer[9].buffer[3] = (Parameter5.CRC & 0x00FF);
	lds R24,_Parameter5+2
	lds R25,_Parameter5+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1808
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+0);   //0x00
	lds R2,_Parameter5_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1810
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
	.dbline 1811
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
	.dbline 1813
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+3);   //13
	lds R2,_Parameter5_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1814
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1816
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
	.dbline 1817
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1819
; 			   
; 			   }
	xjmp L308
L1312:
	.dbline 1820
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1344
X111:
	.dbline 1820
	.dbline 1821
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1822
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1824
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+4); //0x01
	lds R2,_Parameter5_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1826
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter5_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1828
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter5_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1830
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+7); //ACCESS_READONLY
	lds R2,_Parameter5_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1832
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+8); //0x00
	lds R2,_Parameter5_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1834
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+9); //WIDGET_NONE
	lds R2,_Parameter5_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1836
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+10); //5
	lds R2,_Parameter5_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1838
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+11); //chE
	lds R2,_Parameter5_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1839
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1841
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
	.dbline 1842
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1844
; 			   
; 			   }
	xjmp L308
L1344:
	.dbline 1845
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1377
X112:
	.dbline 1845
	.dbline 1846
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1847
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1848
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+12); //chQ
	lds R2,_Parameter5_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1849
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+13); //NO1
	lds R2,_Parameter5_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1850
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+14); //NULL
	lds R2,_Parameter5_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1852
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter5_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1854
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+16); //20
	lds R2,_Parameter5_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1856
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+17); //2
	lds R2,_Parameter5_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1858
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+18); //0x00
	lds R2,_Parameter5_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1859
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter5_Message+19); //0x00
	lds R2,_Parameter5_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1860
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1862
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1864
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
	.dbline 1866
; 			   
; 			   }
	xjmp L308
L1377:
	.dbline 1868
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1410
X113:
	.dbline 1868
	.dbline 1869
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1870
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1872
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+20); //9
	lds R2,_Parameter5_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1874
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+21); //chD
	lds R2,_Parameter5_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1875
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter5_Message+22); //chi
	lds R2,_Parameter5_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 1876
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+23); //chs
	lds R2,_Parameter5_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 1877
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+24); //cha
	lds R2,_Parameter5_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 1878
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+25); //chb
	lds R2,_Parameter5_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 1879
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+26); //chl
	lds R2,_Parameter5_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 1880
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+27); //che
	lds R2,_Parameter5_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 1881
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 1883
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
	.dbline 1884
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1886
; 			   
; 			   }
	xjmp L308
L1410:
	.dbline 1887
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1443
X114:
	.dbline 1887
	.dbline 1888
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1889
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1890
; 			   MOb_buffer[9].buffer[0] = *(Parameter5_Message+28); //chd
	lds R2,_Parameter5_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 1891
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+29); //NULL
	lds R2,_Parameter5_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 1893
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+30); //0x00
	lds R2,_Parameter5_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 1894
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter5_Message+31); //0x01
	lds R2,_Parameter5_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 1896
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+32); //10
	lds R2,_Parameter5_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 1898
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter5_Message+33); //chE
	lds R2,_Parameter5_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 1899
; 			   MOb_buffer[9].buffer[6] = *(Parameter5_Message+34); //chn
	lds R2,_Parameter5_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 1900
; 			   MOb_buffer[9].buffer[7] = *(Parameter5_Message+35); //cha
	lds R2,_Parameter5_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 1901
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 1903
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
	.dbline 1904
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1906
; 			   
; 			   }
	xjmp L308
L1443:
	.dbline 1907
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X251
	xjmp L308
X251:
X115:
	.dbline 1907
	.dbline 1908
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 1909
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 1910
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter5_Message+36); //chb
	lds R2,_Parameter5_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 1911
; 			   MOb_buffer[9].buffer[1] = *(Parameter5_Message+37); //chl
	lds R2,_Parameter5_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 1912
; 			   MOb_buffer[9].buffer[2] = *(Parameter5_Message+38); //che
	lds R2,_Parameter5_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 1913
; 			   MOb_buffer[9].buffer[3] = *(Parameter5_Message+39); //chd
	lds R2,_Parameter5_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 1914
; 			   MOb_buffer[9].buffer[4] = *(Parameter5_Message+40); //NULL
	lds R2,_Parameter5_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 1916
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 1918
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
	.dbline 1919
; 			   }
	.dbline 1920
; 			}
	xjmp L308
L1306:
	.dbline 1921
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
	breq X252
	xjmp L1497
X252:
X116:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X253
	xjmp L1497
X253:
X117:
	.dbline 1921
	.dbline 1922
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X254
	xjmp L1503
X254:
X118:
	.dbline 1922
	.dbline 1923
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 1924
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1926
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((Parameter6.length & 0xFF00) >> 8); 
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 1927
; 		 	   MOb_buffer[9].buffer[1] = (Parameter6.length & 0x00FF);
	lds R24,_Parameter6
	lds R25,_Parameter6+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 1929
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Parameter6.CRC & 0xFF00) >> 8); 
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 1930
; 		 	   MOb_buffer[9].buffer[3] = (Parameter6.CRC & 0x00FF);
	lds R24,_Parameter6+2
	lds R25,_Parameter6+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 1932
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+0);   //0x00
	lds R2,_Parameter6_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 1934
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
	.dbline 1935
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
	.dbline 1937
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+3);   //13
	lds R2,_Parameter6_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 1938
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 1940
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
	.dbline 1941
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1943
; 			   
; 			   }
	xjmp L308
L1503:
	.dbline 1944
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1535
X119:
	.dbline 1944
	.dbline 1945
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1946
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1948
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+4); //0x01
	lds R2,_Parameter6_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 1950
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+5); //INT16U_PARAM_TYPE
	lds R2,_Parameter6_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 1952
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+6); //INT16U_PARAM_SIZE
	lds R2,_Parameter6_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 1954
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+7); //ACCESS_READONLY
	lds R2,_Parameter6_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 1956
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+8); //0x00
	lds R2,_Parameter6_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 1958
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+9); //WIDGET_NONE
	lds R2,_Parameter6_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 1960
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+10); //5
	lds R2,_Parameter6_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 1962
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+11); //chE
	lds R2,_Parameter6_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 1963
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 1965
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
	.dbline 1966
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1968
; 			   
; 			   }
	xjmp L308
L1535:
	.dbline 1969
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1568
X120:
	.dbline 1969
	.dbline 1970
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1971
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1972
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+12); //chQ
	lds R2,_Parameter6_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 1973
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+13); //NO2
	lds R2,_Parameter6_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 1974
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+14); //NULL
	lds R2,_Parameter6_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 1976
; 		 	   // constraint type
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+15); //CHOICE_CONSTRAINT
	lds R2,_Parameter6_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 1978
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+16); //20
	lds R2,_Parameter6_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 1980
; 		 	   // 2 choices
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+17); //2
	lds R2,_Parameter6_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 1982
; 		 	   // first choice
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+18); //0x00
	lds R2,_Parameter6_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 1983
; 		 	   MOb_buffer[9].buffer[7] = *(Parameter6_Message+19); //0x00
	lds R2,_Parameter6_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 1984
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 1986
; 			   
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 1988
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
	.dbline 1990
; 			   
; 			   }
	xjmp L308
L1568:
	.dbline 1992
; 			
; 			else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1601
X121:
	.dbline 1992
	.dbline 1993
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 1994
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 1996
; 		 	   // length  = 5
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+20); //9
	lds R2,_Parameter6_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 1998
; 		 	   // disabled
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+21); //chD
	lds R2,_Parameter6_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 1999
; 		 	   MOb_buffer[9].buffer[2] = *(Parameter6_Message+22); //chi
	lds R2,_Parameter6_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2000
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+23); //chs
	lds R2,_Parameter6_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2001
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+24); //cha
	lds R2,_Parameter6_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2002
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+25); //chb
	lds R2,_Parameter6_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2003
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+26); //chl
	lds R2,_Parameter6_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 2004
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+27); //che
	lds R2,_Parameter6_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 2005
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2007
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
	.dbline 2008
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2010
; 			   
; 			   }
	xjmp L308
L1601:
	.dbline 2011
; 		    else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1634
X122:
	.dbline 2011
	.dbline 2012
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2013
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2014
; 			   MOb_buffer[9].buffer[0] = *(Parameter6_Message+28); //chd
	lds R2,_Parameter6_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 2015
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+29); //NULL
	lds R2,_Parameter6_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 2017
; 		 	   // second choice
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+30); //0x00
	lds R2,_Parameter6_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 2018
; 		 	   MOb_buffer[9].buffer[3] = *(Parameter6_Message+31); //0x01
	lds R2,_Parameter6_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 2020
; 			   //length
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+32); //10
	lds R2,_Parameter6_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 2022
; 			   //enabled
; 			   MOb_buffer[9].buffer[5] = *(Parameter6_Message+33); //chE
	lds R2,_Parameter6_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 2023
; 			   MOb_buffer[9].buffer[6] = *(Parameter6_Message+34); //chn
	lds R2,_Parameter6_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 2024
; 			   MOb_buffer[9].buffer[7] = *(Parameter6_Message+35); //cha
	lds R2,_Parameter6_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 2025
; 			   frame_count = 5;
	ldi R24,5
	sts _frame_count,R24
	.dbline 2027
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
	.dbline 2028
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2030
; 			   
; 			   }
	xjmp L308
L1634:
	.dbline 2031
; 		    else if (frame_count == 5){
	lds R24,_frame_count
	cpi R24,5
	breq X255
	xjmp L308
X255:
X123:
	.dbline 2031
	.dbline 2032
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2033
; 			   length = 5;
	ldi R24,5
	sts _length,R24
	.dbline 2034
; 		 	   MOb_buffer[9].buffer[0] = *(Parameter6_Message+36); //chb
	lds R2,_Parameter6_Message+36
	sts _MOb_buffer+126+6,R2
	.dbline 2035
; 			   MOb_buffer[9].buffer[1] = *(Parameter6_Message+37); //chl
	lds R2,_Parameter6_Message+37
	sts _MOb_buffer+126+6+1,R2
	.dbline 2036
; 			   MOb_buffer[9].buffer[2] = *(Parameter6_Message+38); //che
	lds R2,_Parameter6_Message+38
	sts _MOb_buffer+126+6+2,R2
	.dbline 2037
; 			   MOb_buffer[9].buffer[3] = *(Parameter6_Message+39); //chd
	lds R2,_Parameter6_Message+39
	sts _MOb_buffer+126+6+3,R2
	.dbline 2038
; 			   MOb_buffer[9].buffer[4] = *(Parameter6_Message+40); //NULL
	lds R2,_Parameter6_Message+40
	sts _MOb_buffer+126+6+4,R2
	.dbline 2040
; 			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2042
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
	.dbline 2043
; 			   }
	.dbline 2044
; 			}
	xjmp L308
L1497:
	.dbline 2045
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
	breq X256
	xjmp L1688
X256:
X124:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	breq X257
	xjmp L1688
X257:
X125:
	.dbline 2045
	.dbline 2046
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X258
	xjmp L1694
X258:
X126:
	.dbline 2046
	.dbline 2047
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2048
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2050
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterProduct.length & 0xFF00) >> 8); 
	lds R24,_ParameterProduct
	lds R25,_ParameterProduct+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2051
; 		 	   MOb_buffer[9].buffer[1] = (ParameterProduct.length & 0x00FF);
	lds R24,_ParameterProduct
	lds R25,_ParameterProduct+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2053
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterProduct.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterProduct+2
	lds R25,_ParameterProduct+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2054
; 		 	   MOb_buffer[9].buffer[3] = (ParameterProduct.CRC & 0x00FF);
	lds R24,_ParameterProduct+2
	lds R25,_ParameterProduct+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2056
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+0);   //0x00
	lds R2,_ParameterProduct_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2058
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
	.dbline 2059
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
	.dbline 2061
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+3);   //27
	lds R2,_ParameterProduct_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2062
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2064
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
	.dbline 2065
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2067
; 			   
; 			   }
	xjmp L308
L1694:
	.dbline 2068
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1726
X127:
	.dbline 2068
	.dbline 2069
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2070
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2072
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+4); //0x01
	lds R2,_ParameterProduct_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2074
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+5); //INT16_PARAM_TYPE
	lds R2,_ParameterProduct_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2076
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+6); //INT16_PARAM_SIZE
	lds R2,_ParameterProduct_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2078
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+7); //ACCESS_READONLY
	lds R2,_ParameterProduct_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2080
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+8); //0x00
	lds R2,_ParameterProduct_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2082
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+9); //WIDGET_NONE
	lds R2,_ParameterProduct_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2084
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+10); //8
	lds R2,_ParameterProduct_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2086
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+11); //chP
	lds R2,_ParameterProduct_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2087
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2089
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
	.dbline 2090
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2092
; 			   
; 			   }
	xjmp L308
L1726:
	.dbline 2093
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1759
X128:
	.dbline 2093
	.dbline 2094
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2095
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2096
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+12); //chr
	lds R2,_ParameterProduct_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2097
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+13); //cho
	lds R2,_ParameterProduct_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2098
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+14); //chd
	lds R2,_ParameterProduct_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2099
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+15); //chu
	lds R2,_ParameterProduct_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2100
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+16); //chc
	lds R2,_ParameterProduct_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2101
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+17); //cht
	lds R2,_ParameterProduct_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2103
; 			   // constraint type
; 			   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+18); //CHOICE_CONSTRAINT
	lds R2,_ParameterProduct_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2105
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+19); //11
	lds R2,_ParameterProduct_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2106
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2108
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
	.dbline 2109
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2110
; 			   }
	xjmp L308
L1759:
	.dbline 2111
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1792
X129:
	.dbline 2111
	.dbline 2112
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2113
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2115
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+20); //1
	lds R2,_ParameterProduct_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2117
; 			   //first choice
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+21); //0x00
	lds R2,_ParameterProduct_Message+21
	sts _MOb_buffer+126+6,R2
	.dbline 2118
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+22); //0x00
	lds R2,_ParameterProduct_Message+22
	sts _MOb_buffer+126+6+1,R2
	.dbline 2120
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParameterProduct_Message+23); //7
	lds R2,_ParameterProduct_Message+23
	sts _MOb_buffer+126+6+2,R2
	.dbline 2122
; 			   
; 			   MOb_buffer[9].buffer[3] = *(ParameterProduct_Message+24); //chD
	lds R2,_ParameterProduct_Message+24
	sts _MOb_buffer+126+6+3,R2
	.dbline 2123
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterProduct_Message+25); //NO6
	lds R2,_ParameterProduct_Message+25
	sts _MOb_buffer+126+6+4,R2
	.dbline 2124
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterProduct_Message+26); //NO2
	lds R2,_ParameterProduct_Message+26
	sts _MOb_buffer+126+6+5,R2
	.dbline 2125
; 		 	   MOb_buffer[9].buffer[6] = *(ParameterProduct_Message+27); //NO0
	lds R2,_ParameterProduct_Message+27
	sts _MOb_buffer+126+6+6,R2
	.dbline 2126
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2128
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
	.dbline 2129
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2130
; 			   }
	xjmp L308
L1792:
	.dbline 2132
; 			
; 			else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	breq X259
	xjmp L308
X259:
X130:
	.dbline 2132
	.dbline 2133
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2134
; 			   length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 2136
; 		 	   
; 			   MOb_buffer[9].buffer[7] = *(ParameterProduct_Message+28); //NO1
	lds R2,_ParameterProduct_Message+28
	sts _MOb_buffer+126+6+7,R2
	.dbline 2137
; 			   MOb_buffer[9].buffer[0] = *(ParameterProduct_Message+29); //chA
	lds R2,_ParameterProduct_Message+29
	sts _MOb_buffer+126+6,R2
	.dbline 2138
; 			   MOb_buffer[9].buffer[1] = *(ParameterProduct_Message+30); //NULL
	lds R2,_ParameterProduct_Message+30
	sts _MOb_buffer+126+6+1,R2
	.dbline 2140
; 			     
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2142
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
	.dbline 2144
; 			   
; 			   }
	.dbline 2145
; 			}
	xjmp L308
L1688:
	.dbline 2147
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
	breq X260
	xjmp L1837
X260:
X131:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	breq X261
	xjmp L1837
X261:
X132:
	.dbline 2147
	.dbline 2148
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X262
	xjmp L1843
X262:
X133:
	.dbline 2148
	.dbline 2149
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2150
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2152
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterManu.length & 0xFF00) >> 8); 
	lds R24,_ParameterManu
	lds R25,_ParameterManu+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2153
; 		 	   MOb_buffer[9].buffer[1] = (ParameterManu.length & 0x00FF);
	lds R24,_ParameterManu
	lds R25,_ParameterManu+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2155
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterManu.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterManu+2
	lds R25,_ParameterManu+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2156
; 		 	   MOb_buffer[9].buffer[3] = (ParameterManu.CRC & 0x00FF);
	lds R24,_ParameterManu+2
	lds R25,_ParameterManu+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2158
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+0);   //0x00
	lds R2,_ParameterManu_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2160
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
	.dbline 2161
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
	.dbline 2163
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+3);   //42
	lds R2,_ParameterManu_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2164
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2166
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
	.dbline 2167
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2169
; 			   
; 			   }
	xjmp L308
L1843:
	.dbline 2170
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L1875
X134:
	.dbline 2170
	.dbline 2171
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2172
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2174
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+4); //0x01
	lds R2,_ParameterManu_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2176
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+5); //INT16_PARAM_TYPE
	lds R2,_ParameterManu_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2178
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+6); //INT16_PARAM_SIZE
	lds R2,_ParameterManu_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2180
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+7); //ACCESS_READONLY
	lds R2,_ParameterManu_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2182
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+8); //0x00
	lds R2,_ParameterManu_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2184
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+9); //WIDGET_NONE
	lds R2,_ParameterManu_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2186
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+10); //8
	lds R2,_ParameterManu_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2188
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+11); //chM
	lds R2,_ParameterManu_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2189
; 			   frame_count = 2;
	ldi R24,2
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
	.dbline 2194
; 			   
; 			   }
	xjmp L308
L1875:
	.dbline 2195
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L1908
X135:
	.dbline 2195
	.dbline 2196
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2197
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2198
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+12); //cha
	lds R2,_ParameterManu_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2199
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+13); //chn
	lds R2,_ParameterManu_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2200
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+14); //chu
	lds R2,_ParameterManu_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2201
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+15); //chf
	lds R2,_ParameterManu_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2202
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+16); //cha
	lds R2,_ParameterManu_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2203
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+17); //chc
	lds R2,_ParameterManu_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2204
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+18); //cht
	lds R2,_ParameterManu_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2205
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+19); //chu
	lds R2,_ParameterManu_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2206
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2208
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
	.dbline 2209
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2210
; 			   }
	xjmp L308
L1908:
	.dbline 2212
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L1941
X136:
	.dbline 2212
	.dbline 2213
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2214
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2215
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+20); //chr
	lds R2,_ParameterManu_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2216
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+21); //che
	lds R2,_ParameterManu_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2217
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+22); //chr
	lds R2,_ParameterManu_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2218
; 			   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+23); //NULL
	lds R2,_ParameterManu_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2220
; 			   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+24); //CHOICE_CONSTRAINT
	lds R2,_ParameterManu_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2222
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+25); //21
	lds R2,_ParameterManu_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2224
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+26); //1
	lds R2,_ParameterManu_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 2226
; 			   
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+27); //0x00
	lds R2,_ParameterManu_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 2227
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2229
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
	.dbline 2230
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2231
; 			   }
	xjmp L308
L1941:
	.dbline 2233
; 			
; 			else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	brne L1974
X137:
	.dbline 2233
	.dbline 2234
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2235
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2236
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterManu_Message+28); //0x00
	lds R2,_ParameterManu_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 2238
; 			   
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+29); //17
	lds R2,_ParameterManu_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 2240
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+30); //chW
	lds R2,_ParameterManu_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 2241
; 			   MOb_buffer[9].buffer[3] = *(ParameterManu_Message+31); //cha
	lds R2,_ParameterManu_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 2242
; 			   MOb_buffer[9].buffer[4] = *(ParameterManu_Message+32); //chr
	lds R2,_ParameterManu_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 2243
; 			   MOb_buffer[9].buffer[5] = *(ParameterManu_Message+33); //chd
	lds R2,_ParameterManu_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 2244
; 			   MOb_buffer[9].buffer[6] = *(ParameterManu_Message+34); //DASH
	lds R2,_ParameterManu_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 2245
; 			   MOb_buffer[9].buffer[7] = *(ParameterManu_Message+35); //chB
	lds R2,_ParameterManu_Message+35
	sts _MOb_buffer+126+6+7,R2
	.dbline 2247
; 
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2249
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
	.dbline 2250
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2251
; 			   }
	xjmp L308
L1974:
	.dbline 2253
; 			  
; 		   else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	breq X263
	xjmp L308
X263:
X138:
	.dbline 2253
	.dbline 2254
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2255
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 2257
; 		 	   
;    			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+36); //che
	lds R2,_ParameterManu_Message+36
	sts _MOb_buffer+126+6+1,R2
	.dbline 2258
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+37); //chc
	lds R2,_ParameterManu_Message+37
	sts _MOb_buffer+126+6+2,R2
	.dbline 2259
; 			   MOb_buffer[9].buffer[1] = *(ParameterManu_Message+38); //chk
	lds R2,_ParameterManu_Message+38
	sts _MOb_buffer+126+6+1,R2
	.dbline 2260
; 			   MOb_buffer[9].buffer[2] = *(ParameterManu_Message+39); //NULL
	lds R2,_ParameterManu_Message+39
	sts _MOb_buffer+126+6+2,R2
	.dbline 2262
; 
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2264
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
	.dbline 2266
; 			   
; 			   }
	.dbline 2267
; 			}
	xjmp L308
L1837:
	.dbline 2270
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
	breq X264
	xjmp L2025
X264:
X139:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	breq X265
	xjmp L2025
X265:
X140:
	.dbline 2270
	.dbline 2271
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X266
	xjmp L2031
X266:
X141:
	.dbline 2271
	.dbline 2272
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2273
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2275
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterBoard.length & 0xFF00) >> 8); 
	lds R24,_ParameterBoard
	lds R25,_ParameterBoard+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2276
; 		 	   MOb_buffer[9].buffer[1] = (ParameterBoard.length & 0x00FF);
	lds R24,_ParameterBoard
	lds R25,_ParameterBoard+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2278
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterBoard.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterBoard+2
	lds R25,_ParameterBoard+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2279
; 		 	   MOb_buffer[9].buffer[3] = (ParameterBoard.CRC & 0x00FF);
	lds R24,_ParameterBoard+2
	lds R25,_ParameterBoard+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2281
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+0);   //0x00
	lds R2,_ParameterBoard_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2283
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
	.dbline 2284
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
	.dbline 2286
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+3);   //28
	lds R2,_ParameterBoard_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2287
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2289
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
	.dbline 2290
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2292
; 			   
; 			   }
	xjmp L308
L2031:
	.dbline 2293
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2063
X142:
	.dbline 2293
	.dbline 2294
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2295
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2297
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+4); //0x01
	lds R2,_ParameterBoard_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2299
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+5); //INT16_PARAM_TYPE
	lds R2,_ParameterBoard_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2301
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+6); //INT16_PARAM_SIZE
	lds R2,_ParameterBoard_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2303
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+7); //ACCESS_READONLY
	lds R2,_ParameterBoard_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2305
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+8); //0x00
	lds R2,_ParameterBoard_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2307
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+9); //WIDGET_NONE
	lds R2,_ParameterBoard_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2309
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+10); //8
	lds R2,_ParameterBoard_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2311
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+11); //chB
	lds R2,_ParameterBoard_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2312
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2314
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
	.dbline 2315
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2317
; 			   
; 			   }
	xjmp L308
L2063:
	.dbline 2318
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2096
X143:
	.dbline 2318
	.dbline 2319
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2320
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2321
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+12); //cho
	lds R2,_ParameterBoard_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2322
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+13); //cha
	lds R2,_ParameterBoard_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2323
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+14); //chr
	lds R2,_ParameterBoard_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2324
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+15); //chd
	lds R2,_ParameterBoard_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2325
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+16); //SPACE
	lds R2,_ParameterBoard_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2326
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+17); //chR
	lds R2,_ParameterBoard_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2327
; 			   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+18); //che
	lds R2,_ParameterBoard_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2328
; 			   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+19); //chv
	lds R2,_ParameterBoard_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2329
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2331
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
	.dbline 2332
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2333
; 			   }
	xjmp L308
L2096:
	.dbline 2335
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L2129
X144:
	.dbline 2335
	.dbline 2336
; 			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+20); //NULL
	lds R2,_ParameterBoard_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2338
; 			   // constraint type
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+21); //CHOICE_CONSTRAINT
	lds R2,_ParameterBoard_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2340
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+22); //10
	lds R2,_ParameterBoard_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2342
; 			   
; 			   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+23); //1
	lds R2,_ParameterBoard_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2344
; 			   
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+24); //0x00
	lds R2,_ParameterBoard_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2345
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterBoard_Message+25); //0x00
	lds R2,_ParameterBoard_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2347
; 			   
; 		 	   MOb_buffer[9].buffer[6] = *(ParameterBoard_Message+26); //6
	lds R2,_ParameterBoard_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 2349
; 			   
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterBoard_Message+27); //chI
	lds R2,_ParameterBoard_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 2350
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2352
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
	.dbline 2353
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2354
; 			   }
	xjmp L308
L2129:
	.dbline 2356
; 			
; 			else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	breq X267
	xjmp L308
X267:
X145:
	.dbline 2356
	.dbline 2358
; 			   
; 			   MOb_buffer[9].buffer[0] = *(ParameterBoard_Message+28); //chs
	lds R2,_ParameterBoard_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 2359
; 			   MOb_buffer[9].buffer[1] = *(ParameterBoard_Message+29); //chs
	lds R2,_ParameterBoard_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 2360
; 			   MOb_buffer[9].buffer[2] = *(ParameterBoard_Message+30); //DOT
	lds R2,_ParameterBoard_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 2362
; 			   
; 			   MOb_buffer[9].buffer[3] = *(ParameterBoard_Message+31); //0x30+BOARD_REVISION
	lds R2,_ParameterBoard_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 2364
; 			   
; 			   MOb_buffer[9].buffer[4] = *(ParameterBoard_Message+32); //NULL
	lds R2,_ParameterBoard_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 2365
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2367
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
	.dbline 2369
; 			   
; 			   }
	.dbline 2370
; 			}
	xjmp L308
L2025:
	.dbline 2371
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
	breq X268
	xjmp L2183
X268:
X146:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	breq X269
	xjmp L2183
X269:
X147:
	.dbline 2371
	.dbline 2372
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X270
	xjmp L2189
X270:
X148:
	.dbline 2372
	.dbline 2373
; 			   flags = 2; // frame 1
	ldi R24,2
	sts _flags,R24
	.dbline 2374
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2376
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParameterSoftware.length & 0xFF00) >> 8); 
	lds R24,_ParameterSoftware
	lds R25,_ParameterSoftware+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6,R2
	.dbline 2377
; 		 	   MOb_buffer[9].buffer[1] = (ParameterSoftware.length & 0x00FF);
	lds R24,_ParameterSoftware
	lds R25,_ParameterSoftware+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2379
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParameterSoftware.CRC & 0xFF00) >> 8); 
	lds R24,_ParameterSoftware+2
	lds R25,_ParameterSoftware+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2380
; 		 	   MOb_buffer[9].buffer[3] = (ParameterSoftware.CRC & 0x00FF);
	lds R24,_ParameterSoftware+2
	lds R25,_ParameterSoftware+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2382
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+0);   //0x00
	lds R2,_ParameterSoftware_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2384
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
	.dbline 2385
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
	.dbline 2387
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+3);   //17
	lds R2,_ParameterSoftware_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2388
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2390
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
	.dbline 2391
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2393
; 			   
; 			   }
	xjmp L308
L2189:
	.dbline 2394
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2221
X149:
	.dbline 2394
	.dbline 2395
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2396
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2398
; 		 	   // version
; 			   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+4); //0x01
	lds R2,_ParameterSoftware_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2400
; 			   // data type
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+5); //STRING_PARAM_TYPE
	lds R2,_ParameterSoftware_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2402
; 		 	   // size of data field
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+6); //STRING_PARAM_SIZE
	lds R2,_ParameterSoftware_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2404
; 			   // read/write access
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+7); //ACCESS_READONLY
	lds R2,_ParameterSoftware_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2406
; 		 	   // precision of numbers displayed
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+8); //0x00
	lds R2,_ParameterSoftware_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2408
; 		 	   // widget type
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+9); //WIDGET_NONE
	lds R2,_ParameterSoftware_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2410
; 			   // name length
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+10); //8
	lds R2,_ParameterSoftware_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2412
; 			   // name (first character)
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+11); //chS
	lds R2,_ParameterSoftware_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 2413
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 2415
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
	.dbline 2416
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2418
; 			   
; 			   }
	xjmp L308
L2221:
	.dbline 2419
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	brne L2254
X150:
	.dbline 2419
	.dbline 2420
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2421
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2422
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+12); //cho
	lds R2,_ParameterSoftware_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 2423
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+13); //chf
	lds R2,_ParameterSoftware_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 2424
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+14); //cht
	lds R2,_ParameterSoftware_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 2425
; 		 	   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+15); //chw
	lds R2,_ParameterSoftware_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 2426
; 		 	   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+16); //cha
	lds R2,_ParameterSoftware_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 2427
; 		 	   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+17); //chr
	lds R2,_ParameterSoftware_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 2428
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+18); //che
	lds R2,_ParameterSoftware_Message+18
	sts _MOb_buffer+126+6+6,R2
	.dbline 2429
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+19); //SPACE
	lds R2,_ParameterSoftware_Message+19
	sts _MOb_buffer+126+6+7,R2
	.dbline 2430
; 			   frame_count = 3;
	ldi R24,3
	sts _frame_count,R24
	.dbline 2432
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
	.dbline 2433
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2434
; 			   }
	xjmp L308
L2254:
	.dbline 2436
; 			   
; 			 else if (frame_count == 3){
	lds R24,_frame_count
	cpi R24,3
	brne L2287
X151:
	.dbline 2436
	.dbline 2437
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 2438
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2439
; 		 	   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+20); //chR
	lds R2,_ParameterSoftware_Message+20
	sts _MOb_buffer+126+6,R2
	.dbline 2440
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+21); //che
	lds R2,_ParameterSoftware_Message+21
	sts _MOb_buffer+126+6+1,R2
	.dbline 2441
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+22); //chv
	lds R2,_ParameterSoftware_Message+22
	sts _MOb_buffer+126+6+2,R2
	.dbline 2442
; 			   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+23); //NULL
	lds R2,_ParameterSoftware_Message+23
	sts _MOb_buffer+126+6+3,R2
	.dbline 2444
; 			   // constraint type
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+24); //CHOICE_CONSTRAINT
	lds R2,_ParameterSoftware_Message+24
	sts _MOb_buffer+126+6+4,R2
	.dbline 2446
; 		 	   // constraint length
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+25); //8
	lds R2,_ParameterSoftware_Message+25
	sts _MOb_buffer+126+6+5,R2
	.dbline 2448
; 			   
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+26); //1
	lds R2,_ParameterSoftware_Message+26
	sts _MOb_buffer+126+6+6,R2
	.dbline 2450
; 			   
; 			   MOb_buffer[9].buffer[7] = *(ParameterSoftware_Message+27); //0x00
	lds R2,_ParameterSoftware_Message+27
	sts _MOb_buffer+126+6+7,R2
	.dbline 2451
; 			   frame_count = 4;
	ldi R24,4
	sts _frame_count,R24
	.dbline 2453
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
	.dbline 2454
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2455
; 			   }
	xjmp L308
L2287:
	.dbline 2457
; 			   
; 		     else if (frame_count == 4){
	lds R24,_frame_count
	cpi R24,4
	breq X271
	xjmp L308
X271:
X152:
	.dbline 2457
	.dbline 2458
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2459
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2461
; 		 	   
; 			   MOb_buffer[9].buffer[0] = *(ParameterSoftware_Message+28); //0x00
	lds R2,_ParameterSoftware_Message+28
	sts _MOb_buffer+126+6,R2
	.dbline 2463
; 			   
; 			   MOb_buffer[9].buffer[1] = *(ParameterSoftware_Message+29); //5
	lds R2,_ParameterSoftware_Message+29
	sts _MOb_buffer+126+6+1,R2
	.dbline 2465
; 			   
; 			   MOb_buffer[9].buffer[2] = *(ParameterSoftware_Message+30); //NO1
	lds R2,_ParameterSoftware_Message+30
	sts _MOb_buffer+126+6+2,R2
	.dbline 2466
; 			   MOb_buffer[9].buffer[3] = *(ParameterSoftware_Message+31); //DOT
	lds R2,_ParameterSoftware_Message+31
	sts _MOb_buffer+126+6+3,R2
	.dbline 2467
; 			   MOb_buffer[9].buffer[4] = *(ParameterSoftware_Message+32); //NO0
	lds R2,_ParameterSoftware_Message+32
	sts _MOb_buffer+126+6+4,R2
	.dbline 2468
; 			   MOb_buffer[9].buffer[5] = *(ParameterSoftware_Message+33); //0x30+SOFTWARE_REVISON
	lds R2,_ParameterSoftware_Message+33
	sts _MOb_buffer+126+6+5,R2
	.dbline 2469
; 			   MOb_buffer[9].buffer[6] = *(ParameterSoftware_Message+34); //NULL
	lds R2,_ParameterSoftware_Message+34
	sts _MOb_buffer+126+6+6,R2
	.dbline 2471
; 			   			   
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2473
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
	.dbline 2475
; 			   
; 			   }
	.dbline 2476
; 			}
	xjmp L308
L2183:
	.dbline 2480
; 
; 		 
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2482
; 			 
; 		 break;
	xjmp L308
L2349:
	.dbline 2518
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
	.dbline 2519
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
	breq X272
	xjmp L2350
X272:
X153:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2350
X154:
	.dbline 2519
	.dbline 2520
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2521
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2522
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2524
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
	.dbline 2525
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
	.dbline 2527
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2529
; 		 	// value
; 		 	if (aes1_lock != NO_LOCK){  // AES1
	lds R2,_aes1_lock
	tst R2
	breq L2371
X155:
	.dbline 2529
	.dbline 2530
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2531
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2532
; 			   }
	xjmp L308
L2371:
	.dbline 2533
; 			else{
	.dbline 2534
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2535
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 2536
; 			   }
	.dbline 2537
; 			}
	xjmp L308
L2350:
	.dbline 2538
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
	breq X273
	xjmp L2385
X273:
X156:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2385
X157:
	.dbline 2538
	.dbline 2539
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2540
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2541
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2543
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
	.dbline 2544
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
	.dbline 2546
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2548
; 		 	// value
; 		 	if (aes2_lock != NO_LOCK){  // AES2
	lds R2,_aes2_lock
	tst R2
	breq L2406
X158:
	.dbline 2548
	.dbline 2549
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2550
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2551
; 			   }
	xjmp L308
L2406:
	.dbline 2552
; 			else{
	.dbline 2553
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2554
; 			   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
	sts _MOb_buffer+126+6+5,R2
	.dbline 2555
; 			   }
	.dbline 2556
; 			}
	xjmp L308
L2385:
	.dbline 2557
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
	brne L2420
X159:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2420
X160:
	.dbline 2557
	.dbline 2558
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2559
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2560
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2562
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
	.dbline 2563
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
	.dbline 2565
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2568
; 		 	// value
; 		 	//if ((Astatus & BIT0) != NO_LOCK){  // AES1 SELECTOR
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2569
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2575
; 			//   }
; 			//else{
; 			//   MOb_buffer[9].buffer[4] = 0x00;
; 			//   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
; 			//   }
; 			}
	xjmp L308
L2420:
	.dbline 2576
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
	brne L2447
X161:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2447
X162:
	.dbline 2576
	.dbline 2577
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2578
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2579
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2581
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
	.dbline 2582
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
	.dbline 2584
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2587
; 		 	// value
; 		 	//if ((Astatus & BIT1) != NO_LOCK){  // AES2 SELECTOR
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2588
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2594
; 			//   }
; 			//else{
; 			//   MOb_buffer[9].buffer[4] = 0x00;
; 			//   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
; 			//   }
; 			}
	xjmp L308
L2447:
	.dbline 2595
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
	breq X274
	xjmp L2474
X274:
X163:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	brne L2474
X164:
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2600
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
	.dbline 2601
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
	.dbline 2603
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2605
; 		 	// value
; 		 	if (eq1_active == YES){
	lds R24,_eq1_active
	cpi R24,1
	brne L2495
X165:
	.dbline 2605
	.dbline 2606
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2607
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2608
; 			   }
	xjmp L308
L2495:
	.dbline 2609
; 			else{
	.dbline 2610
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2611
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2612
; 			   }
	.dbline 2613
; 			}
	xjmp L308
L2474:
	.dbline 2614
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
	breq X275
	xjmp L2509
X275:
X166:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	brne L2509
X167:
	.dbline 2614
	.dbline 2615
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2616
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2617
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2619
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
	.dbline 2620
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
	.dbline 2622
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2624
; 		 	// value
; 		 	if (eq2_active == YES){
	lds R24,_eq2_active
	cpi R24,1
	brne L2530
X168:
	.dbline 2624
	.dbline 2625
; 		   	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2626
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2627
; 			   }
	xjmp L308
L2530:
	.dbline 2628
; 			else{
	.dbline 2629
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2630
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2631
; 			   }
	.dbline 2632
; 			}
	xjmp L308
L2509:
	.dbline 2634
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
	brne L2544
X169:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,5
	brne L2544
X170:
	.dbline 2634
	.dbline 2635
; 		 	  length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2636
; 		 	  frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2637
; 		 	  MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2639
; 		 	  // OID for which the value will be provided
; 		 	  MOb_buffer[9].buffer[1] = MOb_buffer[MOB_index].buffer[1]; //0x01
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+1
	ldi R25,>_MOb_buffer+6+1
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+1,R2
	.dbline 2640
; 			  MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x05
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2642
; 			  // data field length  = 2
; 		 	  MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2644
; 		 	  // value
; 		 	  MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2645
; 			  MOb_buffer[9].buffer[5] = 0x00;  // ENABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2685
; 			
; 
; /*		 	if (frame_count == 0){
; 			   flags = 2; // frame 1
; 			   length = 8;
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamProductName.length & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[1] = (ParamProductName.length & 0x00FF);
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamProductName.CRC & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[3] = (ParamProductName.CRC & 0x00FF);
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+0);   //0x00
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x05
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamProductName_Message+3);   //STRING_PARAM_SIZE
; 			   frame_count = 1;
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
; 			   mob_temp = MOB_index;
; 			   
; 			   }
; 			else if (frame_count == 1){
; 			   flags = 1;
; 			   length = 7;
; 		 	   MOb_buffer[9].buffer[0] = *(ParamProductName_Message+4); //chD
; 			   MOb_buffer[9].buffer[1] = *(ParamProductName_Message+5); //NO6
; 		 	   MOb_buffer[9].buffer[2] = *(ParamProductName_Message+6); //NO2
; 			   MOb_buffer[9].buffer[3] = *(ParamProductName_Message+7); //NO0
; 		 	   MOb_buffer[9].buffer[4] = *(ParamProductName_Message+8); //NO1
; 		 	   MOb_buffer[9].buffer[5] = *(ParamProductName_Message+9); //chA
; 			   MOb_buffer[9].buffer[6] = *(ParamProductName_Message+10); //NULL
; 			   frame_count = 0;
; 			   
; 			   timer_constant = TIMER_CONSTANT;
; 			   
; 			   }*/
; 			}
	xjmp L308
L2544:
	.dbline 2687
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
	brne L2571
X171:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,6
	brne L2571
X172:
	.dbline 2687
	.dbline 2688
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2689
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2690
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2692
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
	.dbline 2693
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x06
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2695
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2697
; 		 	// value
; 		 	MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2698
; 			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2739
; 		 
; 
; /*		 	if (frame_count == 0){
; 			   flags = 2; // frame 1
; 			   length = 8;
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamManuName.length & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[1] = (ParamManuName.length & 0x00FF);
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamManuName.CRC & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[3] = (ParamManuName.CRC & 0x00FF);
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+0);   //0x00
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x06
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+3);   //STRING_PARAM_SIZE
; 			   frame_count = 1;
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
; 			   mob_temp = MOB_index;
; 			   
; 			   }
; 			else if (frame_count == 1){
; 			   flags = 1;
; 			   length = 8;
; 		 	   MOb_buffer[9].buffer[0] = *(ParamManuName_Message+4); //chW
; 			   MOb_buffer[9].buffer[1] = *(ParamManuName_Message+5); //cha
; 			   MOb_buffer[9].buffer[2] = *(ParamManuName_Message+6); //chr
; 		 	   MOb_buffer[9].buffer[3] = *(ParamManuName_Message+7); //chd
; 			   MOb_buffer[9].buffer[4] = *(ParamManuName_Message+8); //chB
; 			   MOb_buffer[9].buffer[5] = *(ParamManuName_Message+9); //che
; 			   MOb_buffer[9].buffer[6] = *(ParamManuName_Message+10); //chk
; 			   MOb_buffer[9].buffer[7] = *(ParamManuName_Message+11); //NULL
; 			   frame_count = 0;
; 			   
; 			   timer_constant = TIMER_CONSTANT;
; 			   
; 			   }*/
; 			}
	xjmp L308
L2571:
	.dbline 2741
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
	brne L2598
X173:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,7
	brne L2598
X174:
	.dbline 2741
	.dbline 2742
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2743
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2744
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2746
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
	.dbline 2747
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x07
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2749
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2751
; 		 	// value
; 		    MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2752
; 			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2790
; 		 
; /*		 	if (frame_count == 0){
; 			   flags = 2; // frame 1
; 			   length = 8;
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamBoardRev.length & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[1] = (ParamBoardRev.length & 0x00FF);
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamBoardRev.CRC & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[3] = (ParamBoardRev.CRC & 0x00FF);
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+0);   //0x00
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x07
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamBoardRev_Message+3);   //STRING_PARAM_SIZE
; 			   frame_count = 1;
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
; 			   mob_temp = MOB_index;
; 			   
; 			   }
; 			else if (frame_count == 1){
; 			   flags = 1;
; 			   length = 6;
; 		 	   MOb_buffer[9].buffer[0] = *(ParamBoardRev_Message+4); //chI
; 			   MOb_buffer[9].buffer[1] = *(ParamBoardRev_Message+5); //chs
; 			   MOb_buffer[9].buffer[2] = *(ParamBoardRev_Message+6); //chs
; 		 	   MOb_buffer[9].buffer[3] = *(ParamBoardRev_Message+7); //DOT
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+8); //0x30+ISSUE
; 			   MOb_buffer[9].buffer[5] = *(ParamBoardRev_Message+9); //NULL
; 			   frame_count = 0;
; 			   
; 			   timer_constant = TIMER_CONSTANT;
; 			   
; 			   }*/
; 			}
	xjmp L308
L2598:
	.dbline 2792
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
	brne L2625
X175:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,8
	brne L2625
X176:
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2797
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
	.dbline 2798
; 			MOb_buffer[9].buffer[2] = MOb_buffer[MOB_index].buffer[2]; //0x08
	ldi R24,14
	mul R24,R16
	movw R30,R0
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	sts _MOb_buffer+126+6+2,R2
	.dbline 2800
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2802
; 		 	// value
; 		 	MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2803
; 			MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2841
; 		 
; 
; /*		 	if (frame_count == 0){
; 			   flags = 2; // frame 1
; 			   length = 8;
; 		 	   // message_length
; 			   MOb_buffer[9].buffer[0] = ((ParamBoardRev.length & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[1] = (ParamBoardRev.length & 0x00FF);
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((ParamBoardRev.CRC & 0xFF00) >> 8); 
; 		 	   MOb_buffer[9].buffer[3] = (ParamBoardRev.CRC & 0x00FF);
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+0);   //0x00
; 			   // OID for descriptor
; 			   MOb_buffer[9].buffer[5] = MOb_buffer[MOB_index].buffer[1]; //0x01
; 			   MOb_buffer[9].buffer[6] = MOb_buffer[MOB_index].buffer[2]; //0x08
; 			   // length of descriptor
; 		 	   MOb_buffer[9].buffer[7] = *(ParamBoardRev_Message+3);   //STRING_PARAM_SIZE
; 			   frame_count = 1;
; 			   
; 			   timer_constant = FRAME_TIMER_CONSTANT;
; 			   mob_temp = MOB_index;
; 			   
; 			   }
; 			else if (frame_count == 1){
; 			   flags = 1;
; 			   length = 5;
; 		 	   MOb_buffer[9].buffer[0] = *(ParamBoardRev_Message+4); //NO1
; 			   MOb_buffer[9].buffer[1] = *(ParamBoardRev_Message+5); //DOT
; 			   MOb_buffer[9].buffer[2] = *(ParamBoardRev_Message+6); //NO0
; 		 	   MOb_buffer[9].buffer[3] = *(ParamBoardRev_Message+7); //0x30+SOFTWARE_REVISION
; 			   MOb_buffer[9].buffer[4] = *(ParamBoardRev_Message+8); //NULL
; 			   frame_count = 0;
; 			   
; 			   timer_constant = TIMER_CONSTANT;
; 			   
; 			   }*/
; 			}
	xjmp L308
L2625:
	.dbline 2843
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2844
; 		 break;
	xjmp L308
L2652:
	.dbline 2846
; 	case CANMSG_SET_PARAM:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2847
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
	brne L2653
X177:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L2653
X178:
	.dbline 2847
	.dbline 2848
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2849
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2850
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2852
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
	.dbline 2853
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
	.dbline 2855
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2857
; 		 	// value
; 		 	   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2858
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2864
; 			//   }
; 			//else{
; 			//   MOb_buffer[9].buffer[4] = 0x00;
; 			//   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
; 			//   }
; 			}
	xjmp L308
L2653:
	.dbline 2865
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
	brne L2680
X179:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,2
	brne L2680
X180:
	.dbline 2865
	.dbline 2866
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2867
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2868
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2870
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
	.dbline 2871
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
	.dbline 2873
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2876
; 		 	// value
; 		 	//if ((Astatus & BIT1) != NO_LOCK){  // AES2 SELECTOR
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2877
; 			   MOb_buffer[9].buffer[5] = 0x01;  // LOCKED
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 2883
; 			//   }
; 			//else{
; 			//   MOb_buffer[9].buffer[4] = 0x00;
; 			//   MOb_buffer[9].buffer[5] = 0x00;  // NO LOCK
; 			//   }
; 			}
	xjmp L308
L2680:
	.dbline 2884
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
	breq X276
	xjmp L2707
X276:
X181:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,3
	breq X277
	xjmp L2707
X277:
X182:
	.dbline 2884
	.dbline 2885
; 		 	length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 2886
; 		 	frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2887
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2889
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
	.dbline 2890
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
	.dbline 2892
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2894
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
	brne L2728
X183:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2728
X184:
	.dbline 2894
	.dbline 2895
; 		 	   eq1_active = NO;
	clr R2
	sts _eq1_active,R2
	.dbline 2896
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2897
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2898
; 			   }
	xjmp L308
L2728:
	.dbline 2899
; 			else{
	.dbline 2900
; 			   eq1_active = YES;
	ldi R24,1
	sts _eq1_active,R24
	.dbline 2901
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2902
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	sts _MOb_buffer+126+6+5,R24
	.dbline 2903
; 			   }
	.dbline 2904
; 			}
	xjmp L308
L2707:
	.dbline 2905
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
	breq X278
	xjmp L2746
X278:
X185:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,4
	breq X279
	xjmp L2746
X279:
X186:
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
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	sts _MOb_buffer+126+6,R2
	.dbline 2910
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
	.dbline 2911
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
	.dbline 2913
; 			// data field length  = 2
; 		 	MOb_buffer[9].buffer[3] = INT16_PARAM_SIZE; 
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 2915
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
	brne L2767
X187:
	ldi R24,<_MOb_buffer+6+5
	ldi R25,>_MOb_buffer+6+5
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L2767
X188:
	.dbline 2915
	.dbline 2916
; 		 	   eq2_active = NO;
	clr R2
	sts _eq2_active,R2
	.dbline 2917
; 			   MOb_buffer[9].buffer[4] = 0x00;
	sts _MOb_buffer+126+6+4,R2
	.dbline 2918
; 			   MOb_buffer[9].buffer[5] = 0x00;  // DISABLED
	sts _MOb_buffer+126+6+5,R2
	.dbline 2919
; 			   }
	xjmp L308
L2767:
	.dbline 2920
; 			else{
	.dbline 2921
; 			   eq2_active = YES;
	ldi R24,1
	sts _eq2_active,R24
	.dbline 2922
; 			   MOb_buffer[9].buffer[4] = 0x00;
	clr R2
	sts _MOb_buffer+126+6+4,R2
	.dbline 2923
; 			   MOb_buffer[9].buffer[5] = 0x01;  // ENABLED
	sts _MOb_buffer+126+6+5,R24
	.dbline 2924
; 			   }
	.dbline 2925
; 			}
	xjmp L308
L2746:
	.dbline 2927
; 		 else
; 		 	 ERROR_LED_ON;
	sbi 0x5,1
	.dbline 2928
; 		 break;
	xjmp L308
L2785:
	.dbline 2931
; 	
; 	case CANMSG_GET_MENUSET_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 2932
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
	breq X280
	xjmp L2786
X280:
X189:
	.dbline 2932
	.dbline 2933
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X281
	xjmp L2790
X281:
X190:
	.dbline 2933
	.dbline 2934
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2935
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2936
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2938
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
	.dbline 2939
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2942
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
	.dbline 2943
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet.length & 0x00FF);
	lds R24,_MenuSet
	lds R25,_MenuSet+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2945
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2946
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet.CRC & 0x00FF);
	lds R24,_MenuSet+2
	lds R25,_MenuSet+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2948
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+0);   //0x00
	lds R2,_MenuSet_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2950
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
	.dbline 2952
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+2);   //0x00
	lds R2,_MenuSet_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2954
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet_Message+3);   //7
	lds R2,_MenuSet_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2955
; 			   }
	xjmp L308
L2790:
	.dbline 2956
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X282
	xjmp L308
X282:
X191:
	.dbline 2956
	.dbline 2957
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2958
; 			   length = 7;
	ldi R24,7
	sts _length,R24
	.dbline 2959
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 2961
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
	.dbline 2963
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet_Message+4); //chS
	lds R2,_MenuSet_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 2964
; 			   MOb_buffer[9].buffer[1] = *(MenuSet_Message+5); //cht
	lds R2,_MenuSet_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 2965
; 			   MOb_buffer[9].buffer[2] = *(MenuSet_Message+6); //cha
	lds R2,_MenuSet_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 2966
; 			   MOb_buffer[9].buffer[3] = *(MenuSet_Message+7); //cht
	lds R2,_MenuSet_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 2967
; 			   MOb_buffer[9].buffer[4] = *(MenuSet_Message+8); //chu
	lds R2,_MenuSet_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 2968
; 			   MOb_buffer[9].buffer[5] = *(MenuSet_Message+9); //chs
	lds R2,_MenuSet_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 2969
; 			   MOb_buffer[9].buffer[6] = *(MenuSet_Message+10); //NULL
	lds R2,_MenuSet_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 2970
; 			   } 
	.dbline 2971
; 			}
	xjmp L308
L2786:
	.dbline 2973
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
	breq X283
	xjmp L2850
X283:
X192:
	.dbline 2973
	.dbline 2974
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X284
	xjmp L2854
X284:
X193:
	.dbline 2974
	.dbline 2975
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 2976
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 2977
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 2979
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
	.dbline 2980
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 2983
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
	.dbline 2984
; 		 	   MOb_buffer[9].buffer[1] = (MenuSet1.length & 0x00FF);
	lds R24,_MenuSet1
	lds R25,_MenuSet1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 2986
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuSet1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 2987
; 		 	   MOb_buffer[9].buffer[3] = (MenuSet1.CRC & 0x00FF);
	lds R24,_MenuSet1+2
	lds R25,_MenuSet1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 2989
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+0);   //0x00
	lds R2,_MenuSet1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 2991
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
	.dbline 2993
; 			   // spare
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+2);   //0x00
	lds R2,_MenuSet1_Message+2
	sts _MOb_buffer+126+6+6,R2
	.dbline 2995
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+3);   //8
	lds R2,_MenuSet1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 2996
; 			   }
	xjmp L308
L2854:
	.dbline 2997
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	breq X285
	xjmp L308
X285:
X194:
	.dbline 2997
	.dbline 2998
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 2999
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3000
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3002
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
	.dbline 3004
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuSet1_Message+4); //chC
	lds R2,_MenuSet1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3005
; 			   MOb_buffer[9].buffer[1] = *(MenuSet1_Message+5); //cho
	lds R2,_MenuSet1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3006
; 			   MOb_buffer[9].buffer[2] = *(MenuSet1_Message+6); //chn
	lds R2,_MenuSet1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3007
; 		 	   MOb_buffer[9].buffer[3] = *(MenuSet1_Message+7); //cht
	lds R2,_MenuSet1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3008
; 			   MOb_buffer[9].buffer[4] = *(MenuSet1_Message+8); //chr
	lds R2,_MenuSet1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3009
; 			   MOb_buffer[9].buffer[5] = *(MenuSet1_Message+9); //cho
	lds R2,_MenuSet1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3010
; 			   MOb_buffer[9].buffer[6] = *(MenuSet1_Message+10); //chl
	lds R2,_MenuSet1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3011
; 			   MOb_buffer[9].buffer[7] = *(MenuSet1_Message+11); //NULL
	lds R2,_MenuSet1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3012
; 			   } 
	.dbline 3013
; 			}
	xjmp L308
L2850:
	.dbline 3016
; 			
; 		 
; 		 else {
	.dbline 3017
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3018
; 			  }
	.dbline 3019
; 		 break;
	xjmp L308
L2918:
	.dbline 3021
; 	case CANMSG_GET_MENU_COUNT:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3022
; 		 length = 3;
	ldi R24,3
	sts _length,R24
	.dbline 3023
; 		 frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3025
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
	brne L2919
X195:
	.dbline 3025
	.dbline 3027
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3029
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
	.dbline 3031
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+2,R24
	.dbline 3032
; 			}
	xjmp L308
L2919:
	.dbline 3033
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
	brne L2933
X196:
	.dbline 3033
	.dbline 3035
; 		 	// return code
; 		 	MOb_buffer[9].buffer[0] = 0x00; 
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3037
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
	.dbline 3039
; 			// submenu count
; 		 	MOb_buffer[9].buffer[2] = 0x01;
	ldi R24,1
	sts _MOb_buffer+126+6+2,R24
	.dbline 3040
; 			}
	xjmp L308
L2933:
	.dbline 3042
; 		 
; 		 else {
	.dbline 3043
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3044
; 			  }
	.dbline 3045
; 		 break;
	xjmp L308
L2947:
	.dbline 3047
; 	case CANMSG_GET_MENU_NAME:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3048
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
	breq X286
	xjmp L2948
X286:
X197:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X287
	xjmp L2948
X287:
X198:
	.dbline 3048
	.dbline 3049
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X288
	xjmp L2954
X288:
X199:
	.dbline 3049
	.dbline 3050
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3051
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3052
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3054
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
	.dbline 3055
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3058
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
	.dbline 3059
; 		 	   MOb_buffer[9].buffer[1] = (MenuName.length & 0x00FF);
	lds R24,_MenuName
	lds R25,_MenuName+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3061
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3062
; 		 	   MOb_buffer[9].buffer[3] = (MenuName.CRC & 0x00FF);
	lds R24,_MenuName+2
	lds R25,_MenuName+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3064
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+0);   //0x00
	lds R2,_MenuName_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3066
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
	.dbline 3068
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
	.dbline 3070
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName_Message+3);   //10
	lds R2,_MenuName_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3071
; 			   }
	xjmp L308
L2954:
	.dbline 3072
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L2986
X200:
	.dbline 3072
	.dbline 3073
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3074
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3075
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3077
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
	.dbline 3078
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3080
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+4); //chC
	lds R2,_MenuName_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3081
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+5); //cha
	lds R2,_MenuName_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3082
; 			   MOb_buffer[9].buffer[2] = *(MenuName_Message+6); //chr
	lds R2,_MenuName_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3083
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName_Message+7); //chd
	lds R2,_MenuName_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3084
; 			   MOb_buffer[9].buffer[4] = *(MenuName_Message+8); //SPACE
	lds R2,_MenuName_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3085
; 			   MOb_buffer[9].buffer[5] = *(MenuName_Message+9); //chI
	lds R2,_MenuName_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3086
; 			   MOb_buffer[9].buffer[6] = *(MenuName_Message+10); //chn
	lds R2,_MenuName_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3087
; 			   MOb_buffer[9].buffer[7] = *(MenuName_Message+11); //chf
	lds R2,_MenuName_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3088
; 			   } 
	xjmp L308
L2986:
	.dbline 3089
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X289
	xjmp L308
X289:
X201:
	.dbline 3089
	.dbline 3090
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3091
; 			   length = 2;
	ldi R24,2
	sts _length,R24
	.dbline 3092
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3094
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
	.dbline 3096
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName_Message+12); //cho
	lds R2,_MenuName_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3097
; 			   MOb_buffer[9].buffer[1] = *(MenuName_Message+13); //NULL
	lds R2,_MenuName_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3098
; 			   }
	.dbline 3099
; 			}
	xjmp L308
L2948:
	.dbline 3100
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
	breq X290
	xjmp L3028
X290:
X202:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X291
	xjmp L3028
X291:
X203:
	.dbline 3100
	.dbline 3101
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X292
	xjmp L3034
X292:
X204:
	.dbline 3101
	.dbline 3102
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3103
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3104
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3106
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
	.dbline 3107
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3110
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
	.dbline 3111
; 		 	   MOb_buffer[9].buffer[1] = (MenuName1.length & 0x00FF);
	lds R24,_MenuName1
	lds R25,_MenuName1+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3113
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName1.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3114
; 		 	   MOb_buffer[9].buffer[3] = (MenuName1.CRC & 0x00FF);
	lds R24,_MenuName1+2
	lds R25,_MenuName1+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3116
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+0);   //0x00
	lds R2,_MenuName1_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3118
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
	.dbline 3120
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
	.dbline 3122
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName1_Message+3);   //14
	lds R2,_MenuName1_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3123
; 			   }
	xjmp L308
L3034:
	.dbline 3124
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3066
X205:
	.dbline 3124
	.dbline 3125
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3126
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3127
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3129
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
	.dbline 3130
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3132
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+4); //chC
	lds R2,_MenuName1_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3133
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+5); //cha
	lds R2,_MenuName1_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3134
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+6); //chr
	lds R2,_MenuName1_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3135
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName1_Message+7); //chd
	lds R2,_MenuName1_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3136
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+8); //SPACE
	lds R2,_MenuName1_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3137
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+9); //chS
	lds R2,_MenuName1_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3138
; 			   MOb_buffer[9].buffer[6] = *(MenuName1_Message+10); //che
	lds R2,_MenuName1_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3139
; 			   MOb_buffer[9].buffer[7] = *(MenuName1_Message+11); //cht
	lds R2,_MenuName1_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3140
; 			   } 
	xjmp L308
L3066:
	.dbline 3141
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X293
	xjmp L308
X293:
X206:
	.dbline 3141
	.dbline 3142
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3143
; 			   length = 6;
	ldi R24,6
	sts _length,R24
	.dbline 3144
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3146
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
	.dbline 3148
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName1_Message+12); //cht
	lds R2,_MenuName1_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3149
; 			   MOb_buffer[9].buffer[1] = *(MenuName1_Message+13); //chi
	lds R2,_MenuName1_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3150
; 			   MOb_buffer[9].buffer[2] = *(MenuName1_Message+14); //chn
	lds R2,_MenuName1_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 3151
; 			   MOb_buffer[9].buffer[3] = *(MenuName1_Message+15); //chg
	lds R2,_MenuName1_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 3152
; 			   MOb_buffer[9].buffer[4] = *(MenuName1_Message+16); //chs
	lds R2,_MenuName1_Message+16
	sts _MOb_buffer+126+6+4,R2
	.dbline 3153
; 			   MOb_buffer[9].buffer[5] = *(MenuName1_Message+17); //NULL
	lds R2,_MenuName1_Message+17
	sts _MOb_buffer+126+6+5,R2
	.dbline 3154
; 			   }
	.dbline 3155
; 			}
	xjmp L308
L3028:
	.dbline 3157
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
	breq X294
	xjmp L3124
X294:
X207:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	breq X295
	xjmp L3124
X295:
X208:
	.dbline 3157
	.dbline 3158
; 		 	if (frame_count == 0){
	lds R2,_frame_count
	tst R2
	breq X296
	xjmp L3130
X296:
X209:
	.dbline 3158
	.dbline 3159
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3160
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3161
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3163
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
	.dbline 3164
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3167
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
	.dbline 3168
; 		 	   MOb_buffer[9].buffer[1] = (MenuName0.length & 0x00FF);
	lds R24,_MenuName0
	lds R25,_MenuName0+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3170
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((MenuName0.CRC & 0xFF00) >> 8); 
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3171
; 		 	   MOb_buffer[9].buffer[3] = (MenuName0.CRC & 0x00FF);
	lds R24,_MenuName0+2
	lds R25,_MenuName0+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3173
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+0);   //0x00
	lds R2,_MenuName0_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3175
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
	.dbline 3177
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
	.dbline 3179
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(MenuName0_Message+3);   //12
	lds R2,_MenuName0_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3180
; 			   }
	xjmp L308
L3130:
	.dbline 3181
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L3162
X210:
	.dbline 3181
	.dbline 3182
; 			   flags = 0;
	clr R2
	sts _flags,R2
	.dbline 3183
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3184
; 			   frame_count = 2;
	ldi R24,2
	sts _frame_count,R24
	.dbline 3186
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
	.dbline 3187
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3189
; 			  			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+4); //chC
	lds R2,_MenuName0_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3190
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+5); //cha
	lds R2,_MenuName0_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3191
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+6); //chr
	lds R2,_MenuName0_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3192
; 		 	   MOb_buffer[9].buffer[3] = *(MenuName0_Message+7); //chd
	lds R2,_MenuName0_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3193
; 			   MOb_buffer[9].buffer[4] = *(MenuName0_Message+8); //SPACE
	lds R2,_MenuName0_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3194
; 			   MOb_buffer[9].buffer[5] = *(MenuName0_Message+9); //chS
	lds R2,_MenuName0_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3195
; 			   MOb_buffer[9].buffer[6] = *(MenuName0_Message+10); //cht
	lds R2,_MenuName0_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3196
; 			   MOb_buffer[9].buffer[7] = *(MenuName0_Message+11); //cha
	lds R2,_MenuName0_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3197
; 			   } 
	xjmp L308
L3162:
	.dbline 3198
; 		    else if (frame_count == 2){
	lds R24,_frame_count
	cpi R24,2
	breq X297
	xjmp L308
X297:
X211:
	.dbline 3198
	.dbline 3199
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3200
; 			   length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3201
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3203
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
	.dbline 3205
; 			  
; 			   MOb_buffer[9].buffer[0] = *(MenuName0_Message+12); //cht
	lds R2,_MenuName0_Message+12
	sts _MOb_buffer+126+6,R2
	.dbline 3206
; 			   MOb_buffer[9].buffer[1] = *(MenuName0_Message+13); //chu
	lds R2,_MenuName0_Message+13
	sts _MOb_buffer+126+6+1,R2
	.dbline 3207
; 			   MOb_buffer[9].buffer[2] = *(MenuName0_Message+14); //chs
	lds R2,_MenuName0_Message+14
	sts _MOb_buffer+126+6+2,R2
	.dbline 3208
; 			   MOb_buffer[9].buffer[3] = *(MenuName0_Message+15); //NULL
	lds R2,_MenuName0_Message+15
	sts _MOb_buffer+126+6+3,R2
	.dbline 3209
; 			   }
	.dbline 3210
; 			}
	xjmp L308
L3124:
	.dbline 3213
; 		
; 		 
; 		 else{
	.dbline 3214
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3215
; 			  }
	.dbline 3216
; 		 break;
	xjmp L308
L3212:
	.dbline 3218
; 	case CANMSG_GET_MENU_OIDS:
; 		 message_type_response = (CANMSG_RESPONSE | message_type);
	lds R24,_message_type
	ori R24,128
	sts _message_type_response,R24
	.dbline 3219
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
	brne L3213
X212:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	brne L3213
X213:
	.dbline 3219
	.dbline 3220
; 		 	length = 4;
	ldi R24,4
	sts _length,R24
	.dbline 3221
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3222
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
	.dbline 3223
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
	.dbline 3224
; 		 	MOb_buffer[9].buffer[3] = 0x00; // number of objects in submenu is 0
	clr R2
	sts _MOb_buffer+126+6+3,R2
	.dbline 3227
; 		 	//MOb_buffer[9].buffer[4] = 0x01;
; 		 	//MOb_buffer[9].buffer[5] = 0x05; // the first 0x0105
; 			}
	xjmp L308
L3213:
	.dbline 3228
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
	breq X298
	xjmp L3234
X298:
X214:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R24,z+0
	cpi R24,1
	brne L3234
X215:
	.dbline 3228
	.dbline 3229
; 		 	length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3230
; 		 	MOb_buffer[9].buffer[0] = 0x00; // return code
	clr R2
	sts _MOb_buffer+126+6,R2
	.dbline 3231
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
	.dbline 3232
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
	.dbline 3233
; 		 	MOb_buffer[9].buffer[3] = 0x02; // number of objects in submenu is 2
	ldi R24,2
	sts _MOb_buffer+126+6+3,R24
	.dbline 3234
; 			MOb_buffer[9].buffer[4] = 0x02;
	sts _MOb_buffer+126+6+4,R24
	.dbline 3235
; 		 	MOb_buffer[9].buffer[5] = 0x01; // the first 0x0201
	ldi R24,1
	sts _MOb_buffer+126+6+5,R24
	.dbline 3236
; 			MOb_buffer[9].buffer[6] = 0x02;
	ldi R24,2
	sts _MOb_buffer+126+6+6,R24
	.dbline 3237
; 		 	MOb_buffer[9].buffer[7] = 0x02; // the second 0x0202
	sts _MOb_buffer+126+6+7,R24
	.dbline 3238
; 			}
	xjmp L308
L3234:
	.dbline 3239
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
	breq X299
	xjmp L3267
X299:
X216:
	ldi R24,<_MOb_buffer+6+2
	ldi R25,>_MOb_buffer+6+2
	movw R30,R10
	add R30,R24
	adc R31,R25
	ldd R2,z+0
	tst R2
	breq X300
	xjmp L3267
X300:
X217:
	.dbline 3239
	.dbline 3247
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
	breq X301
	xjmp L3273
X301:
X218:
	.dbline 3247
	.dbline 3248
; 			   flags = 2;
	ldi R24,2
	sts _flags,R24
	.dbline 3249
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3250
; 			   frame_count = 1;
	ldi R24,1
	sts _frame_count,R24
	.dbline 3252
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
	.dbline 3253
; 			   mob_temp = MOB_index;
	sts _mob_temp,R16
	.dbline 3256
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
	.dbline 3257
; 		 	   MOb_buffer[9].buffer[1] = (Menu1OID.length & 0x00FF);
	lds R24,_Menu1OID
	lds R25,_Menu1OID+1
	andi R25,0
	sts _MOb_buffer+126+6+1,R24
	.dbline 3259
; 		 	   // message CRC
; 			   MOb_buffer[9].buffer[2] = ((Menu1OID.CRC & 0xFF00) >> 8); 
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R24,0
	movw R2,R24
	mov R2,R3
	clr R3
	sts _MOb_buffer+126+6+2,R2
	.dbline 3260
; 		 	   MOb_buffer[9].buffer[3] = (Menu1OID.CRC & 0x00FF);
	lds R24,_Menu1OID+2
	lds R25,_Menu1OID+2+1
	andi R25,0
	sts _MOb_buffer+126+6+3,R24
	.dbline 3262
; 		 	   // return code
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+0);   //0x00
	lds R2,_Menu1OID_Message
	sts _MOb_buffer+126+6+4,R2
	.dbline 3264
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
	.dbline 3266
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
	.dbline 3268
; 			   // length of name with null
; 		 	   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+3);   //4
	lds R2,_Menu1OID_Message+3
	sts _MOb_buffer+126+6+7,R2
	.dbline 3269
; 			   }
	xjmp L308
L3273:
	.dbline 3270
; 			else if (frame_count == 1){
	lds R24,_frame_count
	cpi R24,1
	brne L308
X219:
	.dbline 3270
	.dbline 3271
; 			   flags = 1;
	ldi R24,1
	sts _flags,R24
	.dbline 3272
; 			   length = 8;
	ldi R24,8
	sts _length,R24
	.dbline 3273
; 			   frame_count = 0;
	clr R2
	sts _frame_count,R2
	.dbline 3275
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
	.dbline 3277
; 			  
; 			   MOb_buffer[9].buffer[0] = *(Menu1OID_Message+4); //0x03
	lds R2,_Menu1OID_Message+4
	sts _MOb_buffer+126+6,R2
	.dbline 3278
; 			   MOb_buffer[9].buffer[1] = *(Menu1OID_Message+5); //0x01
	lds R2,_Menu1OID_Message+5
	sts _MOb_buffer+126+6+1,R2
	.dbline 3279
; 			   MOb_buffer[9].buffer[2] = *(Menu1OID_Message+6); //0x03
	lds R2,_Menu1OID_Message+6
	sts _MOb_buffer+126+6+2,R2
	.dbline 3280
; 			   MOb_buffer[9].buffer[3] = *(Menu1OID_Message+7); //0x02
	lds R2,_Menu1OID_Message+7
	sts _MOb_buffer+126+6+3,R2
	.dbline 3281
; 			   MOb_buffer[9].buffer[4] = *(Menu1OID_Message+8); //0x03
	lds R2,_Menu1OID_Message+8
	sts _MOb_buffer+126+6+4,R2
	.dbline 3282
; 			   MOb_buffer[9].buffer[5] = *(Menu1OID_Message+9); //0x03
	lds R2,_Menu1OID_Message+9
	sts _MOb_buffer+126+6+5,R2
	.dbline 3283
; 			   MOb_buffer[9].buffer[6] = *(Menu1OID_Message+10); //0x03
	lds R2,_Menu1OID_Message+10
	sts _MOb_buffer+126+6+6,R2
	.dbline 3284
; 			   MOb_buffer[9].buffer[7] = *(Menu1OID_Message+11); //0x04
	lds R2,_Menu1OID_Message+11
	sts _MOb_buffer+126+6+7,R2
	.dbline 3285
; 			   }
	.dbline 3286
; 			}
	xjmp L308
L3267:
	.dbline 3288
; 		
; 		 else {
	.dbline 3289
; 		 	  ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3290
; 			  } 
	.dbline 3291
; 		 break;
	xjmp L308
L307:
	.dbline 3293
; 	default:
; 	 	ERROR_LED_ON;
	sbi 0x5,1
	.dbline 3294
; 		}
L308:
	.dbline -2
L306:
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
